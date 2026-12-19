#requires -Version 5.1
[CmdletBinding()]
param([string]$ThemeRoot, [string]$UrlsFile, [string]$Output, [switch]$RequireUrls)
$ErrorActionPreference = 'Stop'
$stage = 'input validation'
$detail = 'Check the supplied directory and output path.'
try {
    if (-not $ThemeRoot) {
        Write-Host 'Permanent extracted theme directory (contains the Windows template JSON)'
        Write-Host 'Example: C:\OBS-Themes\MyTheme'
        $ThemeRoot = Read-Host 'Enter theme directory'
    }
    if ([string]::IsNullOrWhiteSpace($ThemeRoot)) { throw 'Missing root' }
    $root = (Get-Item -LiteralPath $ThemeRoot).FullName.TrimEnd('\')
    $prefix = $root + '\'
    if (-not $Output) {
        Write-Host 'Private output JSON path (existing parent directory)'
        Write-Host 'Example: C:\OBS-Themes\MyTheme-Import.json'
        $Output = Read-Host 'Enter output JSON path'
    }
    if ([string]::IsNullOrWhiteSpace($Output)) { throw 'Missing output' }
    $outPath = [IO.Path]::GetFullPath($Output)
    if ([IO.Path]::GetExtension($outPath) -ne '.json') { throw 'Expected JSON output' }
    if (-not $UrlsFile) { $UrlsFile = Join-Path $env:LOCALAPPDATA 'OBS-Theme-Template\streamelements-urls.txt' }
    $stage = 'template and asset validation'
    $detail = 'Check the Windows template and all required local assets.'
    $raw = [IO.File]::ReadAllText((Join-Path $root 'OBS_Theme_Template.windows.template.json'))
    # Resolve only complete JSON string values with the portable asset prefix.
    $raw = [regex]::Replace($raw, '"@THEME_ROOT@/[^"\\]*"', [System.Text.RegularExpressions.MatchEvaluator]{param($m)
        $rel = $m.Value.Substring(14, $m.Value.Length - 15)
        $asset = [IO.Path]::GetFullPath((Join-Path $root $rel))
        if (-not $asset.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase) -or -not [IO.File]::Exists($asset)) { throw 'Missing or unsafe asset' }
        # Reject reparse points below the root (junctions and symbolic links).
        $cursor = $asset
        while ($cursor.Length -gt $root.Length) {
            if ((Get-Item -LiteralPath $cursor -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Reparse point in asset path' }
            $cursor = [IO.Path]::GetDirectoryName($cursor)
        }
        ConvertTo-Json -InputObject $asset -Compress
    })
    if ($raw.Contains('@THEME_ROOT@')) { throw 'Unresolved asset' }
    $data = ConvertFrom-Json -InputObject $raw
    $map = [ordered]@{ ALERTS='Stream Alerts'; CHEER_ALERTS='SRC - Cheer Alerts'; RAID_ALERTS='SRC - Raid Alerts'; CHAT='Stream Chat'; RECENT_FOLLOWER='Recent Follower Widget'; RECENT_SUBSCRIBER='Recent Subscriber Widget'; RECENT_TIPS='Recent Tips Widget' }
    $stage = 'private widget configuration'
    $detail = 'Check that the private URL file is readable.'
    $urls = @{}
    if (Test-Path -LiteralPath $UrlsFile -PathType Leaf) {
        $lineNumber = 0
        foreach ($line in [IO.File]::ReadAllLines([IO.Path]::GetFullPath($UrlsFile))) {
            $lineNumber++
            $detail = "Cannot parse URL configuration at line $lineNumber."
            $line = $line.Trim()
            if (!$line -or $line.StartsWith('#')) { continue }
            $parts = $line -split '=', 2
            if ($parts.Count -ne 2) { $detail = "Expected KEY=URL at line $lineNumber."; throw 'Malformed key' }
            $key = $parts[0].Trim(); $value = $parts[1].Trim()
            if ($key -cnotin $map.Keys -or $urls.ContainsKey($key)) { $detail = "Unknown or duplicate key at line $lineNumber."; throw 'Unknown or duplicate key' }
            if ($value) {
                $detail = "Invalid HTTP/HTTPS URL for $key at line $lineNumber."
                $uri = $null
                if ($value -match '[\s\x00-\x1f\x7f\\]' -or -not [Uri]::TryCreate($value,[UriKind]::Absolute,[ref]$uri) -or $uri.Scheme -notin @('http','https') -or !$uri.Host -or $uri.UserInfo) { throw 'Invalid URL' }
            }
            $urls[$key] = $value
        }
    } else { Write-Warning 'URL configuration missing; widgets remain unconfigured.' }
    $count = 0
    foreach ($key in $map.Keys) {
        $detail = "Check browser source mapping for $key."
        $matches = @($data.sources | Where-Object { $_.name -ceq $map[$key] })
        if ($matches.Count -ne 1 -or $matches[0].id -ne 'browser_source' -or $matches[0].settings.is_local_file) { throw 'Invalid browser mapping' }
        $value = $urls[$key]
        if (!$value) { if ($RequireUrls) { $detail = "Required URL missing for $key."; throw 'Required URL missing' }; $value = 'about:blank' } else { $count++ }
        $matches[0].settings | Add-Member -NotePropertyName url -NotePropertyValue $value -Force
    }
    $stage = 'exclusive output creation'
    $detail = 'Check that the output is a new file in a writable existing directory.'
    $payload = ConvertTo-Json -InputObject $data -Depth 100
    $bytes = [Text.UTF8Encoding]::new($false).GetBytes($payload + "`n")
    $stream = [IO.File]::Open($outPath,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
    try { $stream.Write($bytes,0,$bytes.Length); $stream.Flush() } catch { $stream.Dispose(); Remove-Item -LiteralPath $outPath -Force; throw } finally { $stream.Dispose() }
    Write-Host "Collection prepared; $count widget URLs configured. Keep output private."
    exit 0
} catch { [Console]::Error.WriteLine("Preparation failed during $stage. $detail Existing files are not overwritten."); exit 1 }
