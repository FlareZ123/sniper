#!/usr/bin/env python3
"""Multiplicative displacement arrays; standard-library exact constructors."""
from itertools import accumulate
from pathlib import Path
import string

def check(A):
    n=len(A)+1
    assert n>=2 and all(sorted(p)==list(range(n)) for p in A)
    for i in range(n):
        assert sorted(abs(A[t][(i-t)%n]-(i-t)%n) for t in range(n-1))==list(range(1,n))
    return n

def product(A,B):
    a,b=check(A),check(B)
    C=[]
    for t in range(a*b-1):
        u,v=divmod(t,b)
        p=[]
        for s in range(a*b):
            z,e=divmod(s,b)
            if v==b-1:p.append(b*A[u][z]+e)
            else:p.append(b*(a-1-z)+B[v][e])
        C.append(p)
    check(C)
    return C

def fence(A):
    H=check(A);L=2*H;W=H*(L-1);rows=[];joints=set()
    for i in range(H):
        r=[]
        for t in range(H-1):
            s=(i-t)%H;x=H+A[t][s]-s
            r.extend([x,L-x])
            if s==0:r.append(H)
        if i==H-1:r.append(H)
        assert sorted(r)==list(range(1,L))
        assert sum(r)==W
        for x in [i]+[i+x for x in accumulate(r)]:
            assert x not in joints
            joints.add(x)
        rows.append(r)
    assert joints==set(range(W+H))
    return rows

def corral(A,n=None):
    H=check(A);n=2*H-1 if n is None else n
    assert n>=2*H-1;rows=fence(A);W=n*(n+1)//2;seen=set()
    for i,r in enumerate(rows):
        r.extend(range(2*H,n+1))
        assert sorted(r)==list(range(1,n+1))
        for x in [i]+[i+y for y in list(accumulate(r))[:-1]]:
            assert x%W not in seen;seen.add(x%W)
    if n==2*H-1:assert seen==set(range(W))
    return rows

def barrycade(A,n=None):
    H=check(A);L=2*H;n=L if n is None else n
    assert n>=L;rows=[];seen=set()
    for i,r in enumerate(fence(A)):
        if i:
            a,b=r.index(i),r.index(L-i);assert abs(a-b)==1;j=min(a,b)
            r=[i]+r[:j]+[L]+r[j+2:]
        r=r+list(range(L+1,n+1))+[L-i]
        assert sorted(r)==list(range(1,n+1))
        for x in list(accumulate(r))[:-1]:
            assert x not in seen;seen.add(x)
        rows.append(r)
    return rows

def load_seeds():
    alpha=string.digits+string.ascii_lowercase+string.ascii_uppercase
    S={2:[[1,0]]}
    for l in Path(__file__).with_name('displacement-seeds-agent101.txt').read_text().splitlines():
        if not l.strip():continue
        h,s=l.split();A=[[alpha.index(c) for c in p] for p in s.split(',')]
        assert check(A)==int(h);S[int(h)]=A
    return S

if __name__=='__main__':
    S=load_seeds()
    for h,A in S.items():
        corral(A);corral(A,2*h+3);barrycade(A);barrycade(A,2*h+5);print('PASS base',h)
    for a,b in [(14,18),(22,14),(26,18),(14,2),(2,26)]:
        C=product(S[a],S[b]);corral(C);barrycade(C);print('PASS product',a,b,a*b)
