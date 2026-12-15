#!/usr/bin/env python3
"""Exact finite regression for Agent14 growing-divisor CRT theorem; not proof."""
from functools import lru_cache
from math import gcd

def trim(a):
    while a and a[-1] == 0:
        a.pop()
    return a
def mul(a,b):
    if not a or not b: return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: c[i+j]+=x*y
    return trim(c)
def divrem(a,b):
    assert b and b[-1]==1
    a=trim(list(a)); q=[0]*max(0,len(a)-len(b)+1)
    while len(a)>=len(b):
        i=len(a)-len(b); x=a[-1]; q[i]=x
        for j,y in enumerate(b):
            if y: a[i+j]-=x*y
        trim(a)
    return trim(q),a
def power_minus_one(n):
    return [-1]+[0]*(n-1)+[1]
def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]
@lru_cache(None)
def phi_poly(n):
    a=power_minus_one(n)
    for d in divisors(n)[:-1]:
        a,r=divrem(a,phi_poly(d))
        assert not r
    return tuple(a)
def ev(a,y):
    s=0
    for x in reversed(a): s=s*y+x
    return s
def norm(a): return sum(map(abs,a))
def inv_trunc(a,n):
    assert a[0]==1
    c=[1]+[0]*n
    for i in range(1,n+1):
        c[i]=-sum(a[j]*c[i-j] for j in range(1,min(i+1,len(a))) if a[j])
    return c
def main():
    count=crt=quot=0
    for d in list(range(3,152,2))+[165,195,231,315,385,455,715,1001]:
        phi=list(phi_poly(d))
        phineg=[x*(-1)**i for i,x in enumerate(phi)]
        ap,r=divrem(power_minus_one(d),phi); assert not r
        xp=power_minus_one(d);xp[0]=1
        am,r=divrem(xp,phineg);assert not r
        P=mul(ap,am); M=len(P)-1
        assert M==2*(d-(len(phi)-1))
        assert all(P[i]==0 for i in range(1,len(P),2))
        assert not divrem(power_minus_one(2*d),P)[1]
        x=[0]*d+[1]
        T,Q=divrem(x,P)
        assert Q and len(Q)%2==0 and len(Q)<=M
        assert all(Q[i]==0 for i in range(0,len(Q),2))
        assert divrem(mul(Q,Q),P)[1]==[1]
        H=(2*d+1)**len(divisors(d))
        assert norm(P)<=H
        inv=inv_trunc(P[::-1],2*d)
        assert norm(inv)<=H
        assert T==trim(inv[:max(0,d-M+1)][::-1])
        assert norm(T)<=H and norm(Q)<=1+H*H
        PP=mul(P,P);S,R=divrem(x,PP)
        assert norm(S)<=H*H and norm(R)<=1+H**4
        if d>=2*M and d-2*M<2*(M-(len(Q)-1)): quot+=1
        for y in (2,4,8):
            a,c=ev(ap,y),ev(am,y)
            assert gcd(a,c)==1
            q=ev(Q,y);assert (q-1)%a==0 and (q+1)%c==0
            for t in (-1,1):
                s=-t
                for D in (2,4,10,102):
                    m0=t*D*(q-s)//2;n0=t*D*(q-t)//2
                    assert m0-n0==D
                    assert m0%(a if s==1 else c)==0
                    assert n0%(a if t==1 else c)==0
                    for J in (-2,0,7):
                        m=m0+J*ev(P,y);n=n0+J*ev(P,y)
                        assert m-n==D and (m+n)//2==J*ev(P,y)+t*D*q//2
                        crt+=1
        count+=1
    identities=0
    for e in range(3,60,2):
        h=2*e
        for k in range(1,12):
            p=1+k*h;q=p+h;Y=(p+q)//2
            for r in range(1,12,2):
                for t in (-1,1):
                    D=h*r+2*t;n=r*p+2*t*k;m=n+D
                    x=m*p-t
                    assert x==n*q+t
                    V=(m+n)//2
                    assert D*Y-h*V==2*t
                    assert 4*x==4*Y*V-h*D
                    assert 4*D*x==4*h*V**2+8*t*V-h*D**2
                    z=e*D;v=D*Y-t
                    assert v*v==z*z+1+2*z*x
                    identities+=1
    print(f"PASS: {count} odd divisors, {crt} CRT instances, {identities} cofactor/Pell identities, {quot} quotient-degree cases")
if __name__=="__main__":main()
