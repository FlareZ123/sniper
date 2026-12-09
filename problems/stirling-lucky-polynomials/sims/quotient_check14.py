from collections import Counter
from functools import lru_cache
from itertools import product
from math import factorial

def carries(c):
    q=[0]
    for x in c: q.append(max(0,q[-1]+x-1))
    q+=list(range(q[-1]-1,-1,-1))
    return q

@lru_cache(None)
def moves(c):
    q=carries(c)
    h=max((i for i in range(1,len(c)+1) if c[i-1]==1),default=0)
    out=[]
    for j in range(max(h,1),len(c)+1):
        if (j>h and c[j-1]==2) or (j==h and c[j-1]==1):
            b=next(i for i in range(j,len(q)) if q[i]==0)
            out.append((b-j,j,b,c[:j-1]+(c[j-1]-1,)+c[j:]))
    return out

@lru_cache(None)
def fibers(c):
    if not any(c): return Counter({():1})
    v=Counter()
    for d,j,b,t in moves(c):
        for w,m in fibers(t).items(): v[(d,)+w]+=m
    return v

def canon(c):
    out=[];q=0
    for a in c:
        if q+a:out.append(a)
        q=max(0,q+a-1)
    while out and out[-1]==0:out.pop()
    return tuple(out)

def fast_edges(c):
    assert canon(c)==c
    out=[]
    for d,j,b,t in moves(c):
        if b<=len(c):
            assert t[b-1]==0
            t=t[:b-1]+t[b:]
        while t and t[-1]==0:t=t[:-1]
        assert t==canon(t)
        out.append((d,t))
    return Counter(out)

def hook(c):
    q=carries(c);t=0;r=[0,0];den=[1,1]
    for i,a in enumerate(c,1):
        if a==2:t+=1
        elif a==1:
            k=q[i]%2;r[k]+=1;den[k]*=t+r[k]
    return min(factorial(t+r[k])//den[k] for k in (0,1))

for n in range(0,9):
    for c in product(range(3),repeat=n):
        cp=canon(c)
        assert Counter((d,canon(t)) for d,j,b,t in moves(c))==fast_edges(cp),(c,cp)
        if n<=6:
            assert max(fibers(c).values())<=hook(c),(c,hook(c),max(fibers(c).values()))
    print(n,'transition quotient PASS', 'and hook PASS' if n<=6 else '',flush=True)
