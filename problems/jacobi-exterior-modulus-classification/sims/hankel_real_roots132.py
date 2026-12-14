#!/usr/bin/env python3
"""Exact rational Sturm diagnostics for the real-exterior classification.

This is not used as a proof of the unbounded theorem. t is the squared inverse
Joukowski parameter, so 0 < t < 1 is exactly z > 1.
Requires Python 3 and SymPy.
"""
from functools import lru_cache
from sympy import Matrix, Poly, Rational, symbols, QQ
from sympy.polys.matrices import DomainMatrix
from sympy.polys.rings import ring

t = symbols('t')
R, T = ring('t', QQ)

@lru_cache(None)
def moments(lam, N):
    g = [QQ.one]
    for k in range(1, N+1):
        g.append(g[-1]*QQ.convert(lam+k-1)/k)
    return tuple(sum((g[k-j]*g[j]*T**j for j in range(k+1)), R.zero)
                 for k in range(N+1))

def det(lam, m, n):
    a = moments(lam, n+2*m-2)
    # Fraction-free determinant over the rational polynomial ring.
    dm = DomainMatrix([[a[n+i+j] for j in range(m)] for i in range(m)],
                      (m,m), R.to_domain())
    return Poly(dm.det().as_expr(), t, domain=QQ)

def interval_multiplicities(p):
    """Strictly interior root counts, including multiplicity, by exact Sturm."""
    if p.is_zero:
        return None
    while p.degree()>0 and p.eval(0)==0:
        p = p.exquo(Poly(t,t))
    while p.degree()>0 and p.eval(1)==0:
        p = p.exquo(Poly(t-1,t))
    distinct = multi = 0
    maxmult = 0
    for f, exp in p.sqf_list()[1]:
        count = int(f.count_roots(0,1))
        distinct += count
        multi += exp*count
        if count:
            maxmult = max(maxmult,exp)
    return distinct,multi,maxmult

def opposite(L,M):
    return sum(k%2 != L%2 for k in range(M))

def lower(lam,m):
    L = int(lam)
    K = int(2*lam)
    if 2*lam == K:
        b = opposite(L,min(m,K))
    else:
        b = opposite(L,min(m,K+1))
        b += max(m-K-1,0)*(K%2!=L%2)
    return b-(L+1)//2

def main():
    cases = exact = zero = excluded = positive = 0
    lams = [Rational(x) for x in ('1/4','1/2','11/20','5/8','3/4','9/10',
             '99/100','1','5/4','3/2','7/4','2','9/4','5/2','11/4','3',
             '13/4','7/2','15/4','4','9/2','5')]
    for lam in lams:
        for m in range(2,7):
            for n in range(4):
                p = det(lam,m,n)
                r = interval_multiplicities(p)
                cases += 1
                if lam.q==1 and m>2*lam:
                    assert r is None,(lam,m,n,r)
                    zero += 1
                elif lam<=Rational(1,2) or lam.q==1 or lam>m-1:
                    assert r==(0,0,0),(lam,m,n,r)
                    excluded += 1
                else:
                    assert r is not None and r[1]>=lower(lam,m)>=1,(lam,m,n,r)
                    positive += 1
                    if lam<1:
                        assert r==(m-1,m-1,1),(lam,m,n,r)
                        exact += 1
    print(f'PASS {cases} exact rational cases; {exact} simple-exact low interval; '
          f'{positive} positive lower bounds; {excluded} zero-free; {zero} identically zero')
if __name__=='__main__':
    main()
