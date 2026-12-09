#!/usr/bin/env python3
"""Exact rational diagnostics for rank-two shifted-Bernoulli Jack detection.

No numerical square roots, logarithms, or external dependencies.  The direct
Gegenbauer triangular expansion is independent of the connection/monotonicity
proof.  The tested variable is u=sinh(beta)^2=1/(4*c*(c+1))>0.
"""
from fractions import Fraction as F
from math import comb, factorial, prod


def gegenbauer(N, theta):
    out = [[F(1)]]
    if N == 0:
        return out
    out.append([F(0), 2 * theta])
    for m in range(2, N + 1):
        p = [F(0)] + [2 * (m + theta - 1) * a / m for a in out[-1]]
        for i, a in enumerate(out[-2]):
            p[i] -= (m + 2 * theta - 2) * a / m
        out.append(p)
    return out


def coefficients(poly, basis):
    a = list(poly)
    out = {}
    for m in range(len(a) - 1, -1, -2):
        q = a[m] / basis[m][m]
        out[m] = q
        for i, x in enumerate(basis[m]):
            a[i] -= q * x
    assert not any(a)
    return out


def direct_ratios(N, u, basis):
    k = N // 2
    base = [F(0)] * N + [F(1)]
    cross = [F(0)] * (N + 1)
    # The actual cross term is C**(N%2) times this polynomial.
    for j in range(k + 1):
        a = (-1)**j * comb(N, 2*j) * (1+u)**(k-j) * u**j
        for i in range(j+1):
            cross[N-2*j+2*i] += a * (-1)**i * comb(j, i)
    b = coefficients(base, basis)
    r = coefficients(cross, basis)
    assert all(x > 0 for x in b.values())
    return {m:r[m]/b[m] for m in b}


def complex_ratio(N, m, u):
    h = m+1
    if N % 2 == 0:
        return sum(F(prod(h*h-(2*i-1)**2 for i in range(1,j+1)), factorial(2*j))
                   * u**j * (1+F(2*j-N,2*j+1)*u)
                   for j in range((h-1)//2+1))
    return sum(F(prod(h*h-4*i*i for i in range(1,j+1)), factorial(2*j))
               * u**j * (1+F(2*j+1-N,2*j+1)*u)
               for j in range(h//2))


def quaternion_ratio(N, m, u):
    h = m+2
    e = N % 2
    return sum(F(prod(h*h-(2*i+e)**2 for i in range(1,j+1)), factorial(2*j))
               * u**j * (1+F(2*(2*j+e-N),2*j+1)*u
                         +F((N-2*j-e)*(N-2*j-e-2),(2*j+1)*(2*j+3))*u*u)
               for j in range(m//2+1))


def S(k,u):
    return sum((F(comb(k,j),2*j-1)*u**j for j in range(1,k+1)),F(0))


def balanced_ratio(N,u,theta):
    k=N//2
    if theta == F(1,2):
        return 1-S(k,u)
    if theta == 1:
        return 1-2*k*u
    return 1-4*k*u+F(4*k*(k-1),3)*u*u


def negative(r,N,u):
    # Test 1+C**(N%2)*r < 0 exactly; C=sqrt(1+u).
    return r < 0 and r*r*(1+u if N%2 else 1)>1


def poch(a,n):
    return prod((a+i for i in range(n)),start=F(1))


def connection(l,m):
    if l<m:
        return F(0)
    j=(l-m)//2
    return (2*m+1)*F(factorial(m+j),factorial(j))*poch(F(1,2),j)/poch(F(3,2),m+j)


def check_connection(N,bR,bC):
    bs=coefficients([F(0)]*N+[F(1)],bC)
    br=coefficients([F(0)]*N+[F(1)],bR)
    ls=list(range(N%2,N+1,2))
    weights={m:{l:bs[l]*connection(l,m)/br[m] for l in ls} for m in ls}
    for m in ls:
        assert sum(weights[m].values())==1
        if m+2<=N:
            assert all(weights[m+2][l]>=weights[m][l] for l in ls if l>=m+2)
    for l in ls:
        d=coefficients(bC[l],bR)
        assert all(d[m]==connection(l,m) for m in d)


def main():
    thetas=(F(1,2),F(1),F(2))
    us=(F(1,16),F(1,12),F(1,8),F(1,5),F(1,3),F(1,2),F(2,3),F(1),F(3,2),F(2),F(3),F(7))
    maxN=64
    bases={th:gegenbauer(maxN,th) for th in thetas}
    direct=0; dominance=0; cases=[]
    for N in range(maxN+1):
        check_connection(N,bases[F(1,2)],bases[F(1)])
    for u in us:
        first={th:None for th in thetas}
        predicted={th:None for th in thetas}
        for N in range(maxN+1):
            for th in thetas:
                # Beyond the first failure, check formula/monotonicity only up to N=25.
                if first[th] is not None and N>25:
                    continue
                ratios=direct_ratios(N,u,bases[th]); direct+=len(ratios)
                r0=balanced_ratio(N,u,th)
                assert ratios[N%2]==r0,(N,u,th,ratios[N%2],r0)
                if th==1 or th==2:
                    fn=complex_ratio if th==1 else quaternion_ratio
                    for m,r in ratios.items():
                        assert r==fn(N,m,u),(N,m,u,th,r,fn(N,m,u))
                lim=F(3,2) if th==2 else F(3)
                if (N-2-N%2)*u<=lim:
                    assert all(ratios[m]>=r0 for m in ratios),(N,u,th,ratios)
                    dominance+=len(ratios)
                if first[th] is None and any(negative(r,N,u) for r in ratios.values()):
                    first[th]=N
                if predicted[th] is None and negative(r0,N,u):
                    predicted[th]=N
        assert first==predicted,(u,first,predicted)
        assert all(v is not None for v in first.values())
        cases.append((str(u),*(first[th] for th in thetas)))
    for k in range(1,101):
        u=F(3,2*k-1)
        lower=sum((F(comb(k,j),2*j-1)*u**j for j in range(1,min(4,k)+1)),F(0))
        poly=F(79*k**4+1906*k**3-3051*k*k+1906*k-560,280*(2*k-1)**4)
        assert lower-2==poly>0
    print('PASS: direct Gegenbauer ratios',direct,'dominance comparisons',dominance,
          'connection degrees',maxN+1,'first-degree cases',len(cases)*3)
    print('u, first R/C/H degrees:',cases)


if __name__=='__main__':
    main()
