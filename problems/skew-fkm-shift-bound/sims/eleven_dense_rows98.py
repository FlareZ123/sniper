#!/usr/bin/env python3
"""Exact rational diagnostics for eleven geometrically separated dense rows."""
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
        for j in range(i+1,r+1):
            H[i][j]=max(H[h][i]+cache[h,i,j] for h in range(i))
    return max(H[i][r] for i in range(1,r))

R=F(100,289)+9*F(10000,1014049)
T=F(1000,6647)+9*F(10000,1014049)/90
SH=F(7,8)+F(7,8)**3/(6*(1-F(7,8)**2/20))
CH=1+F(7,8)**2/(2*(1-F(7,8)**2/12))

def verify(m,q,x):
    p=(m,m)+tuple(m*q**i for i in range(1,10))
    assert all(1<=x[i]<=3*p[i]//10 for i in range(10))
    assert all(x[i-1]+x[i]<=p[i]+1 for i in range(1,10))
    base=[edge(p,x,i,i+1,i+2) for i in range(10)]
    rho=max_load(p,x,False); tau=max_load(p,x,True); n=sum(p)
    for i in range(10):
        for j in range(i+1,11):
            for k in range(j+1,12):
                e,ee=edge(p,x,i,j,k)
                assert e<=base[j-1][0],(m,q,x,j,e,base[j-1][0])
                assert ee<=(F(1000,6647) if j==1 else F(10000,1014049)/90)
    assert rho<=R<F(7,16) and tau<=T<F(1,6) and n>=10**20
    assert SH+F(2,6*n)*CH<1
    return rho,tau,SH+F(2,6*n)*CH

def main():
    cases=0; worst=F(0)
    for q,m in ((100,100),(101,100)):
        p=(m,m)+tuple(m*q**i for i in range(1,10)); v=[(1,3*p[i]//10) for i in range(10)]
        for mask in range(1<<10):
            x=tuple(v[i][(mask>>i)&1] for i in range(10))
            _,_,b=verify(m,q,x); worst=max(worst,b); cases+=1
    rng=Random(9811)
    for _ in range(2):
        q=rng.randint(100,1000); m=rng.randint(100,10000)
        p=(m,m)+tuple(m*q**i for i in range(1,10))
        x=tuple(rng.randint(1,3*p[i]//10) for i in range(10))
        _,_,b=verify(m,q,x); worst=max(worst,b); cases+=1
    p=(100,100)+tuple(100*100**i for i in range(1,10))
    x=tuple(3*p[i]//10 for i in range(10)); rho,tau,b=verify(100,100,x)
    print(f"PASS: {cases} exact rational eleven-row profiles; exact O(r^3) max-load DP and all interval edges")
    print(f"boundary rho={rho}, tau={tau}, analytic budget={b}; tested margin={1-worst}")

if __name__=="__main__": main()
