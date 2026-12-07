#!/usr/bin/env python3
"""Exact weighted denominator degrees and uniform lattice constants."""
from fractions import Fraction as Q
from math import lcm, factorial, prod
from itertools import combinations_with_replacement
import random
import check_fixed_support_exponential_agent71 as core

def weight(t):
    return sum((i-1)*v for i,v in enumerate(t) if i>=2)

def evalpoly(p,vals):
    return sum(v*prod(z**m for z,m in zip(vals,t) if m) for t,v in p.t.items())

def log_series(p):
    out=[Q(0)]
    for k in range(1,len(p)):
        out.append(p[k]-sum((i*out[i]*p[k-i] for i in range(1,k)),Q(0))/k)
    return out

def logderivatives(rho,n=10):
    ell=[(-1)**(i-1)*factorial(i-1)*3**i for i in range(1,n+1)]
    for l in rho:
        sig=(-1)**(l+1)
        p=[Q(1)]
        for i in range(1,n+1):
            v=Q(3,2)**i*Q(2**(l-i)+sig*(-1)**i,2**l+sig)*Q(factorial(l),factorial(l-i)*factorial(i)) if i<=l else Q(0)
            p.append(v)
        z=log_series(p)
        ell=[v+factorial(i)*z[i] for i,v in enumerate(ell,1)]
    return ell

def main():
    z=core.logs(core.P(0)); v=core.logs(core.j)
    R=[p-q for p,q in zip(v,z)]
    U=[1]
    for k in range(1,6):
        assert max(map(weight,R[k].t))==2*k-1
        u=lcm(k*2**k,*(p.denominator*2**weight(t) for t,p in R[k].t.items()))
        U.append(u)
    V2=lcm(U[2],2*U[1]**2)
    V3=lcm(U[3],U[1]*U[2],6*U[1]**3)
    D1=lcm(3,3*V2,9*U[1])
    D2=lcm(3*V3,27*V2*U[1],9*V2**2,9*V2)
    print('weighted log degrees 1,3,5,7,9; U:',U,'V2,V3:',V2,V3,'D1,D2:',D1,D2)
    def coeff(e,j,ell):
        a=e+4; vals=[a,j]+ell
        lam=[Q(0)]
        for k in range(1,4):
            b=sum(Q((-1)**(k+1),k)*(i**k-Q(a-i+1,2)**k) for i in range(1,j+1))
            lam.append(evalpoly(R[k],vals)+b)
        q,r,s=lam[1:]
        return q,r+q*q/2,s+q*r+q**3/6
    rng=random.Random(710015)
    tests=[()] + [r for n in range(1,5) for r in combinations_with_replacement(range(2,10),n)]
    tests += [tuple(rng.randrange(2,31) for _ in range(rng.randrange(1,25))) for _ in range(200)]
    for t,rho in enumerate(tests):
        ell=logderivatives(rho); support=set(rho); B=sum(support); C=sum(rho)
        A=lcm(*(2**l+(-1)**(l+1) for l in support))
        assert A<2**(B+1)
        assert all((v*(2*A)**i).denominator==1 for i,v in enumerate(ell,1))
        K=Q(2,3)*ell[0]; assert (A*K).denominator==1
        assert 2+Q(C,3)<=K<=C-Q(B,2)+5
        e=2+2*(t%15); H=e+1+2*K; hp=A*H; assert hp.denominator==1
        q1,s1,t1=coeff(e,1,ell); q2,s2,t2=coeff(e,2,ell)
        qe,se,te=coeff(e,e,ell); q3,s3,t3=coeff(e,e+3,ell)
        g1=-Q(2,3)*(s1+s2)/H; g2=-Q(2,3)*(t1+t2)/H
        f1=(8*qe+q3)/9; f2=(8*se+s3)/9
        c=g1-f1; Z=Q(2**(e+1),3)*H+c
        delta=g2+g1*f1-g1*g1-f2
        assert (D1*A*A*hp*Z).denominator==1
        assert (D2*A**4*hp**2*delta).denominator==1
    print('PASS:',len(tests),'exact common tails, denominator grids and support bound')
if __name__=='__main__':main()
