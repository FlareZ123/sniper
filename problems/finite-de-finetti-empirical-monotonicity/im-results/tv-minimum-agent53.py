#!/usr/bin/env python3
"""Exact TV witnesses, k=N-1, arbitrary finite alphabet; standard library only."""
from fractions import Fraction as F
from math import factorial, prod
from collections import defaultdict

W5 = {
    (0,0,0,0,3,3):14,
    (0,0,0,2,2,2):9,
    (1,0,0,0,0,5):2,
    (1,0,1,1,1,2):14,
    (1,1,1,1,1,1):28,
    (2,0,0,0,0,4):6,
    (2,0,0,0,2,2):11,
    (2,0,1,1,1,1):4,
    (5,0,0,0,0,1):3,
}
W6 = {
    (1,1,1,1,1,1,1):997,
    (1,1,1,1,1,2):65,
    (1,1,1,1,3):496,
    (1,2,2,2):686,
    (1,3,3):982,
    (1,6):539,
    (2,2,3):257,
    (3,4):325,
}

def orbit5(a):
    return (a[0],)+tuple(sorted(a[1:]))

def orbit6(a):
    return tuple(sorted(x for x in a if x))

def compositions(k,c):
    if c==1:
        yield (k,)
    else:
        for a in range(k+1):
            for b in compositions(k-a,c-1):
                yield (a,)+b

def iid_counts(a,k,orbit):
    out=defaultdict(F)
    m=sum(a)
    for z in compositions(k,len(a)):
        num=factorial(k)//prod(factorial(x) for x in z)
        num*=prod(ai**zi for ai,zi in zip(a,z))
        if num:out[orbit(z)]+=F(num,m**k)
    assert sum(out.values())==1
    return out

def tv(p,q):
    return sum(abs(p.get(t,0)-q.get(t,0)) for t in p.keys()|q.keys())/2

def check(N,weights,orbit,expected):
    k=N-1
    p=defaultdict(F);q=defaultdict(F);r=defaultdict(F)
    S=sum(weights.values())
    for b,w in weights.items():
        assert sum(b)==N and len(b)<=N and w>0 and b==orbit(b)
        W=F(w,S)
        for j,bj in enumerate(b):
            if not bj:continue
            a=list(b);a[j]-=1
            p[orbit(a)]+=W*F(bj,N)
            for t,v in iid_counts(a,k,orbit).items():
                q[t]+=W*F(bj,N)*v
        for t,v in iid_counts(b,k,orbit).items():
            r[t]+=W*v
    assert sum(p.values())==sum(q.values())==sum(r.values())==1
    old,new=tv(p,q),tv(p,r)
    assert (S,old,new,new-old)==expected and new>old
    print('k,n,N',k,k,N,'weight sum',S,'old',old,'new',new,'increase',new-old)
    for t in sorted(p.keys()|q.keys()|r.keys()):
        print(t,str(p[t]-q[t]),str(p[t]-r[t]))

if __name__=='__main__':
    check(6,W5,orbit5,(91,F(41491,113750),F(21527,58968),F(1613,5265000)))
    check(7,W6,orbit6,(4347,F(2268005,9858996),F(122954936,511420203),F(1719039229,165700145772)))
    print('PASS: both exact finite-exchangeable TV witnesses')
