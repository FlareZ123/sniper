#!/usr/bin/env python3
"""Check every surviving reduced sextic has a common Hessian radical."""
from pathlib import Path
from itertools import product
import numpy as np
base=Path(__file__).parent
assert not (base/'f5_global_split.txt').read_text().strip()
assert not (base/'f5_global_aniso.txt').read_text().strip()
A=np.loadtxt(base/'f5_global_rank1.txt',dtype=np.int64)
assert A.shape==(125,19) and len({tuple(a) for a in A})==125
mons=[(i,j,6-i-j) for i in range(5) for j in range(5) if 0<=6-i-j<=4]
V=[(1,i,j) for i,j in product(range(5),repeat=2)]+[(0,1,j) for j in range(5)]+[(0,0,1)]
M4=[(i,j,4-i-j) for i in range(5) for j in range(5-i)]
M=np.zeros((3,3,len(M4),19),dtype=np.int64)
for i,j in product(range(3),repeat=2):
    for k,m in enumerate(mons):
        t=list(m);t[i]-=1;t[j]-=1
        if min(t)>=0:M[i,j,M4.index(tuple(t)),k]=m[i]*(m[j]-(i==j))%5
for h in A:
    H=M@h%5
    ker=[w for w in V if not np.any(np.einsum('ijk,j->ik',H,w)%5)]
    assert len(ker)==1
print('PASS: 125 distinct leading sextics, each with a common projective Hessian radical')
