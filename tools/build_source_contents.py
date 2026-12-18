#!/usr/bin/env python3
"""Turn the eye-transcribed original TOC and a checked label map into native TeX."""
from collections import Counter
from pathlib import Path
import re
HERE = Path(__file__).resolve().parent.parent / 'front'
rows = [line.split('|', 3) for line in (HERE / 'source-contents.tsv').read_text().splitlines()
        if line and not line.startswith('#')]
labels = dict(line.split('|', 1) for line in (HERE / 'source-contents-targets.tsv').read_text().splitlines()
              if line and not line.startswith('#'))
assert len(rows) == len({r[1] for r in rows}) == 247
assert {int(r[0]) for r in rows} == set(range(6, 12))
assert all(key in {r[1] for r in rows} for key in labels)
assert all(re.fullmatch(r'[a-zA-Z0-9_.:-]+', name) for name in labels.values())
out = ['% Generated from source-contents.tsv and source-contents-targets.tsv by tools/build_source_contents.py.',
       r'\begin{BookSourceTOC}']
p = None
for page, number, source_pagenum, title in rows:
    if p != page:
        if p:
            out.append(r'\end{BookSourceTOCPage}')
        out.append(r'\begin{BookSourceTOCPage}{%02d}{%d}' % (int(page), page == '6'))
        p = page
    label = labels.get(number, '')
    assert not any(ch in title for ch in r'\{}$%#&^~')
    if re.fullmatch(r'\d|[ABC]', number):
        lead = f'第 {number} 章' if number.isnumeric() else f'附录 {number}'
        out.append(r'\BookTOCMajor{%s}{%s}{%s}{%s}' % (label, lead, title, source_pagenum))
    elif re.fullmatch(r'\d[SE]', number):
        out.append(r'\BookTOCMinor{%s}{%s}{%s}' % (label, title, source_pagenum))
    else:
        cmd = 'BookTOCSection' if number.count('.') == 1 else 'BookTOCSubsection'
        out.append(r'\%s{%s}{%s}{%s}{%s}' % (cmd, label, number, title, source_pagenum))
out += [r'\end{BookSourceTOCPage}', r'\end{BookSourceTOC}', '']
(HERE / 'source-contents.tex').write_text('\n'.join(out))
print(f'{len(rows)} original rows: {dict(Counter(r[0] for r in rows))}; {len(labels)} registered genuine source targets.')
print('Without registered heading label:', ', '.join(r[1] for r in rows if r[1] not in labels))
