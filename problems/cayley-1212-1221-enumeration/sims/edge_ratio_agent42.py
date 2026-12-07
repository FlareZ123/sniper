#!/usr/bin/env python3
"""Exact small-index proof and finite diagnostics for fixed-edge decrement ratios."""
from math import comb
from fractions import Fraction
def C(n,k): return comb(n,k) if 0<=k<=n else 0
def c(t): return C(2*t,t)
def f(t,i): return C(2*t-i-1,t-1)
def g(t,i): return C(2*t+i,t)
def G(t,i): return 2**(i+1)*(2**i-1)*f(t,i)+g(t,i)-c(t)
def ratio(t,i):return Fraction(G(t,i+1),2*G(t,i))
def trim(a):
    while len(a)>1 and a[-1]==0:a.pop()
    return a
def add(a,b):return trim([(a[k] if k<len(a) else 0)+(b[k] if k<len(b) else 0) for k in range(max(len(a),len(b)))])
def scale(a,s):return trim([x*s for x in a])
def sub(a,b):return add(a,scale(b,-1))
def mul(a,b):
    r=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):r[i+j]+=x*y
    return trim(r)
def prod(a):
    p=[1]
    for q in a:p=mul(p,q)
    return p
def N(i,K):
    P=prod([[K-j+1,1] for j in range(1,i+1)])
    D=prod([[2*K-j,2] for j in range(1,i+1)])
    U=prod([[2*K+j,2] for j in range(1,i+1)])
    V=prod([[K+j,1] for j in range(1,i+1)])
    return add(scale(mul(P,V),2**i*(2**i-1)),mul(sub(U,V),D))
def W(i,K):return mul(mul([2*K-i-1,2],[K+i+1,1]),N(i,K))
def diff(i,K):return sub(mul(N(i+1,K+1),W(i,K)),mul(N(i+1,K),W(i,K+1)))
def ev(p,x):
    v=0
    for y in reversed(p):v=v*x+y
    return v
def certificate():
    ccount=pcount=0
    for i in range(2,32):
        K={2:3,3:5,4:7}.get(i,i*(i-1)//2)
        p=diff(i,K)
        assert p[0]>0 and min(p)>=0,(i,K)
        for t in range(1,K):
            assert ratio(t,i)<ratio(K,i),(i,t,K)
            ccount+=1
        pcount+=len(p)
        assert K<=i*(i+1)//2
        for t in range(K,K+3):
            assert Fraction(ev(N(i+1,K),t-K),2*ev(W(i,K),t-K))==ratio(t,i)
        print(i,K,len(p)-1,'PASS')
    print('finite coefficients',pcount,'early ratios',ccount)
if __name__=='__main__':certificate()
