#!/usr/bin/env python3
"""Exact rank-one quotient identity for every four-run fence."""
from math import comb, factorial
from functools import lru_cache
from itertools import product
import random

def C(n,k): return comb(n,k) if 0<=k<=n else 0
def add(p,q):
    r=[0]*max(len(p),len(q))
    for i,x in enumerate(p): r[i]+=x
    for i,x in enumerate(q): r[i]+=x
    return tuple(r)
def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): r[i+j]+=x*y
    return tuple(r)
def scale(p,n): return tuple(n*x for x in p)
@lru_cache(None)
def rising(a,n,sgn=1):
    p=(1,)
    for i in range(n): p=mul(p,(a+i,sgn))
    return p
@lru_cache(None)
def chain(n,omit=0):
    p=(1,)
    for i in range(1,n+1):
        if i!=omit: p=mul(p,(i,1))
    return p
def stocks(a,b,d,c):
    N=a+b+d+c+1; r=[(0,)*a for _ in range(min(b,c)+1)]
    f=factorial(N)
    for i in range(a):
        for j in range(a-i):
            h=a-1-i-j
            m=f//(factorial(d+i+1)*factorial(b+c+j+1)*factorial(h))
            p=scale(mul(mul(rising(1,i,-1),rising(1,j,-1)),rising(0,h)),m)
            for k in range(len(r)): r[k]=add(r[k],scale(p,C(b,k)*C(c+j,c-k)))
    return r
def quotient(a,b,d,c):
    q=b+d; r=(0,)*(q+a+1)
    for k,p in enumerate(stocks(a,b,d,c)):
        s=mul(chain(b,k),chain(d))
        r=add(r,(0,)*(1+bool(k))+mul(s,p))
    delta=scale(chain(q),C(c+a,a))
    for l in range(1,min(q,c)+1):
        delta=add(delta,(0,)+scale(chain(q,l),C(q,l)*C(c+a,l+a)))
    return add(r,mul(rising(1,a,-1),delta))
def evaluate(p,t):
    r=0
    for x in reversed(p): r=r*t+x
    return r
def order_count(a,b,d,c,t):
    v=[1]*t
    for direction,n in [(-1,d),(1,a),(-1,b),(1,c)]:
        for _ in range(n):
            r=0; w=[0]*t
            for i in (range(t) if direction==1 else range(t-1,-1,-1)):
                r+=v[i]; w[i]=r
            v=w
    return sum(v)
def check(a,b,d,c,ts):
    p=mul(mul((0,1),chain(c)),quotient(a,b,d,c))
    N=a+b+d+c+1; assert len(p)==N+1
    f=factorial(N)
    for t in ts: assert evaluate(p,t)==f*order_count(a,b,d,c,t),(a,b,d,c,t)
if __name__=='__main__':
    checks=0
    for a,b,d,c in product(range(1,6),repeat=4):
        N=a+b+d+c+1
        check(a,b,d,c,range(N+1)); checks+=1
    rng=random.Random(450031)
    for _ in range(200):
        a,b,d,c=[rng.randrange(1,21) for _ in range(4)]
        check(a,b,d,c,[0,1,2,a,a+1,19,31]); checks+=1
    print(f'{checks} exact quotient cases; exhaustive degree-many evaluations on 625 cases, seeded larger tests on 200 cases')
