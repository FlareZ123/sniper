#!/usr/bin/env python3
"""Exact sanity checks for threshold/Harris core-satellite lower bound."""
from fractions import Fraction as F
from itertools import product, combinations
from math import factorial

def axis(adj,A):
    n=len(adj); dp=[0]*(1<<n); dp[0]=1
    for s,weight in enumerate(dp):
        if not weight:continue
        for v in range(n):
            if s>>v&1:continue
            active=adj[v]&s==adj[v]
            if active and not (A>>v&1):continue
            dp[s|1<<v]+=weight*(2 if active else 1)
    return F(dp[-1],factorial(n))

def domination(nbr,full):
    for r in range(1,len(nbr)+1):
        for sub in combinations(nbr,r):
            union=0
            for a in sub:union|=a
            if union==full:return r
    raise ValueError('core has isolates')

def bound(z,core,satA,satB):
    a=len(core); b=max(core).bit_length()
    other=[sum(1<<i for i in range(a) if core[i]>>j&1) for j in range(b)]
    D=domination(core,(1<<b)-1)+domination(other,(1<<a)-1)
    mA=[1+satB.count(1<<i) for i in range(a)]
    mB=[1+satA.count(1<<j) for j in range(b)]
    t=z/(2-z); v=(1-t)**D
    for m in mA+mB:
        v*=F(1,m*m)*(2-z**m)*(2**m-(2-z)**m)
    for mask in satA+satB:
        d=mask.bit_count()
        if d>=2:
            v*=z*(2-z)*(1-t**d/F(d+1))*(1+t/F(d+1))
    return v

def graph(core,satA,satB):
    a=len(core);b=max(core).bit_length();n=a+b+len(satA)+len(satB)
    adj=[0]*n
    def edge(u,v):adj[u]|=1<<v;adj[v]|=1<<u
    for i,mask in enumerate(core):
        for j in range(b):
            if mask>>j&1:edge(i,a+j)
    for k,mask in enumerate(satA):
        for j in range(b):
            if mask>>j&1:edge(a+b+k,a+j)
    for k,mask in enumerate(satB):
        for i in range(a):
            if mask>>i&1:edge(a+b+len(satA)+k,i)
    A=((1<<a)-1)|(((1<<len(satA))-1)<<(a+b));return adj,A

if __name__=='__main__':
    count=0
    for a,b in [(1,1),(1,2),(2,2),(2,3)]:
        for core in product(range(1,1<<b),repeat=a):
            union=0
            for x in core:union|=x
            if union!=(1<<b)-1:continue
            for satA in [(),*[(i,) for i in range(1,1<<b)],(1,1),((1<<b)-1,)*2]:
                for satB in [(),*[(i,) for i in range(1,1<<a)],(1,1),((1<<a)-1,)*2]:
                    adj,A=graph(core,satA,satB)
                    val=axis(adj,A)*axis(adj,((1<<len(adj))-1)^A)
                    for z in [F(1,2),F(7,10),F(3,4),F(9,10)]:
                        assert val>=bound(z,core,satA,satB)
                        count+=1
    print('Exact graph/threshold checks:',count)
    checks=0
    for d in range(2,31):
        u=F(d+2,2*(d+1)*(d*d-2)); s=1/(1+u)
        gamma=F(d+2)*s/(F(d+2)*s+2*(d+1)*(1-s))
        for k in range(d,101):
            G=(s*(2-s)+s*s/F(k+1))*(1-gamma**k/F(k+1))
            assert G>=s*(2-s);checks+=1
        z=1-F(1,2*d*d-1)
        U=lambda x:((2-x)**d*(d*x+2)-2)/F(d+1)
        V=lambda x:x**d*(2-F(d,d+1)*x)
        f0=lambda x:x*(2-x)
        assert U(z)*V(z)>f0(z)**(d+1)
        assert U(F(1))*V(F(1))<1
        lo,hi=z,F(1)
        for _ in range(36):
            mid=(lo+hi)/2
            if U(mid)*V(mid)>f0(mid)**(d+1):lo=mid
            else:hi=mid
        assert lo<hi
        for x in (lo,hi):
            e=1-x
            assert (1+e)**(2-d)>e*(d+4-d*e*e)
        checks+=1
    print('Exact degree-bound/crossing checks:',checks)
