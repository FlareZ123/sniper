#!/usr/bin/env python3
"""Exact diagnostic for Agent 63's integrated gap identities and sharpness.
No sampling is used in the theorem proof. Python standard library only."""
import random
from math import comb

def literal(c, limit):
    L = len(c)
    h, b, P, T = [1], [0], [-1], 2
    for n in range(1, limit + 1):
        x = sum(c[i-1] * h[n-i] for i in range(1, min(n,L)+1)) + (n < L)
        b.append(T-x)
        h.append(x)
        T += x
        P.append(P[-1]+b[-1]-1)
        baseline = n*(n-1)//2 if n<L else (L-1)*(L-2)//2+L*(n-L+1)
        g = baseline + sum(c[i-1]*P[n-i] for i in range(2,min(n,L)+1))
        assert g == b[n], (c,n,g,b[n])
    return h,b,P

def check_even_family(p):
    assert p>=9 and p%4 in (1,2)
    L=2*p+2
    C,D=(p+2)*(p-1)//4,p+2
    c=[0]*L
    c[0],c[p],c[p+1],c[-1]=1,C,D,1
    _,b,_=literal(c,L-1)
    B,u,v,w=b[-1],b[p+1],b[p+2],b[p+3]
    assert v==w==0 and min(b)>=0
    N=(B+2*L+C*(u+v-2)+D*(b[p]+u-2))//2
    c[-1]=N
    _,b,_=literal(c,L+2)
    assert min(b[:L+2])>=0 and b[-1] in (L-C-D,L-C-D+1) and b[-1]<0
    assert comb(p+1,3)>=L+3
    assert sum(c[i]*2**(L-i-1) for i in range(L)) < 2**L
    return L,C,D,N,b[L:L+3]

if __name__=="__main__":
    rng=random.Random(6312)
    count=0
    for L in range(2,20):
        for _ in range(200):
            c=[1]+[rng.randrange(10) for _ in range(L-2)]+[rng.randrange(1,10)]
            literal(c,3*L-1)
            count+=1
    print("Exact integrated identities, all indices of",count,"profiles: PASS")
    for p in range(9,201):
        if p%4 in (1,2):
            r=check_even_family(p)
            if p==9:
                print("First even boundary example:",r)
    print("Even sharp family p<=200: PASS")
