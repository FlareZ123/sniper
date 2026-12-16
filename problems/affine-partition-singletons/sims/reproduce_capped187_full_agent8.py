#!/usr/bin/env python3
"""Remove the collision cutoff from the exact strict-cap mixed split census."""
from pathlib import Path
import hashlib, subprocess, tempfile
HERE=Path(__file__).resolve().parent
raw=(HERE/'PairedSplit18748.cpp').read_bytes()
assert hashlib.sha1(f'blob {len(raw)}\0'.encode()+raw).hexdigest()=='f87460bc0e4e32677621164fca1d83fd87ce113d'
src=raw.decode()
def change(s,a,b,n):
    assert s.count(a)==n,(a,s.count(a),n)
    return s.replace(a,b)
# Sixteen sites each have at most 3 copies; 16*choose(3,2)=48.
src=change(src,'cost>6','cost>48',3)
src=change(src,'nc>6','nc>48',1)
src=change(src,'C<=6','C<=48',1)
src=change(src,'if(!dup)return false;q.forbid|=1<<c;','return false;',1)
counts={2: 'm 2 profiles 153 153\nm 2 C 1 paired 353 after branch gap 64 unique signatures 3\nm 2 C 0 paired 362 after branch gap 72 unique signatures 2\n',
        3: 'm 3 profiles 16505 16505\nm 3 C 1 paired 62409 after branch gap 2008 unique signatures 6\nm 3 C 0 paired 32546 after branch gap 1968 unique signatures 5\n'}
costs={(2,1):(0,8,16),(2,0):(0,8),(3,1):(0,8,16,24,32,48),(3,0):(0,8,16,24,32)}
with tempfile.TemporaryDirectory() as td:
    d=Path(td); (d/'paired.cpp').write_text(src)
    subprocess.run(['g++','-O3','-std=c++17',str(d/'paired.cpp'),'-o',str(d/'paired')],check=True)
    for m in (2,3):
        q=subprocess.run([str(d/'paired'),str(m)],check=True,text=True,capture_output=True)
        print(q.stderr,end=''); assert q.stderr==counts[m]
        got=[tuple(map(int,l.split())) for l in q.stdout.splitlines()]
        want=[(m,c,k,0,1)+(0,)*17 for c in (1,0) for k in costs[m,c]]
        assert got==want,(got,want)
print('CAPPED MIXED SPLIT ALL MULTISETS PASS')
