#!/usr/bin/env python3
"""Integer cluster recurrence and gamma-prefactor diagnostics.

The coefficient recurrence is exact, with factorial-scaled monomials.
The prefactor ratios are high-precision diagnostics, not proof premises.
"""
from collections import defaultdict
from math import comb, factorial, prod


def cluster_counts(p, q, ell, K):
    s = p+q+ell
    fact = [1]
    for i in range(1,s*K+2):
        fact.append(fact[-1]*i)
    f = {0: 1}
    qpower = 1
    yield 1
    for k in range(1,K+1):
        g = defaultdict(int)
        for i,a in f.items():
            c = a*comb(i+p,p)
            b = i+p+ell
            for j in range(q+1):
                g[b+j] += c*(-1)**j*comb(q,j)*prod(range(b+1,b+j+1))
        f = {i:a for i,a in g.items() if a}
        qpower *= fact[q]
        L = s*k+1
        count, rem = divmod(sum(a*(fact[L]//fact[i+1]) for i,a in f.items()),qpower)
        assert rem == 0 and count > 0
        yield count


def exact_one_side(p, ell, K):
    """Independent product for q=0 (no upper side leaves)."""
    from fractions import Fraction as Q
    s = p+ell
    a = Q(1)
    yield 1
    for k in range(1,K+1):
        a /= factorial(p)*prod(k*s-h for h in range(ell))
        c = a*factorial(s*k+1)/(s*k+1)
        assert c.denominator == 1
        yield c.numerator


def constants(p,q,ell):
    import mpmath as mp
    a,b = mp.mpf(p)/(p+ell),mp.mpf(q)/(q+ell)
    J = mp.beta(1+mp.mpf(p)/ell,1+mp.mpf(q)/ell)
    ap,aq = 1+(ell-1)*a/2,1+(ell-1)*b/2
    jp,jq = mp.mpf(ell)/(p+ell),mp.mpf(ell)/(q+ell)
    C = J**ell/(factorial(p)*factorial(q))
    D = ((2*mp.pi)**(1-ell)*(J*ell)**(ap+aq-1)*jp**(1-ap)*jq**(1-aq)
         *mp.fprod(mp.gamma(1-mp.mpf(h)/(p+ell))*mp.gamma(1-mp.mpf(h)/(q+ell)) for h in range(ell)))
    return C,D,ap+aq


def main():
    import mpmath as mp
    mp.mp.dps = 60
    exact = 0
    for p in range(5):
        for ell in range(1,6):
            K = 16
            left = list(cluster_counts(p,0,ell,K))
            assert left == list(exact_one_side(p,ell,K))
            assert left == list(cluster_counts(0,p,ell,K))
            exact += 2*(K+1)
    K = 8
    for p in range(4):
        for q in range(4):
            for ell in range(1,4):
                a = list(cluster_counts(p,q,ell,K))
                assert a == list(cluster_counts(q,p,ell,K))
                exact += K+1
    print('PASS:',exact,'exact one-sided product and endpoint-reversal checks')
    cases = [(0,0,3),(0,1,1),(1,1,1),(1,1,2),(2,1,3),(2,2,2),(1,3,4),(0,2,3)]
    for p,q,ell in cases:
        C,D,beta = constants(p,q,ell)
        s = p+q+ell
        out = []
        for k,N in enumerate(cluster_counts(p,q,ell,256)):
            if k in (16,64,256):
                logratio = mp.log(N)-mp.loggamma(s*k+2)+mp.loggamma(ell*k+beta)-k*mp.log(C)-mp.log(D)
                out.append(mp.nstr(mp.exp(logratio),12))
        print((p,q,ell), 'ratios at k=16,64,256:',*out)


if __name__ == '__main__':
    main()
