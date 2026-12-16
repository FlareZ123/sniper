"""Exact rational diagnostics for A126's weight-transfer and union theorems.
Not a substitute for the analytic proof, and no search for a counterexample
outside the stated theorem is inferred from these finite checks.
"""
from fractions import Fraction as F
from math import comb


def rising(a, k):
    p = F(1)
    for i in range(k):
        p *= a+i
    return p


def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return p


def derivative(p):
    return trim([i*p[i] for i in range(1, len(p))])


def evaluate(p, x):
    z = F(0)
    for c in reversed(p):
        z = z*x+c
    return z


def multiply(p, q):
    z = [F(0)]*(len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            z[i+j] += a*b
    return trim(z)


def divide(p, q):
    p = trim(p)
    out = [F(0)]*max(0, len(p)-len(q)+1)
    while p and len(p) >= len(q):
        k = len(p)-len(q)
        c = p[-1]/q[-1]
        out[k] = c
        for i, b in enumerate(q):
            p[i+k] -= c*b
        p = trim(p)
    return trim(out), p


def sturm(p):
    if len(p) <= 1:
        return [p]
    chain = [p, derivative(p)]
    while True:
        _, r = divide(chain[-2], chain[-1])
        if not r:
            return chain
        # Positive normalization reduces coefficient growth.
        chain.append([-c/abs(r[-1]) for c in r])


def variation(chain, x):
    values = [p[-1] if x is None else evaluate(p, x) for p in chain]
    signs = [v > 0 for v in values if v]
    return sum(a != b for a, b in zip(signs, signs[1:]))


def symbol(n, a, b):
    return [(-1)**k*comb(n, k)*rising(b,k)/rising(a,k) for k in range(n+1)]


def census(p):
    """For a polynomial with p(0) != 0, count distinct roots in (0,1),
    multiplicity at 1, distinct roots in (1,infinity); assert all other
    roots simple (the degree accounts for any nonreal conjugate pairs)."""
    assert p[0]
    m = 0
    while evaluate(p, F(1)) == 0:
        p, r = divide(p, [F(-1), F(1)])
        assert not r
        m += 1
    chain = sturm(p)
    assert len(chain[-1]) == 1, ('unexpected multiple root', p)
    v0, v1, vi = (variation(chain, x) for x in (F(0), F(1), None))
    return v0-v1, m, v1-vi


def weighted(p, a, b):
    return [c*rising(b,k)/rising(a,k) for k,c in enumerate(p)]


def product_parameters(rs):
    q = [F(1)]
    for r in rs:
        q = multiply(q, [r, F(1)])
    return q


def is_admissible_simple(q):
    # Used only with no zero or repeated root, apart from possible root 1.
    p = [(-1)**k*c for k,c in enumerate(q)]
    i, j, o = census(p)
    return i+j == len(q)-1 and o == 0


def main():
    checks = 0
    for a in map(F, ('1/5','1','7/3','5')):
        for d in map(F, ('-1/10','0','1/4','1','3/2','2','7/3','3','9/2','6','11')):
            b = a+d
            for n in range(1,11):
                p = symbol(n,a,b)
                for k in range(n):
                    assert (k+1)*(a+k)*p[k+1]+(n-k)*(b+k)*p[k] == 0
                q = p
                for k in range(n+1):
                    fall = F(1)
                    for j in range(k):
                        fall *= n-j
                    assert evaluate(q,F(1)) == (-1)**k*fall*rising(b,k)*rising(-d,n-k)/rising(a,n)
                    q = derivative(q)
                if d.denominator == 1 and d >= 0:
                    r = min(n,int(d)); expected = (r,n-r,0)
                else:
                    r = min(n, max(0,d.numerator//d.denominator+1))
                    expected = (r,0,(n-r)%2)
                assert census(p) == expected, (a,b,n,census(p),expected)
                checks += 1
    print('Exact symbol/ODE/endpoint/Sturm cases:', checks)
    strict = 0
    for a in map(F, ('1/5','1','7/3','5')):
        for n in range(1,11):
            for rs in ([F(1)]*n, [F(0)]*(n//2)+[F(1,3)]*(n-n//2), [F(i+1,n+1) for i in range(n)]):
                q = product_parameters(rs)
                ordinary = [c/rising(a,k) for k,c in enumerate(q)]
                l = next(k for k,c in enumerate(ordinary) if c)
                p = [(-1)**k*c for k,c in enumerate(ordinary[l:])]
                chain = sturm(p)
                assert len(chain[-1]) == 1
                assert variation(chain,F(0))-variation(chain,None) == len(p)-1
                strict += 1
    print('Strict inverse-transform cases:', strict)
    for n in range(2,8):
        # Distinct r_i just below one: each integer weight is in the
        # interior of an admissible component, separated by nonadmissible
        # half-integer weights. Exact rational checks, not float roots.
        delta = F(1,10**(n+1))
        q = product_parameters([1-(i+1)*delta for i in range(n)])
        good = [is_admissible_simple(weighted(q,F(1),F(1+k))) for k in range(n)]
        bad = [not is_admissible_simple(weighted(q,F(1),F(3,2)+k)) for k in range(n-1)]
        assert all(good) and all(bad), (n,good,bad)
        print('Separated open weight components >=', n, 'at delta', delta)


if __name__ == '__main__':
    main()
