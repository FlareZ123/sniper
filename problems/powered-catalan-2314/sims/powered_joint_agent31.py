#!/usr/bin/env python3
"""Independent exact integer checks for the last-four-statistic identity.
Usage: python powered_joint_agent31.py [max_n=12] [literal_max_n=8]
No external dependencies. DP and literal avoidance tests use distinct methods.
"""
from collections import Counter
from functools import lru_cache as cache
from itertools import permutations, product
from math import comb
import sys

ONE = Counter({(0,0,0): 1})

def project(C):
    out = Counter()
    for (v,w,q),c in C.items(): out[0,w,q] += c
    return out
@cache(None)
def unmark(kind,a,b):
    return project({'G':G,'P':P}[kind](a,b))

def add(out,A,B=ONE,m=1,dv=1,dw=0,dq=0):
    for (v,w,q),a in A.items():
        for (i,j,k),b in B.items():
            out[v+i+dv,w+j+dw,q+k+dq] += m*a*b

@cache(None)
def F(a,b):
    # a low labels, b high labels; ascent tops high, only high RTL maxima marked.
    if a+b==0:return ONE
    high=(a==0)
    a-=not high;b-=high
    out=Counter();add(out,F(a,b),dw=int(high))
    for s in range(b):
        for i in range(a+1):
            for j in range(s+1):
                add(out,F(a-i+s-j,b-s-1),unmark('G',i,j+1),comb(a,i)*comb(s,j),dq=1)
    return out

@cache(None)
def G(a,b):return H(a,0,b)

@cache(None)
def H(a,b,c):
    if a==0:return F(b,c)
    a-=1;out=Counter()
    if a+b+c:add(out,H(a,b,c))
    for s in range(c):
        for i in range(a+1):
            for j in range(b+1):
                for k in range(s+1):
                    if a-i+b-j+s-k+c-s-1==0:continue
                    add(out,H(a-i,b-j+s-k,c-s-1),unmark('G',i+j,k+1),comb(a,i)*comb(b,j)*comb(s,k),dq=1)
    return out

@cache(None)
def P(a,b):
    # Last rank distinguished, a labels below it, b above it.
    out=Counter()
    if a==0:
        add(out,F(0,b),dw=1);return out
    a-=1
    for i in range(a+1):
        add(out,F(a-i,b),unmark('P',i,0),comb(a,i),dq=1)
        for s in range(b):
            for j in range(s+1):
                add(out,F(a-i+s-j,b-s-1),unmark('P',i,j+1),comb(a,i)*comb(s,j),dq=1)
    return out

@cache(None)
def I(a,b):
    # length a+b+1, last inversion entry b; (zeros,max,rmin,rep).
    if a==b==0:return Counter({(1,1,1,0):1})
    parent=I(a-1,0) if b==0 else I(a,b-1)
    out=Counter()
    for (h,v,w,q),c in parent.items():
        if b!=1:
            out[h+1,v,w,q+1]+=c
            if h>=2:
                out[h,v+1,w,q]+=c
                if h>2:out[h,v,w,q]+=(h-2)*c
        if b!=0:
            out[1,v+1,w+1,q]+=c
            for k in range(2,h):
                out[k,v+1,w+1,q]+=c
                out[k,v,w+1,q]+=(k-1)*c
            if h>=2:out[h,v,w+1,q]+=c
    return out

def agg(C):
    out=Counter()
    for (h,v,w,q),c in C.items():out[v,w,q]+=c
    return out

def records(p,minimum=True):
    b=float('inf') if minimum else -1;r=0
    for x in p:
        if (x<b if minimum else x>b):r+=1;b=x
    return r

def literal(n):
    P0=[Counter() for _ in range(n)]; I0=[Counter() for _ in range(n)]
    for p in permutations(range(1,n+1)):
        suffix=[-1]*(n+1)
        for i in range(n-1,-1,-1):suffix[i]=max(p[i],suffix[i+1])
        if any(p[j]<p[i]<p[i+1]<suffix[j+1] for i in range(n-1) for j in range(i+2,n-1)):continue
        P0[n-p[-1]][records(p),records(reversed(p),False),sum(x<y for x,y in zip(p,p[1:]))]+=1
    for e in product(*(range(i) for i in range(1,n+1))):
        if any(e[i]==e[j]>e[k] for i in range(n) for j in range(i+1,n) for k in range(j+1,n)):continue
        I0[e[-1]][sum(x==i for i,x in enumerate(e)),records(reversed(e)),n-len(set(e))]+=1
    assert P0==I0
    return P0

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 12
    lit=int(sys.argv[2]) if len(sys.argv)>2 else 8
    for n in range(1,N+1):
        p=[P(n-1-b,b) for b in range(n)];i=[agg(I(n-1-b,b)) for b in range(n)]
        assert p==i,(n,p,i)
        if n<=lit:assert p==literal(n)
        print(n,sum(sum(C.values()) for C in p),sum(len(C) for C in p),'PASS',flush=True)
