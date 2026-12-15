#!/usr/bin/env python3
"""Exact rational diagnostics for six geometrically separated dense rows."""
from fractions import Fraction as F
from math import factorial
from random import Random

def rising(a,k):
    z=1
    for i in range(k): z*=a+i
    return z

def edge(p,x,i,j,k):
    a=sum(p[i:j])-sum(x[i:j-1]); b=sum(p[j:k])-sum(x[j:k-1])
    s,t,overlap=j-i,k-j,x[j-1]; c=a+b-overlap
    e=F(factorial(s+t-1),factorial(s-1)*factorial(t-1))*F(rising(a,s)*rising(b,t),rising(c,s+t))
    small,large=min(a,b),max(a,b); m=small-overlap
    if overlap==1: rounding=F(0)
    elif large>overlap+1: rounding=min(F(m),F(overlap,large-overlap-1))
    else: rounding=F(m)
    return e,e*rounding

def all_partition_loads(p,x):
    r=len(p); loads=[]
    for mask in range(1<<(r-1)):
        cuts=[0]+[j for j in range(1,r) if mask&(1<<(j-1))]+[r]
        rho=tau=F(0); terms=[]
        for i,j,k in zip(cuts,cuts[1:],cuts[2:]):
            e,ee=edge(p,x,i,j,k); rho+=e; tau+=ee; terms.append((j,e,ee))
        loads.append((rho,tau,cuts,terms))
    return loads

RHO_BOUND=F(100,289)+4*F(6000,368449)
TAU_BOUND=F(1000,6647)+4*F(6000,368449)/90
SINH_UPPER=F(5,6)+F(5,6)**3/(6*(1-F(5,6)**2/20))
COSH_UPPER=1+F(5,6)**2/(2*(1-F(5,6)**2/12))

def verify(m,q,x):
    p=(m,m,q*m,q*q*m,q*q*q*m,q*q*q*q*m)
    assert all(1<=x[i]<=3*p[i]//10 for i in range(5))
    assert all(x[i-1]+x[i]<=p[i]+1 for i in range(1,5))
    singleton=[edge(p,x,i,i+1,i+2) for i in range(5)]
    loads=all_partition_loads(p,x)
    rho=max(a for a,_,_,_ in loads); tau=max(b for _,b,_,_ in loads); n=sum(p)
    assert rho<=RHO_BOUND<F(5,12)
    assert tau<=TAU_BOUND<F(1,6)
    assert n>=100*q**4>=1_296_000_000
    assert SINH_UPPER+F(2,6*n)*COSH_UPPER<1
    for _,_,_,terms in loads:
        for boundary,e,ee in terms:
            assert e<=singleton[boundary-1][0],(m,q,x,boundary,e,singleton[boundary-1][0])
            if boundary==1: assert ee<=F(1000,6647)
            else: assert ee<=F(6000,368449)/90
    return rho,tau,SINH_UPPER+F(2,6*n)*COSH_UPPER

def main():
    cases=0; worst=F(0)
    for q in (60,61,75,100,200,500):
        for m in (100,101,137,250,1000):
            p=(m,m,q*m,q*q*m,q**3*m,q**4*m)
            vals=[(1,3*p[i]//10) for i in range(5)]
            for mask in range(1<<5):
                x=tuple(vals[i][(mask>>i)&1] for i in range(5))
                _,_,budget=verify(m,q,x); worst=max(worst,budget); cases+=1
    rng=Random(9806)
    for _ in range(1500):
        q=rng.randint(60,3000); m=rng.randint(100,10000)
        p=(m,m,q*m,q*q*m,q**3*m,q**4*m)
        x=tuple(rng.randint(1,3*p[i]//10) for i in range(5))
        _,_,budget=verify(m,q,x); worst=max(worst,budget); cases+=1
    p=(100,100,6000,360000,21600000,1296000000)
    x=tuple(3*p[i]//10 for i in range(5))
    rho,tau,budget=verify(100,60,x)
    print(f"PASS: {cases} exact rational six-row cases; all 32 partitions per case")
    print(f"boundary witness x={x}: rho={rho}, tau={tau}, analytic budget={budget}")
    print(f"worst tested analytic budget={worst}; strict margin={1-worst}")

if __name__=='__main__': main()
