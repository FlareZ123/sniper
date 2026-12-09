# Enumerate induced complementary cycles using the existing A99 catalogue reader.
from pathlib import Path
import importlib.util
import sys
spec=importlib.util.spec_from_file_location('cover',Path(__file__).with_name('catalogue-cover-agent99.py'))
cover=importlib.util.module_from_spec(spec);spec.loader.exec_module(cover)
rows=[]
for line in Path(sys.argv[1]).read_text().splitlines():
    adj=cover.decode_forward(line)
    a=[cover.relabel(adj,r,b) for r,b in cover.presentations(adj)]
    assert len(a)==2;rows+=a
assert len(rows)==24
Path(sys.argv[2]).write_text(''.join(' '.join(map(str,p))+'\n' for p in rows))
