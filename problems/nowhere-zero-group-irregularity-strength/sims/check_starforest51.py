#!/usr/bin/env python3
"""Independent integer replay of StarForest51.lean's packed certificates.
Usage: python3 check_starforest51.py [path/to/StarForest51.lean]
No search, external solver, or external dependency is used.
"""
from pathlib import Path
from collections import Counter
from functools import reduce
from operator import xor
import re
import sys

src = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('StarForest51.lean')
s = src.read_text()
menus = {}
for n,off in [(24,0),(48,0),(72,2),(144,4)]:
    body = re.search(r'def C'+str(n)+r' : List Cert := \[(.*?)\n\]',s,re.S).group(1)
    menu = set()
    for e,t,packed in re.findall(r'⟨(\d+), (\d+), (\d+)⟩',body):
        e,t,packed = map(int,(e,t,packed))
        assert (e,t) not in menu
        ids = list(packed.to_bytes(4*e+6*t,'little'))
        assert len(set(ids)) == len(ids) and all(0<=v<n for v in ids)
        remain = set(range(n))-set(ids)
        for v in remain:
            mate = 12*(v//12)+(-v%12)
            assert mate!=v and mate in remain
        i=0
        for k in [4]*e+[3]*(2*t):
            c,*leaves=ids[i:i+k];i+=k
            assert all((off+v//12,v%12)!=(0,0) for v in leaves)
            assert sum(v%12 for v in leaves)%12==c%12
            assert reduce(xor,(off+v//12 for v in leaves),0)==off+c//12
        assert i==len(ids)
        menu.add((e,t))
    assert len(menu)=={24:18,48:57,72:18,144:24}[n]
    menus[n]=menu
    print(f'{n}: {len(menu)} literal covers PASS')
for n in [24,48]:
    need={(e,t) for e in range(n//4+1) for t in range(n//6+1)
          if n//6<=4*e+6*t<=n and (n,e,t)!=(48,0,2)}
    assert need<=menus[n]

def fits(n,M,e,t,p,x,y):
    z=n//2-2*x-3*y
    return (x<=e and y<=t and 0<=z<=p and
            4*x+6*y+M<=4*e+6*t+n//6 and
            (n!=72 or M==16 or x<e) and
            (n!=144 or (e-x,t-y)!=(0,2)))

count=0
for n,Ms in [(72,range(16,101,4)),(144,[32])]:
    for M in Ms:
        for e in range(1,3*M//2+1):
            for t in range(M+1):
                p=3*M-2*e-3*t
                if p>=0 and 4*e+6*t>=M:
                    assert any(fits(n,M,e,t,p,x,y) for x,y in menus[n]),(n,M,e,t,p)
                    count+=1
assert {(3,0),(0,2),(18,0),(0,12)} <= menus[72]
print(f'{count} admissible profile selections PASS; unbounded range covered by proof, not sampling')
