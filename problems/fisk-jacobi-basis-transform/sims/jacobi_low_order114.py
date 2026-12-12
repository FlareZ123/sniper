"""Exact rational certificate for Jacobi kernel SSR/TN through order seven.

Python 3 + SymPy. No floating-point numbers, root sampling or tolerances.
The analytic mixed-Wronskian reduction and necessity of the positive branch
are in jacobi-low-order-agent114.md. All polynomial assertions below
are exact coefficient identities/inequalities.
"""
from collections import defaultdict
from itertools import product
from math import comb
from sympy.polys.domains import QQ
from sympy.polys.rings import ring

R, X, Y, a, b = ring('X,Y,a,b', QQ)
S, A = ring('A', QQ)
T, z = ring('z', QQ)


def E(f):
    return X*f.diff(X) + Y*f.diff(Y)


def L(f):
    return ((X**3-X)*f.diff(X)+(Y**3-Y)*f.diff(Y))/2


def shift4(poly, shifts):
    """Explicit binomial expansion: variable i -> offset_i + scale_i*var_i."""
    out = defaultdict(lambda: QQ.zero)
    caches = [{} for _ in shifts]
    for exps, coefficient in poly.items():
        factors = []
        for i, (k, (o, m)) in enumerate(zip(exps, shifts)):
            if k not in caches[i]:
                caches[i][k] = [(j, comb(k,j)*o**(k-j)*m**j)
                                for j in range(k+1)
                                if (o or j == k) and (m or j == 0)]
            factors.append(caches[i][k])
        for terms in product(*factors):
            c = coefficient
            for _, v in terms:
                c *= v
            out[tuple(j for j, _ in terms)] += c
    return {k:v for k,v in out.items() if v}


def one_variable_coeffs(poly):
    """Coefficients in X of Q(X,0,-A,0), independently of beta."""
    coeff = defaultdict(lambda: S.zero)
    for (i,j,k,l), c in poly.items():
        if j == 0:
            assert l == 0
            coeff[i] += c*(-A)**k
    return {i:p for i,p in coeff.items() if p}


def interval_certificate(p, lo, hi):
    """(1+z)^deg p * p((lo+hi*z)/(1+z)): exact positive coefficients."""
    d = p.degree()
    pp = sum((c*(lo+hi*z)**k*(1+z)**(d-k)
              for (k,),c in p.items()), T.zero)
    assert all(c >= 0 for c in pp.values())
    assert pp.get((0,),QQ.zero) > 0 and pp.get((d,),QQ.zero) > 0
    return len(pp)


def main():
    q = [R.one,R.one]
    for n in range(1,7):
        m = n+1
        Q = q[n]
        e = E(Q)
        rhs = Q**2*n*(2*n-1+(a*X+b*Y)/2)-Q*(e+L(e))+e*L(Q)
        new, rem = divmod(rhs,q[n-1])
        assert not rem and q[n-1]*new == rhs
        q.append(new)
        # Reflection symmetry, proved also by the recurrence.
        assert all(new.get((j,i,l,k),QQ.zero) == c
                   for (i,j,k,l),c in new.items())
        count = 0
        for AA, BB in product(range(m-1),repeat=2):
            # a,b independently in {0,...,m-3} or [m-2,infinity).
            c = shift4(new,[(0,1),(0,1),(AA,int(AA==m-2)),(BB,int(BB==m-2))])
            assert all(v>=0 for v in c.values()) and c.get((0,0,0,0),0)>0
            count += len(c)
        sig = (-1)**(m*(m-1)//2)
        hi = 2*(m-1)
        neg = shift4(new,[(1,1),(0,1),(-hi,-1),(-hi,-1)])
        # X>=1,Y>0, a,b<=-hi; Y's coefficient proves strictness.
        assert all(sig*v>=0 for v in neg.values())
        assert sig*neg.get((0,1,0,0),0)>0
        if m>=3:
            lo = hi-2
            coeff = one_variable_coeffs(new)
            d = max(coeff)
            # For A>=lo, highest X coefficient has the expected strict sign.
            lead = sum((sig*c*(lo+A)**k for (k,),c in coeff[d].items()),S.zero)
            assert all(c>=0 for c in lead.values()) and lead.get((0,),0)>0
            # Opposite strict sign at X=1+c*(hi-A)/(A-1), Y=0, lo<=A<hi.
            c = 1 if m<=6 else 2
            numerator = sum((p*(A-1+c*(hi-A))**i*(A-1)**(d-i)
                             for i,p in coeff.items()),S.zero)
            quotient, rem = divmod(-sig*numerator, hi-A)
            assert not rem and quotient*(hi-A)==-sig*numerator
            cert_terms = interval_certificate(quotient,lo,hi)
        else:
            cert_terms = 0
        print(f'order {m}: Q terms {len(new)}, positive cells {(m-1)**2}, '
              f'positive coefficients {count}, negative coefficients {len(neg)}, '
              f'negative necessity certificate coefficients {cert_terms}',flush=True)
    print('All exact assertions passed for orders 2 through 7.')


if __name__ == '__main__':
    main()
