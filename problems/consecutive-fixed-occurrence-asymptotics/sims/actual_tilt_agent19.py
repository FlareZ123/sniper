#!/usr/bin/env python3
"""Exact marked-block/binomial inversion and actual-tilt saddle diagnostics.
No external data. Integer counts are exact; mpmath only for saddle evaluation.
Run from the same directory as cluster_prefactor_agent19.py.
"""
from math import comb, factorial
from cluster_prefactor_agent19 import cluster_counts
import mpmath as mp


def exact_counts(p, q, ell, targets):
    s = p+q+ell
    N = max(n for n, r in targets)
    R = (N-1)//s
    M = max(n-s*r for n,r in targets)
    counts = list(cluster_counts(p,q,ell,R))
    binom = [[comb(n,s*k+1)*counts[k] for k in range((n-1)//s+1)]
             for n in range(1,N+1)]
    # D[m][j] = (sj+m)! [t^j] H(t)^m.
    D = [[1]+[0]*R]
    for m in range(1,M+1):
        prev = D[-1]
        row=[]
        for j in range((N-m)//s+1):
            n=s*j+m
            row.append(sum(binom[n-1][k]*prev[j-k] for k in range(j+1)))
        D.append(row)
    result=[]
    for n,r in targets:
        m=n-s*r
        marked=D[m][r]
        actual=sum((-1)**h*comb(r+h,h)*D[m-s*h][r+h]
                   for h in range((m-1)//s+1))
        assert 0<actual<=marked
        result.append((actual,marked))
    return result


def h_coefficients(p,q,ell,K=200):
    s=p+q+ell
    return [mp.mpf(c)/factorial(s*k+1)
            for k,c in enumerate(cluster_counts(p,q,ell,K))]


def moments(h,t):
    a=[c*t**k for k,c in enumerate(h)]
    H=mp.fsum(a)
    mu=mp.fsum(k*v for k,v in enumerate(a))/H
    var=mp.fsum((k-mu)**2*v for k,v in enumerate(a))/H
    assert a[-1]/H < mp.mpf('1e-55'), 'need more terms'
    return H,mu,var


def bisect(fun):
    lo=mp.mpf('0.01'); hi=mp.mpf(1)
    assert fun(lo)<0
    while fun(hi)<0:
        hi *= 2
    for _ in range(100):
        mid=(lo+hi)/2
        if fun(mid)<0: lo=mid
        else: hi=mid
    return (lo+hi)/2


def saddle(p,q,ell,n,r,h):
    s=p+q+ell; m=n-s*r
    def density(t):
        H,mu,var=moments(h,t); w=t*H**s
        return (1+1/w)*mu/(1+s*mu)
    t=bisect(lambda t:density(t)-mp.mpf(r)/n)
    H,mu,var=moments(h,t); w=t*H**s; Q=1+1/w
    V=Q**2*var/(1+s*mu)**3-Q*mu/(w*(1+s*mu))
    assert V>0
    actual=H**m*t**(-r)*(1+1/w)**(-r)/((1+s*mu)*mp.sqrt(2*mp.pi*n*V))
    t0=bisect(lambda t:moments(h,t)[1]-mp.mpf(r)/m)
    H0,mu0,var0=moments(h,t0); kap=r/(t0*H0**s)
    marked=H0**m*t0**(-r)/mp.sqrt(2*mp.pi*m*var0)
    return actual,marked,kap


def main():
    mp.mp.dps=75
    cases=[(0,1,1,[(80,30),(160,60),(320,120),(640,240),(640,280),(640,300)]),
           (0,1,2,[(90,25),(180,50),(360,100),(540,150),(540,165)])]
    print('p,q,ell n r m kappa exact/actual-saddle marked/marked-saddle exact/Poisson-corrected-marked-saddle')
    for p,q,ell,targets in cases:
        h=h_coefficients(p,q,ell)
        for (n,r),(G,B) in zip(targets,exact_counts(p,q,ell,targets)):
            act,mark,kap=saddle(p,q,ell,n,r,h)
            fact=factorial(n)
            vals=[kap,mp.mpf(G)/fact/act,mp.mpf(B)/fact/mark,mp.mpf(G)/fact/(mark*mp.exp(-kap))]
            print((p,q,ell),n,r,n-(p+q+ell)*r,*[mp.nstr(v,10) for v in vals],flush=True)


if __name__=='__main__':
    main()
