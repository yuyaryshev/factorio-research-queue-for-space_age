"""Build an installable Factorio archive without local profiles or test code."""
import json
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

root = Path(__file__).resolve().parent
info = json.loads((root / 'info.json').read_text(encoding='utf-8'))
prefix = f"{info['name']}_{info['version']}"
archive = root / 'dist' / (prefix + '.zip')
archive.parent.mkdir(exist_ok=True)
files = [root / name for name in ('LICENSE', 'info.json', 'changelog.txt', 'thumbnail.png',
                                 'control.lua', 'data.lua', 'settings.lua')]
for folder in ('dnd', 'graphics', 'locale', 'prototypes', 'scripts'):
    files.extend(p for p in (root / folder).rglob('*') if p.suffix in {'.lua', '.cfg', '.png'})
with ZipFile(archive, 'w', ZIP_DEFLATED) as out:
    for path in sorted(files):
        out.write(path, prefix + '/' + path.relative_to(root).as_posix())
print(archive)
