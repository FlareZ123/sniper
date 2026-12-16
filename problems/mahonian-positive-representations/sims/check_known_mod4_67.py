#!/usr/bin/env python3
"""Check all known 188 catalog functions modulo four against final lift equations."""
from pathlib import Path
import numpy as np
x=np.fromfile('parity_moment_lifts67.bin',offset=8,dtype=[('r','<u4'),('rows','<u8',32)])
D={int(r):[int(e) for e in rows if e] for r,rows in x}
known={tuple(int(a,16) for a in word.split(':')) for line in Path(__file__).with_name('known_mod4_67.txt').read_text().splitlines() if not line.startswith('#') for word in line.split()}
assert len(known)==188 and len({r for r,z in known})==168
for r,z in known:
    assert r in D and all(((e&z).bit_count()&1)==(e>>32) for e in D[r]),(r,z)
print('188 full modulo-four lift systems satisfied, 168 distinct coefficient parities')
