#!/usr/bin/env python3
"""Exact standalone verification of three-mark zero-uncovered-row certificates.
The compressed JSON data are pairs (nonnegative rational, product/square label).
No numerical solver, external package, or floating point is used in verification.
"""
import base64, json, zlib
from collections import defaultdict
from fractions import Fraction
from itertools import combinations

CERT = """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"""

def mul(A,B):
    c=defaultdict(int)
    for i,v in A.items():
        for j,w in B.items():
            c[tuple(sorted(i+j))]+=v*w
    return {k:v for k,v in c.items() if v}

def add(A,B,c=1):
    z=defaultdict(int,A)
    for k,v in B.items():
        z[k]+=c*v
    return {k:v for k,v in z.items() if v}

def polynomial(regime):
    F=[{(i,):1} for i in range(6)]
    F += [{():1,(0,):-1,(4,):-1,(5,):-1},
          {():1,(1,):-1,(3,):-1,(5,):-1},
          {():1,(2,):-1,(3,):-1,(4,):-1},
          {():1,(0,):-1,(1,):-1,(2,):-1},
          {(0,):1,(1,):-1},{(1,):1,(2,):-1}]
    if regime:
        F.append({():-1,(regime-1,):3})
    F.append({():1,(regime,):-3})
    A=[{(i,):1} for i in range(3)]
    C=[{():-1,(i,):3} if i<regime else {} for i in range(3)]
    D=[add(A[i],mul(C[i],{():1,(i,):-1}),-1) for i in range(3)]
    p={}
    for i in range(3):
        p=add(p,mul(D[i],{(i+3,):1}))
    for i,j in combinations(range(3),2):
        z=add(add(add({():-1},A[i],3),A[j],3),add(C[i],C[j]),-1)
        p=add(p,mul(z,{(i+3,j+3):1}),-1)
    S=[]
    for i in range(6):
        f={():1,(i,):-2}
        S.append(mul(f,f))
    for i,j in combinations(range(6),2):
        for f in [{(i,):1,(j,):-1},{():1,(i,):-1,(j,):-1}]:
            S.append(mul(f,f))
    return F,S,p

def check():
    certs=json.loads(zlib.decompress(base64.b64decode(CERT)))
    assert len(certs)==3
    for regime,sol in enumerate(certs):
        F,S,target=polynomial(regime)
        out={}
        for c,lab in sol:
            coef=Fraction(c)
            assert coef>=0
            if lab[0]=='P':
                p={():1}; seq=lab[1]
            else:
                assert lab[0]=='S'
                p=S[lab[1]]; seq=lab[2]
            for i in seq:
                p=mul(p,F[i])
            out=add(out,p,coef)
        assert out==target,(regime,out,target)
        print("PASS",regime,len(sol))
    assert [len(s) for s in certs]==[36,130,129]

if __name__=="__main__":
    check()
