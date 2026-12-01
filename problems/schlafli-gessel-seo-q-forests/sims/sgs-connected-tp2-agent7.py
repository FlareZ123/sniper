#!/usr/bin/env python3
"""Integer regression for adjacent and corner-zero connected SGS TP2."""
from math import factorial,comb
from functools import lru_cache

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):z[i+j]+=x*y
    return tuple(z)
def sub(p,q):
    assert len(p)==len(q)
    return tuple(x-y for x,y in zip(p,q))
def scale(p,k):return tuple(k*x for x in p)
@lru_cache(None)
def R(n):
    p=(1,)
    for i in range(1,n+1):p=mul(p,(i,n+1-i))
    return p

def maxbin(a,b,k):return max(comb(a,p)*comb(b,k-p) for p in range(max(0,k-b),min(a,k)+1))
def major(u,s,t):
    return all(maxbin(u,u+s+t,k)>=maxbin(u+s,u+t,k) for k in range((2*u+s+t)//2+1))
def difference(u,s,t):
    p=mul(R(u),R(u+s+t));q=mul(R(u+s),R(u+t))
    return sub(scale(p,factorial(u+s)*factorial(u+t)),scale(q,factorial(u)*factorial(u+s+t)))

def main():
    adj=corner=general=0
    for n in range(2,81):
        W=(1,)
        for i in range(2,n):W=mul(W,mul((i,n+1-i),(i,n+1-i)))
        lower=mul((0,n*n,3*n-1,n*n,0),W)
        d=sub(scale(mul(R(n-1),R(n+1)),n),scale(mul(R(n),R(n)),n+1))
        assert min(sub(d,lower))>=0 and min(d[1:-1])>0 and d[0]==d[-1]==0
        adj+=1
    for s in range(1,41):
        for t in range(s,41):
            d=difference(0,s,t)
            assert min(d[1:-1])>0 and d[0]==d[-1]==0
            assert major(0,s,t)
            corner+=1
    for u in range(1,9):
        for s in range(1,11):
            for t in range(s,11):
                if major(u,s,t):
                    d=difference(u,s,t)
                    assert min(d)>=0
                    general+=1
    assert not major(1,1,1) and min(difference(1,1,1))>=0
    print(f'PASS {adj} adjacent sharp lower bounds, {corner} corner-zero cases, {general} additional exact majorization certificates')
if __name__=='__main__':main()
