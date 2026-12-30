#!/usr/bin/env python3
import os, pathlib, re
root = pathlib.Path(os.environ['GAMEFORGE_CACHE'])
rows = []
for source in sorted((root/'src').iterdir()):
    if not source.is_dir() or '.partial.' in source.name: continue
    for p in source.rglob('SKILL.md'):
        if not p.resolve().is_relative_to(source.resolve()): continue
        if any(x in p.relative_to(source).parts for x in ('.git','node_modules','target','build','dist')): continue
        try: text = p.read_text(encoding='utf-8')
        except (OSError, UnicodeError): continue
        m = re.search(r'^name:\s*([^\n]+)', text, re.M)
        rows.append((m.group(1).strip(' "\'') if m else p.parent.name, str(p.relative_to(root))))
out = root/'skills-index.tsv'
out.write_text('name\tpath\n' + ''.join(f'{n}\t{p}\n' for n,p in sorted(rows)))
print(f'{len(rows)} skill paths indexed at {out}; inspect relevant instructions before applying.')

from collections import Counter
counts = Counter(n for n, _ in rows)
for n, count in counts.items():
    if count > 1:
        print(f'Collision: {n} has {count} entries. Use the source-specific path.')
if not rows:
    raise SystemExit('No readable skills found')
