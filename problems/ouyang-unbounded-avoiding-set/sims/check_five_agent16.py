#!/usr/bin/env python3
"""Exact integer verification of the five-label matching obstruction.

Usage: python3 check_five_agent16.py [five_b64_16.txt]
Only Python standard library is needed; no LP solver or floating point.
"""
import base64, hashlib, struct, sys, zlib
from pathlib import Path

F = [(0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,1)]
def minus(a,b): return tuple(x-y for x,y in zip(a,b))
def plus(a,b): return tuple(x+y for x,y in zip(a,b))
P = sorted({minus(t,s) for t in F for s in F})
assert len(P)==21
I={p:i for i,p in enumerate(P)}
def mask(points): return sum(1<<I[p] for p in set(points))
e=(1,0,0)
L=[p for p in P if plus(p,e) in I]
assert len(L)==12
sw=[L.index((p[0],p[2],p[1])) for p in L]
reps=[min(m,sum(((m>>j)&1)<<i for i,j in enumerate(sw))) for m in range(1<<len(L))]
R=sorted(set(reps)); assert len(R)==2176
path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('five_b64_16.txt')
raw=zlib.decompress(base64.b64decode(path.read_text().strip(),validate=True))
assert hashlib.sha256(raw).hexdigest()=='6d9fad3426c3b83673eb955d97cc4f437599375ad9f79d937c8b0feeea3a1dec'
H0=dict(zip(R,struct.unpack('<2176h',raw)))
H=[H0[m] for m in reps]; D=3000
# Six bit projections. Gray-code traversal toggles one original bit at a time.
proj=[]
for i in range(3):
    p=list(range(3));p[0],p[i]=p[i],p[0]
    ei=tuple(int(j==i) for j in range(3))
    Li=[tuple(q[j] for j in p) for q in L]
    Ri=[plus(q,ei) for q in Li]
    proj.extend([Li,Ri])
toggles=[[sum(1<<j for j,q in enumerate(Q) if q==p) for Q in proj] for p in P]
center=1<<I[(0,0,0)]; Zmask=mask(F)
Pmasks=[mask(minus(t,s) for t in F if t!=s) for s in F]
packed=[0]*6; z=0; tight=0; minslack=10**100; seen=0
for n in range(1<<len(P)):
    if n:
        bit=(n&-n).bit_length()-1
        z^=1<<bit
        row=toggles[bit]
        for j in range(6): packed[j]^=row[j]
    if z&center:
        w=int(any(z&m==0 for m in Pmasks))
    else:
        w=int(z&Zmask==0)-1
    s=H[packed[0]]-H[packed[1]]+H[packed[2]]-H[packed[3]]+H[packed[4]]-H[packed[5]]-D*w
    assert s>=0,(n,z,s)
    tight+=s==0; minslack=min(minslack,s); seen+=1
assert seen==2097152 and tight==174
print(f'EXACT PASS: {seen} patterns; tight={tight}; minimum slack={minslack}; scale={D}')
