#!/usr/bin/env python3
"""Exact rational load test for two dense boundaries in five rows."""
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

RHO_BOUND=F(100,289)+F(3000,94249)+2*F(30,961)*F(3100,3099)
TAU_BOUND=F(1000,6647)+F(3000,94249)/90

def verify(m,q,u,v):
    p=(m,m,q*m,q*q*m,q*q*q*m);x=(u,v,1,1)
    assert 1<=u<=3*m//10 and 1<=v<=3*m//10
    assert u+v<=m+1
    assert all(x[i]<=min(p[i],p[i+1]) for i in range(4))
    singleton=[edge(p,x,i,i+1,i+2) for i in range(4)]
    loads=all_partition_loads(p,x)
    rho=max(a for a,_,_,_ in loads);tau=max(b for _,b,_,_ in loads)
    n=sum(p)
    budget=2*(rho+tau/n)+F(4,3)*(rho**3+3*tau*rho**2/n)
    assert rho<=RHO_BOUND<F(441,1000)
    assert tau<=TAU_BOUND<F(1,6)
    assert n>=100*q**3>=2_700_000
    assert budget<1
    for _,_,_,terms in loads:
        for boundary,e,ee in terms:
            base_e,_=singleton[boundary-1]
            assert e<=base_e
            if boundary==1:
                assert e<=F(100,289) and ee<=F(1000,6647)
            elif boundary==2:
                assert e<=F(3000,94249)
                assert ee<=F(3000,94249)/90
            else:
                assert ee==0
    return rho,tau,budget

def main():
    cases=0;worst=F(0)
    for q in (30,31,40,50,100,200):
        for m in (100,101,137,250,1000):
            vals=sorted({1,m//10,m//5,3*m//10})
            for u in vals:
                for v in vals:
                    rho,tau,budget=verify(m,q,u,v)
                    worst=max(worst,budget);cases+=1
    rng=Random(98)
    for _ in range(1000):
        q=rng.randint(30,2000);m=rng.randint(100,10000)
        u=rng.randint(1,3*m//10);v=rng.randint(1,3*m//10)
        rho,tau,budget=verify(m,q,u,v)
        worst=max(worst,budget);cases+=1
    rho,tau,budget=verify(100,30,30,30)
    print(f"PASS: {cases} exact rational two-dense-boundary cases")
    print(f"boundary witness m=100 q=30 u=v=30: rho={rho}, tau={tau}, L={budget}")
    print(f"worst tested L={worst}; strict margin={1-worst}")

if __name__=="__main__": main()
