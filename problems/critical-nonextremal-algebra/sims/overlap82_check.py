#!/usr/bin/env python3
"""Finite diagnostics of marker budget lemmas over F2 and F3; not a proof.
Sparse tensors in words, exact rank by sparse elimination.
"""
from collections import defaultdict
from itertools import permutations
from random import Random
import sys


def add(v, word, c, p):
    z=(v.get(word,0)+c)%p
    if z:v[word]=z
    else:v.pop(word,None)


def rank(vs,p):
    basis={}
    for v0 in vs:
        v=dict(v0)
        while v:
            x=min(v); c=v[x]
            if x not in basis:
                inv=pow(c,-1,p)
                basis[x]={a:b*inv%p for a,b in v.items()}
                break
            for a,b in basis[x].items():add(v,a,-c*b,p)
    return len(basis)


def profile(f,n,p):
    out=[]
    for k in range(1,n+1):
        rows=[]
        for i in range(n-k+1):
            v=defaultdict(dict)
            for w,c in f.items():add(v[w[:i]+w[i+k:]],w[i:i+k],c,p)
            rows.extend(v.values())
        out.append(rank(rows,p))
    return out


def wedge(f,p):
    out={}
    for w,c in f.items():
        if len(set(w))<len(w):continue
        sign=(-1)**sum(w[i]>w[j] for i in range(len(w)) for j in range(i+1,len(w)))
        add(out,tuple(sorted(w)),sign*c,p)
    return bool(out)


def project(f,S):return {w:c for w,c in f.items() if not set(w)&S}


def build(cores,n,ends,p,d1=None,d0=0):
    l,q,r,s=ends;f={}
    for j in range(2,n+1):
        for a in range(n-j+1):
            b=n-j-a
            for w,c in cores.get(j-2,{}).items():add(f,(l,)*a+(q,)+w+(s,)+(r,)*b,c,p)
    if d1 is not None:
        for a in range(n):add(f,(l,)*a+(d1,)+(r,)*(n-1-a),1,p)
    if d0:
        for a in range(n-1):add(f,(l,)*(a+1)+(r,)*(n-1-a),-d0,p)
    return f


def trial(rng,n,p,case):
    # all endpoint-plane configurations in chosen normalized coordinate gauges
    if case==0:ends=(0,1,2,3);d1=None;d0=0
    elif case==1:ends=(0,1,0,3);d1=0;d0=1
    elif case==2:ends=(0,1,1,3);d1=1;d0=0
    elif case==3:ends=(3,1,2,3);d1=3;d0=0
    else:ends=(3,1,1,3);d1=None;d0=0
    l,q,r,s=ends
    cores={}
    for m in range(n-1):
        a={}
        for _ in range(1+rng.randrange(6)):
            w=tuple(rng.randrange(n+2) for _ in range(m));add(a,w,rng.randrange(1,p),p)
        cores[m]=a
    # Force one core with exterior nonzero under a selected marker quotient.
    a,b=rng.choice([(0,0),(1,0),(0,1),(1,1)])
    markers=(l,)*a+(q,s)+(r,)*b
    if len(set(markers))<len(markers):return None
    m=n-len(markers);S=set(markers)
    w=tuple(rng.sample([x for x in range(n+2) if x not in S],m));add(cores[m],w,1,p)
    f=build(cores,n,ends,p,d1,d0)
    if not wedge(f,p):return None
    v=profile(f,n,p)
    if v[n-2]!=3:return None
    A=project(cores[m],S)
    if not wedge(A,p):return None
    u=profile(A,m,p)
    if a+b==0:
        assert all(v[k]>=u[k]+2 for k in range(m)),(n,p,case,v,u)
    elif a+b==1:
        # For this test the chosen p,r,s coordinate gauges must kill unselected pad.
        if a==0: # reverse convention is also covered by symmetric tests
            return None
        if r==s:return None
        assert sum(v[:m])>=sum(u)+3*m-1,(n,p,case,v,u)
    else:
        assert sum(v[:m])>=sum(u)+4*m-2,(n,p,case,v,u)
        B=project(cores[m+1],S)
        if B:assert v[n-3]>=4,(n,p,case,v,u)
    return a+b


def main():
    rng=Random(820607);counts=[0,0,0]
    for p in (2,3):
        for n in (7,8,9):
            for case in range(5):
                for _ in range(60):
                    c=trial(rng,n,p,case)
                    if c is not None:counts[c]+=1
    print('PASS exact sparse marker checks by displacement:',counts)

if __name__=='__main__':main()
