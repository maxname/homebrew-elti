"""Render the universal cask from the public release; never execute release content."""
import json
import os
import re
from pathlib import Path
from urllib.request import Request, urlopen

headers = {'Accept': 'application/vnd.github+json', 'X-GitHub-Api-Version': '2022-11-28'}
if token := os.environ.get('GITHUB_TOKEN'):
    headers['Authorization'] = f'Bearer {token}'
api_request = Request('https://api.github.com/repos/maxname/elti/releases/latest', headers=headers)
with urlopen(api_request, timeout=30) as response:
    release = json.load(response)
tag = release['tag_name']
if release['draft'] or release['prerelease'] or not re.fullmatch(r'v\d+\.\d+\.\d+', tag):
    raise ValueError('Expected a published stable release')
version = tag[1:]
dmg = f'Elti_{version}_universal.dmg'
assets = {asset['name']: asset for asset in release['assets']}
with urlopen(f'https://github.com/maxname/elti/releases/download/{tag}/SHA256SUMS', timeout=30) as response:
    sums = response.read(65537)
if len(sums) > 65536:
    raise ValueError('Unexpected checksum file size')
entries = [line.split() for line in sums.decode('ascii').splitlines()]
(digest,) = [row[0] for row in entries if len(row) == 2 and row[1] == dmg]
if not re.fullmatch('[a-f0-9]{64}', digest) or assets[dmg]['digest'] != 'sha256:' + digest:
    raise ValueError('DMG checksum mismatch')
text = Path('scripts/elti.rb.in').read_text().replace('@VERSION@', version).replace('@SHA256@', digest)
Path('Casks/elti.rb').write_text(text)
