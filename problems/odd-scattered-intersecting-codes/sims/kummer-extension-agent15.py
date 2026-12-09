#!/usr/bin/env python3
"""Replay the Kummer degree-seven certificates; standard library only."""
from itertools import product

def field(p,f):
    n=p**3
    d=[(i%p,i//p%p,i//p**2) for i in range(n)]
    def rep(v): return sum((x%p)*p**i for i,x in enumerate(v))
    def add(a,b): return rep(x+y for x,y in zip(d[a],d[b]))
    def sub(a,b): return rep(x-y for x,y in zip(d[a],d[b]))
    def mul(a,b):
        v=[0]*5
        for i in range(3):
            for j in range(3): v[i+j]+=d[a][i]*d[b][j]
        for i in (4,3):
            for j in range(3): v[i-3+j]-=v[i]*f[j]
        return rep(v[:3])
    def power(x,n):
        y=1
        while n:
            if n&1:y=mul(y,x)
            x=mul(x,x);n//=2
        return y
    assert all((x**3+f[2]*x*x+f[1]*x+f[0])%p for x in range(p))
    return n,add,sub,mul,power

def check(p,f,a,b,bad):
    n,A,S,M,P=field(p,f)
    q=p if p%7==2 else p*p
    assert q%7==2 and P(b,(n-1)//7)!=1
    assert M(b,M(M(P(a,4),P(a,2*q)),P(a,q*q)))==1
    def det(x):
        u,v,w=x
        return A(S(M(u[0],S(M(v[1],w[2]),M(v[2],w[1]))),
                   M(u[1],S(M(v[0],w[2]),M(v[2],w[0])))),
                   M(u[2],S(M(v[0],w[1]),M(v[1],w[0]))))
    def D(i,h,j):
        c=[0,i,M(a,P(i,q)),h,0,0,M(P(a,3),P(h,q))]
        c[4]=M(P(a,2),P(c[2],q))
        c[5]=M(M(b,P(a,6)),P(c[6],q))
        return det([[c[r-k] for k in range(3)] for r in range(3,7) if r!=j])
    for j,(i,h) in bad.items():assert (i or h) and D(i,h,j)==0
    assert D(1,0,4)==0 and D(0,1,5)==0
    if p==2:
        assert all(D(i,h,3) for i,h in product(range(n),repeat=2) if i or h)
        print("q=2: all 63 nonzero pairs PASS")
    else:print(f"q={p}: four explicit bad coordinate directions PASS")

if __name__=="__main__":
    check(2,(1,0,1),2,4,{6:(1,7)})
    check(11,(1,0,4),11,179,{3:(1,671),6:(12,622)})
    check(23,(1,0,3),23,10114,{3:(1,2335),6:(25,10184)})
