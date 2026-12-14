#!/usr/bin/env python3
"""Exact finite conductor-420 classification, using only Python integers.

The modular filter is necessary by cyclotomic divisibility. The two
survivors are separately checked by exact polynomial division.
"""
from functools import lru_cache
from collections import defaultdict

def trim(a):
    while len(a)>1 and a[-1]==0:
        a.pop()
    return a

def divide(a,b):
    a=trim(list(a))
    assert b[-1]==1
    if len(a)<len(b):
        return [0],a
    q=[0]*(len(a)-len(b)+1)
    for i in range(len(q)-1,-1,-1):
        q[i]=a[i+len(b)-1]
        for j,c in enumerate(b):
            a[i+j]-=q[i]*c
    return trim(q),trim(a)

@lru_cache(None)
def phi(m):
    a=[-1]+[0]*(m-1)+[1]
    for d in range(1,m):
        if m%d==0:
            a,r=divide(a,phi(d))
            assert r==[0]
    return a

def ev(poly,g,p):
    x=0
    for c in reversed(poly):
        x=(x*g+c)%p
    return x

def run():
    N=420
    P,G=10001461,9520062
    f=phi(N)
    assert len(f)==97
    assert ev(f,G,P)==0
    assert pow(G,N,P)==1
    assert all(pow(G,N//q,P)!=1 for q in (2,3,5,7))
    vals=[(pow(G,j,P)+pow(G,(-j)%N,P))%P for j in range(210)]
    lookup=defaultdict(list)
    for j,v in enumerate(vals):
        lookup[v].append(j)
    candidates=[]
    for a in range(210):
        for b in range(a,210):
            for c in lookup[(-2-vals[a]-vals[b])%P]:
                if c>=b:
                    candidates.append((a,b,c))
    assert candidates==[(84,140,168),(105,140,140)], candidates
    for t in candidates:
        pol=[0]*N
        pol[0]=2
        for j in t:
            pol[j]+=1
            pol[(-j)%N]+=1
        q,rem=divide(pol,f)
        assert rem==[0],(t,rem)
    print("Phi_420 degree:",len(f)-1)
    print("sorted pairs exhausted:",210*211//2)
    print("exact surviving triples:",candidates)
    print("full-support directed vectors:",6*8+3*8)

if __name__=="__main__":
    run()
