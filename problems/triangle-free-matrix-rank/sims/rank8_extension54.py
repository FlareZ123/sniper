#!/usr/bin/env python3
"""Replay the exact rank-eight upper bound using the classified rank-seven cores."""
from pathlib import Path
import subprocess as sp
from tempfile import TemporaryDirectory
from rank7_order13_weights54 import CODES

HERE = Path(__file__).resolve().parent
def circulant(vertices):
    return ''.join(str(int((j-i)%15 in (1,2,4,8))) for i in vertices for j in vertices)

def run(exe, n, d, path, *shard):
    out = sp.check_output([str(exe), str(n), str(d), str(d), str(path), *map(str,shard)], text=True)
    print(f"n={n} d={d} shard={shard}", flush=True)
    print(out, end='', flush=True)
    assert 'TYPES 0\n' in out
    assert 'n 17 visits 0\n' in out

with TemporaryDirectory() as t:
    t = Path(t)
    exe = t/'rank8'
    sp.run(['g++','-std=c++17','-O3',str(HERE/'rank8_extension54.cpp'),'-o',str(exe)],check=True)
    c15,c14,c13,real = (t/x for x in ('cores15','cores14','cores13','cores13real'))
    c15.write_text(circulant(range(15))+'\n')
    c14.write_text(circulant(range(1,15))+'\n')
    c13.write_text('\n'.join(CODES)+'\n')
    real.write_text('\n'.join(CODES[i] for i in (4,5))+'\n')
    run(exe,18,2,c15)
    run(exe,18,3,c14)
    for i in range(7):
        run(exe,18,4,c13,i)
    run(exe,17,3,real)
print('Rank-eight exclusion certificate passed.')
