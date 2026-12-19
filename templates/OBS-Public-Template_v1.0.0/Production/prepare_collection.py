#!/usr/bin/env python3
"""Prepare a portable OBS collection without exposing private widget URLs."""
import argparse
import json
import os
import sys
from pathlib import Path
from urllib.parse import urlsplit

MAPPING = {
    'ALERTS': 'Stream Alerts', 'CHEER_ALERTS': 'SRC - Cheer Alerts',
    'RAID_ALERTS': 'SRC - Raid Alerts', 'CHAT': 'Stream Chat',
    'RECENT_FOLLOWER': 'Recent Follower Widget',
    'RECENT_SUBSCRIBER': 'Recent Subscriber Widget', 'RECENT_TIPS': 'Recent Tips Widget',
}
DEFAULT_URLS = Path.home() / '.config/obs-theme-template/streamelements-urls.txt'

class ConfigError(Exception):
    pass

def read_urls(path):
    try:
        lines = path.read_text(encoding='utf-8-sig').splitlines()
    except FileNotFoundError:
        print('Warning: URL configuration missing; widgets remain unconfigured.', file=sys.stderr)
        return {}
    values = {}
    for n, line in enumerate(lines, 1):
        line = line.strip()
        if not line or line.startswith('#'):
            continue
        key, sep, value = line.partition('=')
        key, value = key.strip(), value.strip()
        if not sep or key not in MAPPING:
            raise ConfigError(f'Unknown or malformed configuration key at line {n}.')
        if key in values:
            raise ConfigError(f'Duplicate configuration key: {key}.')
        if value:
            try:
                u = urlsplit(value)
                valid = (u.scheme in ('http', 'https') and bool(u.hostname)
                         and not u.username and not u.password and not any(c.isspace() or ord(c)<32 or ord(c)==127 for c in value)
                         and '\\' not in value)
                _ = u.port
            except ValueError:
                valid = False
            if not valid:
                raise ConfigError(f'Invalid URL for {key}.')
        values[key] = value
    return values

def resolve(value, root):
    if isinstance(value, dict):
        return {k: resolve(v, root) for k, v in value.items()}
    if isinstance(value, list):
        return [resolve(v, root) for v in value]
    if isinstance(value, str) and value.startswith('@THEME_ROOT@/'):
        path = (root / value.removeprefix('@THEME_ROOT@/')).resolve()
        if not path.is_relative_to(root) or not path.is_file():
            raise ConfigError('Required theme asset missing or outside theme root.')
        return str(path)
    return value

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--platform', choices=('windows','macos','linux'))
    p.add_argument('--theme-root', type=Path)
    p.add_argument('--template', type=Path, help='Template filename relative to theme root, or absolute path')
    p.add_argument('--urls-file', type=Path, default=DEFAULT_URLS)
    p.add_argument('--require-urls', action='store_true')
    p.add_argument('--output', type=Path, required=True)
    a = p.parse_args()
    platform = a.platform or input('Target OS (windows/macos/linux): ').strip().lower()
    if platform not in ('windows','macos','linux'):
        raise ConfigError('Select windows, macos or linux.')
    root_text = str(a.theme_root) if a.theme_root else input('Permanent extracted theme directory: ').strip()
    if not root_text:
        raise ConfigError('Theme directory is required.')
    root_input = Path(root_text)
    root = root_input.expanduser().resolve()
    template = a.template.expanduser() if a.template else None
    if template is None:
        template = root / f'OBS_Theme_Template.{platform}.template.json'
    elif not template.is_absolute():
        template = root / template
    data = resolve(json.loads(template.read_text(encoding='utf-8')), root)
    urls = read_urls(a.urls_file.expanduser())
    count = 0
    for key, name in MAPPING.items():
        matches = [s for s in data['sources'] if s.get('name') == name]
        if not matches:
            raise ConfigError(f'Missing browser source mapping for {key}.')
        if len(matches) != 1 or matches[0].get('id') != 'browser_source' or matches[0].get('settings', {}).get('is_local_file'):
            raise ConfigError(f'Invalid browser source mapping for {key}.')
        if not urls.get(key) and a.require_urls:
            raise ConfigError(f'Required URL missing: {key}.')
        matches[0]['settings']['url'] = urls.get(key) or 'about:blank'
        count += bool(urls.get(key))
    payload = json.dumps(data, indent=2, ensure_ascii=False) + '\n'
    output = a.output.expanduser()
    fd = os.open(output, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
    try:
        with os.fdopen(fd, 'w', encoding='utf-8') as f:
            f.write(payload)
    except BaseException:
        output.unlink(missing_ok=True)
        raise
    print(f'Collection prepared; {count} widget URLs configured. Keep output private.')

if __name__ == '__main__':
    try:
        main()
    except ConfigError as e:
        print(f'Error: {e}', file=sys.stderr)
        sys.exit(1)
    except FileExistsError:
        print('Error: output already exists; refusing overwrite.', file=sys.stderr)
        sys.exit(1)
    except (OSError, ValueError, KeyError, TypeError):
        print('Error: unable to read, validate or write collection/configuration.', file=sys.stderr)
        sys.exit(1)
