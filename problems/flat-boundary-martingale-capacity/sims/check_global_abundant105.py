#!/usr/bin/env python3
"""Exact rational diagnostics for the global equal-scarce share sector.

This is not an exhaustive real-cutoff proof. It checks the closed-form
labeled flow identities and endpoint constraints at rational samples;
the manuscript supplies the arbitrary-parameter argument.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache

@lru_cache(None)
def moment(m, n, k, i, t):
    # Integral of u^(m-1+i) u^k (1-u)^(n-k) on [t,1].
    return sum(((-1)**h*comb(n-k,h)* (1-t**(m+i+k+h))/F(m+i+k+h)
                for h in range(n-k+1)), F(0))


def params(m, n, t):
    M = lambda i: (1-t**(m+i))/F(m+i)
    det = M(0)*M(n+1)-M(1)*M(n)
    kappa = (M(n)*M(n+2)-M(n+1)**2)/det
    alpha = (1+kappa)/(n+1)
    gamma = alpha + (M(1)*M(n+1)-M(0)*M(n+2))/det/(n+1)
    assert alpha > F(1,n+1) and gamma > 0
    return alpha, gamma, kappa


def regression(m, n, k, t):
    B = [comb(n,k)*moment(m,n,k,i,t) for i in range(3)]
    E = [sum(comb(n,j)*moment(m,n,j,i,t) for j in range(k)) for i in range(2)]
    det = B[0]*B[2]-B[1]**2
    return (B[2]*E[0]-B[1]*E[1])/det, (B[0]*E[1]-B[1]*E[0])/det


def avg_excess(S, excess):
    return sum(excess[j] for j in S)/len(S) if S else F(0)


def check(m,n,t):
    a0=F(1,n+1)
    alpha,gamma,kappa=params(m,n,t)
    # By symmetry and affine dependence, one favored label checks all vertices.
    delta=[n*(alpha-a0)]+[F(0)]*(n-1)
    caps=[a0+d for d in delta]
    regs=[(F(0),F(0))]+[regression(m,n,k,t) for k in range(1,n)]
    sets=[tuple(j for j in range(n) if mask>>j&1) for mask in range(1<<n)]
    proper=sets[:-1]
    z={}
    for S in proper:
        a,b=regs[len(S)]
        ds=avg_excess(S,delta)
        z[S]=(a0-ds*a,-a0-ds*b)
        z0,z1=z[S]
        assert 0<=z0+z1<=z0<=a0
        for j in range(n):
            if j not in S: assert z0<=caps[j]
    for S in sets:
        k=len(S); l=n-k
        for i in (0,1):
            # All terms divided by common factor (D+1)m.
            if l:
                x,y=z[S]
                arr=x*moment(m,n,k,i,t)+y*moment(m,n,k,i+1,t)
            else:
                arr=gamma*moment(m,n,k,i,t)
            for j in S:
                T=tuple(h for h in S if h!=j)
                x,y=z[T]
                arr+=((caps[j]-x)*moment(m,n,k-1,i,t)-y*moment(m,n,k-1,i+1,t))/(l+1)
            src=(moment(m,n,k,i,t)-moment(m,n,k,i+1,t))/(l+1)
            assert arr==src,(m,n,t,S,i,arr,src)
    low_checks=0
    for a in range(1,11):
        u=t*a/10
        gamma0=a0*(1-u)
        du=u**n*max(F(0),gamma0-gamma)/(1-u**n)
        assert du<=alpha-a0
        d=[n*du]+[F(0)]*(n-1)
        ajs=[a0+x for x in d]
        gl=min(gamma,gamma0)
        w=lambda k:u**k*(1-u)**(n-k)
        Srat=[sum(comb(n,j)*w(j) for j in range(k))/(comb(n,k)*w(k)) for k in range(n)]
        zz={S:a0*(1-u)-avg_excess(S,d)*Srat[len(S)] for S in proper}
        for S in sets:
            k=len(S); l=n-k
            if l:
                assert 0<=zz[S]<=min(ajs[j] for j in range(n) if j not in S)
                arr=w(k)*zz[S]
            else:
                arr=gl*w(k)
            arr+=sum(w(k-1)*(ajs[j]-zz[tuple(h for h in S if h!=j)])/(l+1) for j in S)
            assert arr==w(k)*(1-u)/(l+1),(m,n,t,u,S,arr)
            low_checks+=1
    return 2*len(sets),low_checks


def main():
    cases=tail=low=0
    for m in range(1,7):
        for n in range(1,8):
            for t in (F(1,10),F(1,3),F(1,2),F(2,3),F(9,10)):
                x,y=check(m,n,t)
                cases+=1;tail+=x;low+=y
    print(f'PASS {cases} parameter cases, {tail} exact labeled tail moments, {low} exact labeled low balances')

if __name__=='__main__':main()
