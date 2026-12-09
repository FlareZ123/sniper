#!/usr/bin/env python3
"""Exact proof checker. Run from any directory; no third-party dependencies."""
from pathlib import Path
from fractions import Fraction
from math import prod
import base64,zlib,hashlib
def states(n,r,mask,x):
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    assert 0<=r<n and 0<=mask<1<<len(pairs)
    es=[e for i,e in enumerate(pairs) if mask>>i&1]
    nb=[{i} for i in range(n)]
    for i,j in es: nb[i].add(j); nb[j].add(i)
    seen={0}
    while True:
        old=len(seen); seen|=set().union(*(nb[i] for i in seen))
        if len(seen)==old: break
    assert len(seen)==n
    A=B=C=0; V=set(range(n))
    for s in range(1<<n):
        S={i for i in range(n) if s>>i&1}
        N=set().union(*(nb[i] for i in S)); w=x**len(S)
        if N==V:
            if r in S: A+=w
            else: B+=w
        elif N==V-{r}: C+=w
    return A,B,C,len(es)
def check(m):
    p=Path(__file__).with_name(f"minus-{m}-branches-agent15.txt")
    if m in (14,16):
        raw=zlib.decompress(base64.b64decode(p.with_suffix(".txt.zlib.b64").read_text()))
        assert hashlib.sha256(raw).hexdigest()=={14:"fc62c850b2c8581745793ba017e7a0b07906ad067e0369000d483bd284539f6c",16:"6ebfcaaf74ea659560c7cff9659b50d1f3a1059158a46a4408599c6caed1c8e0"}[m]
        content=raw.decode()
    else:
        content=p.read_text()
    data=[list(map(int,l.split())) for l in content.splitlines() if l.strip()]
    n=1; edges=0; ratio=Fraction(1); Ds=[]; Ts=[]; Bs=[]
    for c,a,b,k,r,mask in data:
        assert c>0 and b>0
        A,B,C,e=states(k,r,mask,-m); D=A+B; T=D+C
        assert T!=0 and Fraction(D,T)==Fraction(a,b)
        n+=c*k; edges+=c*(e+1); ratio*=Fraction(a,b)**c
        Ds.append(D**c); Ts.append(T**c); Bs.append(B**c)
    assert prod(Bs)==0 and ratio==m
    assert -m*prod(Ts)+prod(Ds)-prod(Bs)==0
    assert (n,edges)=={10:(519,922),12:(3899,6580),14:(234051,397825),16:(21100,35158)}[m]
    print(f"m={m}: order={n}, edges={edges}, branch types={len(data)}, branches={sum(r[0] for r in data)}, ratio={ratio}, D=0")
if __name__=="__main__":
    for m in (10,12,14,16): check(m)
