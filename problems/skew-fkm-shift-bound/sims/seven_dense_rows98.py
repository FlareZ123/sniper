#!/usr/bin/env python3
"""Exact rational diagnostics for seven geometrically separated dense rows."""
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

def loads(p,x):
    r=len(p); out=[]
    for mask in range(1<<(r-1)):
        cuts=[0]+[j for j in range(1,r) if mask&(1<<(j-1))]+[r]
        rho=tau=F(0); terms=[]
        for i,j,k in zip(cuts,cuts[1:],cuts[2:]):
            e,ee=edge(p,x,i,j,k); rho+=e; tau+=ee; terms.append((j,e,ee))
        out.append((rho,tau,terms))
    return out

R=F(100,289)+5*F(6000,368449)
T=F(1000,6647)+5*F(6000,368449)/90
SH=F(6,7)+F(6,7)**3/(6*(1-F(6,7)**2/20))
CH=1+F(6,7)**2/(2*(1-F(6,7)**2/12))

def verify(m,q,x):
    p=(m,m,q*m,q*q*m,q**3*m,q**4*m,q**5*m)
    assert all(1<=x[i]<=3*p[i]//10 for i in range(6))
    assert all(x[i-1]+x[i]<=p[i]+1 for i in range(1,6))
    base=[edge(p,x,i,i+1,i+2) for i in range(6)]
    z=loads(p,x); rho=max(a for a,_,_ in z); tau=max(b for _,b,_ in z); n=sum(p)
    assert rho<=R<F(3,7) and tau<=T<F(1,6) and n>=100*q**5>=77_760_000_000
    assert SH+F(2,6*n)*CH<1
    for _,_,terms in z:
        for i,e,ee in terms:
            assert e<=base[i-1][0],(m,q,x,i,e,base[i-1][0])
            assert ee<=(F(1000,6647) if i==1 else F(6000,368449)/90)
    return rho,tau,SH+F(2,6*n)*CH

def main():
    cases=0; worst=F(0)
    for q in (60,61,75,100,200,500):
        for m in (100,101,137,250,1000):
            p=(m,m,q*m,q*q*m,q**3*m,q**4*m,q**5*m); v=[(1,3*p[i]//10) for i in range(6)]
            for mask in range(64):
                x=tuple(v[i][(mask>>i)&1] for i in range(6))
                _,_,b=verify(m,q,x); worst=max(worst,b); cases+=1
    rng=Random(9807)
    for _ in range(1500):
        q=rng.randint(60,3000); m=rng.randint(100,10000)
        p=(m,m,q*m,q*q*m,q**3*m,q**4*m,q**5*m)
        x=tuple(rng.randint(1,3*p[i]//10) for i in range(6))
        _,_,b=verify(m,q,x); worst=max(worst,b); cases+=1
    p=(100,100,6000,360000,21600000,1296000000,77760000000)
    x=tuple(3*p[i]//10 for i in range(6)); rho,tau,b=verify(100,60,x)
    print(f"PASS: {cases} exact rational seven-row cases; all 64 partitions per case")
    print(f"boundary rho={rho}, tau={tau}, analytic budget={b}; tested margin={1-worst}")

if __name__=="__main__": main()
