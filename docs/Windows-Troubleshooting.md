# Windows execution restrictions

Use Windows PowerShell 5.1 without administrator privileges. Verify the archive SHA-256 against a trusted release digest, then verify extracted files against SHA256SUMS and review the scripts. Checksums alone do not establish publisher trust.

If RemoteSigned rejects the installer as unsigned, inspect policy and downloaded-file metadata from the extracted theme directory:

```powershell
$installer = Join-Path (Get-Location) 'Production\Install-Windows.ps1'
Get-ExecutionPolicy -List
Get-Item -LiteralPath $installer -Stream *
Get-Content -LiteralPath $installer -Stream Zone.Identifier -ErrorAction SilentlyContinue
```

If MachinePolicy or UserPolicy imposes restrictions, respect them and consult your administrator. Do not bypass policy. If the file is verified and trusted, and downloaded-file marking is the applicable restriction, you may remove that marking from this specific script:

```powershell
Unblock-File -LiteralPath $installer
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $installer
```

RemoteSigned here applies only to the launched process. Do not change machine or user policy, use Bypass, or recursively unblock unrelated files. If the restriction persists, stop and seek support. Never share populated URL files or generated private collections.

During R06 testing an unsigned-script rejection was resolved locally after unblocking; the original cause was not conclusively established. This guidance is not a guarantee for every managed environment.
