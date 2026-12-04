#!/usr/bin/env python3
"""Exact trace SOS certificates for common-scale projection Suranyi m=5,6.
Uses only the Python standard library. Run with argument 5 or 6 to check one.
"""
import itertools as it
import json
import zlib
import base64
from functools import lru_cache
from pathlib import Path
import sys

def check(m):
    W=[w for n in (2,3) for w in it.product(range(m),repeat=n)
       if all(a!=b for a,b in zip(w,w[1:]))]
    d=len(W);wi={w:i for i,w in enumerate(W)}
    perms=[tuple((s*j+i)%m for j in range(m)) for i in range(m) for s in (1,-1)]
    actions=[tuple(wi[tuple(q[j] for j in (w[::-1] if rev else w))] for w in W)
             for q in perms for rev in (False,True)]
    def orbit(i,j):
        return min(min(q[i],q[j])*d+max(q[i],q[j]) for q in actions)
    O=[[orbit(i,j) for j in range(d)] for i in range(d)]
    orbits=sorted({x for row in O for x in row})
    cert=json.loads(zlib.decompress(base64.b64decode((Path(__file__).parent/f'proj{m}_exact.json.zlib.b64').read_text())))
    assert cert['m']==m and cert['den']>0 and len(cert['num'])==len(orbits)
    coeff=dict(zip(orbits,cert['num']));den=cert['den']
    G=[[coeff[x] for x in row] for row in O]
    @lru_cache(None)
    def canon(w):
        w=tuple(x for i,x in enumerate(w) if not i or x!=w[i-1])
        if len(w)>1 and w[0]==w[-1]:w=w[:-1]
        return min(v[i:]+v[:i] for v in (w,w[::-1]) for i in range(len(v)))
    from collections import defaultdict
    lhs=defaultdict(int); rhs=defaultdict(int)
    for i,u in enumerate(W):
        for j,v in enumerate(W):lhs[canon(u[::-1]+v)]+=G[i][j]
    for j in range(2,m+1):
        for w in it.combinations(range(m),j):
            rhs[canon(w)]+=den*(m-2 if j==2 else m*(-1)**j)
    # Verify original (not symmetrized) cyclic classes.
    assert {k:v for k,v in lhs.items() if v}=={k:v for k,v in rhs.items() if v}
    V=[[1]*d]
    if m==6:
        V += [[(-1)**w[0] if (w[0]-w[-1])%2 else 0 for w in W],
              [(-1)**w[0] if not (w[0]-w[-1])%2 else 0 for w in W]]
    for v in V:
        assert all(sum(a*b for a,b in zip(row,v))==0 for row in G)
    deleted=next((ix for ix in it.combinations(range(d),len(V))
                  if len(V)==1 or
                  (V[1][ix[1]]-V[1][ix[0]])*(V[2][ix[2]]-V[2][ix[0]]) !=
                  (V[1][ix[2]]-V[1][ix[0]])*(V[2][ix[1]]-V[2][ix[0]])),None)
    assert deleted is not None
    keep=[i for i in range(d) if i not in deleted]
    M=[[G[i][j] for j in keep] for i in keep];n=len(M)
    # Exact fraction-free elimination; each pivot is a leading principal
    # minor. Symmetry permits computing only the upper triangle.
    previous=1
    for k in range(n):
        p=M[k][k];assert p>0,(m,k,p)
        for i in range(k+1,n):
            a=M[k][i];row=M[i]
            for j in range(i,n):
                x=p*row[j]-a*M[k][j];q,r=divmod(x,previous)
                assert r==0
                row[j]=q
        previous=p
    print(f'm={m}: exact {d}x{d} Gram PSD, rank {n}, all cyclic coefficients match',flush=True)

if __name__=='__main__':
    for m in ([int(sys.argv[1])] if len(sys.argv)>1 else [5,6]):check(m)
