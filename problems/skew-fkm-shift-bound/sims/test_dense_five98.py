#!/usr/bin/env python3
"""Exact rational load test for four dense boundaries in five rows."""
from fractions import Fraction as F
from math import factorial
from random import Random

def rising(a,k):
    z=1
    for i in range(k): z*=a+i
    return z

def edge(p,x,i,j,k):
    a=sum(p[i:j])-sum(x[i:j-1])
    b=sum(p[j:k])-sum(x[j:k-1])
    s,t,overlap=j-i,k-j,x[j-1]
    c=a+b-overlap
    e=F(factorial(s+t-1),factorial(s-1)*factorial(t-1))
    e*=F(rising(a,s)*rising(b,t),rising(c,s+t))
    small,large=min(a,b),max(a,b)
    m=small-overlap
    rounding=F(0) if overlap==1 else min(F(m),F(overlap,large-overlap-1))
    return e,e*rounding

def all_partition_loads(p,x):
    loads=[]
    for mask in range(1<<4):
        cuts=[0]+[j for j in range(1,5) if mask&(1<<(j-1))]+[5]
        rho=tau=F(0);terms=[]
        for i,j,k in zip(cuts,cuts[1:],cuts[2:]):
            e,ee=edge(p,x,i,j,k);rho+=e;tau+=ee
            terms.append((j,e,ee))
        loads.append((rho,tau,cuts,terms))
    return loads

RHO_BOUND=F(100,289)+3*F(3000,94249)
TAU_BOUND=F(1000,6647)+3*F(3000,94249)/90

def verify(m,q,x):
    p=(m,m,q*m,q*q*m,q*q*q*m)
    assert all(1<=x[i]<=3*p[i]//10 for i in range(4))
    assert all(x[i-1]+x[i]<=p[i]+1 for i in range(1,4))
    singleton=[edge(p,x,i,i+1,i+2) for i in range(4)]
    loads=all_partition_loads(p,x)
    rho=max(a for a,_,_,_ in loads);tau=max(b for _,b,_,_ in loads)
    n=sum(p)
    budget=2*(rho+tau/n)+F(4,3)*(rho**3+3*tau*rho**2/n)
    assert rho<=RHO_BOUND<F(442,1000)
    assert tau<=TAU_BOUND<F(1,6)
    assert n>=100*q**3>=2_700_000
    assert budget<1
    for _,_,_,terms in loads:
        for boundary,e,ee in terms:
            base_e,_=singleton[boundary-1]
            assert e<=base_e
            if boundary==1:
                assert ee<=F(1000,6647)
            else:
                assert ee<=F(3000,94249)/90
    return rho,tau,budget

def main():
    cases=0;worst=F(0)
    for q in (30,31,40,50,100,200):
        for m in (100,101,137,250,1000):
            p=(m,m,q*m,q*q*m,q*q*q*m)
            vals=[(1,3*p[i]//10) for i in range(4)]
            for mask in range(1<<4):
                x=tuple(vals[i][(mask>>i)&1] for i in range(4))
                rho,tau,budget=verify(m,q,x)
                worst=max(worst,budget);cases+=1
    rng=Random(98)
    for _ in range(1000):
        q=rng.randint(30,2000);m=rng.randint(100,10000)
        p=(m,m,q*m,q*q*m,q*q*q*m)
        x=tuple(rng.randint(1,3*p[i]//10) for i in range(4))
        rho,tau,budget=verify(m,q,x)
        worst=max(worst,budget);cases+=1
    x=(30,30,900,27000)
    rho,tau,budget=verify(100,30,x)
    print(f"PASS: {cases} exact rational four-dense-boundary cases")
    print(f"boundary witness m=100 q=30 x={x}: rho={rho}, tau={tau}, L={budget}")
    print(f"worst tested L={worst}; strict margin={1-worst}")

if __name__=="__main__": main()
