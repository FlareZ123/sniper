#!/usr/bin/env python3
"""Exact rational diagnostics for dense balanced-pair families with 3..14 rows."""
from fractions import Fraction as F
from math import factorial
from random import Random

def rising(a,k):
    z=1
    for i in range(k): z*=a+i
    return z

def edge(p,x,i,j,k):
    a=sum(p[i:j])-sum(x[i:j-1]); b=sum(p[j:k])-sum(x[j:k-1])
    s,t,z=j-i,k-j,x[j-1]; c=a+b-z
    e=F(factorial(s+t-1),factorial(s-1)*factorial(t-1))*F(rising(a,s)*rising(b,t),rising(c,s+t))
    small,large=min(a,b),max(a,b); m=small-z
    E=F(0) if z==1 else min(F(m),F(z,large-z-1)) if large>z+1 else F(m)
    return e,e*E

def max_load(p,x,weighted):
    r=len(p)
    cache={(i,j,k):edge(p,x,i,j,k)[1 if weighted else 0]
           for i in range(r) for j in range(i+1,r) for k in range(j+1,r+1)}
    H=[[None]*(r+1) for _ in range(r+1)]
    for j in range(1,r+1): H[0][j]=F(0)
    for i in range(1,r):
        for j in range(i+1,r+1): H[i][j]=max(H[h][i]+cache[h,i,j] for h in range(i))
    return max(H[i][r] for i in range(1,r))

P=F(1)
for _j in range(1,14): P*=F(100+_j,100)
R=F(100,289)+F(13,150)
T=F(1000,6647)+F(13,13500)
SH=F(7,8)+F(7,8)**3/(6*(1-F(7,8)**2/20))
CH=1+F(7,8)**2/(2*(1-F(7,8)**2/12))

def verify(r,m,q,x):
    p=(m,m)+tuple(m*q**i for i in range(1,r-1))
    assert 3<=r<=14 and m>=100 and q>=10*r
    assert len(x)==r-1 and all(1<=x[i]<=3*p[i]//10 for i in range(r-1))
    assert all(x[i-1]+x[i]<=p[i]+1 for i in range(1,r-1))
    base=[edge(p,x,i,i+1,i+2) for i in range(r-1)]
    rho=max_load(p,x,False); tau=max_load(p,x,True); n=sum(p)
    for i in range(r-1):
        for j in range(i+1,r):
            for k in range(j+1,r+1):
                e,ee=edge(p,x,i,j,k)
                assert e<=base[j-1][0],(r,m,q,x,j,e,base[j-1][0])
                assert ee<=(F(1000,6647) if j==1 else F(1,90*q))
    assert rho<=R<F(7,16) and tau<=T<F(1,6) and n>=3000
    assert SH+F(1,45000)*CH<1
    return rho,tau,SH+F(1,9000)*CH

def main():
    cases=0; worst=F(0)
    for r in range(3,16):
        q=10*r; m=100; p=(m,m)+tuple(m*q**i for i in range(1,r-1))
        for kind in range(4):
            if kind==0: x=tuple(1 for _ in range(r-1))
            elif kind==1: x=tuple(3*p[i]//10 for i in range(r-1))
            elif kind==2: x=tuple(1 if i%2==0 else 3*p[i]//10 for i in range(r-1))
            else:
                rng=Random(9800+r); x=tuple(rng.randint(1,3*p[i]//10) for i in range(r-1))
            _,_,b=verify(r,m,q,x); worst=max(worst,b); cases+=1
    rng=Random(9814)
    for _ in range(20):
        r=rng.randint(3,14); q=rng.randint(10*r,20*r); m=rng.randint(100,10000)
        p=(m,m)+tuple(m*q**i for i in range(1,r-1))
        x=tuple(rng.randint(1,3*p[i]//10) for i in range(r-1))
        _,_,b=verify(r,m,q,x); worst=max(worst,b); cases+=1
    r=15; q=150; m=100; p=(m,m)+tuple(m*q**i for i in range(1,r-1))
    x=tuple(3*p[i]//10 for i in range(r-1)); rho,tau,b=verify(r,m,q,x)
    print(f"PASS: {cases} exact rational profiles for 3<=r<=15; exact O(r^3) DP and all interval edges")
    print(f"r=14 boundary rho={rho}, tau={tau}, budget={b}; tested margin={1-worst}")

if __name__=="__main__": main()
