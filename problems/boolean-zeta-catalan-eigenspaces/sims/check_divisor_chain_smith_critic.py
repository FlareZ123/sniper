#!/usr/bin/env python3
"""Exact divisor-lattice Smith formula and independent small-matrix replay."""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import gcd, lcm, prod


def prime_factors(n):
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def split(n, p):
    a = 0
    while n % p == 0:
        a += 1
        n //= p
    return a, n


def character_count(orders, target):
    # target 1 or -1; every selected character must be nonidentity.
    ans = 0
    for mask in range(1 << len(orders)):
        selected = [b for i, b in enumerate(orders) if mask >> i & 1]
        ell = lcm(*selected)
        if target == 1 or ell % 2 == 0:
            ans += (-1)**(len(orders)-len(selected))*prod(selected)//ell
    return ans


def local_block(p, factors):
    # (a, reduced): regular C_(p**a) or augmentation ideal.
    # Return (rank, invariant rank, H^0 exponents, H^-1 exponents)
    # H^0 and H^-1 lists contain positive exponents only.
    @lru_cache(None)
    def rec(a, fs):
        if any(b == 0 and reduced for b, reduced in fs):
            return 0, 0, (), ()
        fs = tuple((b, reduced) for b, reduced in fs if b)
        n = prod(p**b - int(reduced) for b, reduced in fs)
        b = max((b for b, _ in fs), default=0)
        if a == 0:
            return n, n, (), ()
        if b < a:
            _, f, plus, minus = rec(b, fs)
            plus = tuple(e+a-b for e in plus) + (a-b,)*(f-len(plus))
            return n, f, plus, minus
        if (a, False) in fs:
            assert n % p**a == 0
            return n, n//p**a, (), ()
        rest = list(fs)
        rest.remove((a, True))
        n0, f0, plus0, minus0 = rec(a, tuple(rest))
        return n, n0-f0, minus0, plus0
    return rec(max((a for a, _ in factors), default=0), tuple(sorted(factors)))


def predict(ms):
    """Return free rank and prime-power elementary-divisor multiplicities."""
    t = (-1)**(len(ms)+1)
    f = character_count(ms, t)
    powers = Counter()
    for p in prime_factors(2*lcm(*ms)):
        parts = [split(m,p) for m in ms]
        local_f = 0
        for mask in range(1 << len(ms)):
            # bit 1 means nontrivial prime-to-p character, regular factor
            ways = character_count([b for i,(_,b) in enumerate(parts) if mask>>i&1], t if p != 2 else 1)
            if not ways:
                continue
            fs = [(a, not bool(mask>>i&1)) for i,(a,_) in enumerate(parts)]
            if p == 2 and t == -1:
                fs.append((1,True))
            _, free, _, minus = local_block(p, fs)
            local_f += ways*free
            for e in minus:
                powers[p**e] += ways
        assert local_f == f, (ms,p,local_f,f)
    return f, powers


def cyclotomic_count(orders, d):
    ans = 0
    for mask in range(1 << len(orders)):
        sel = [m for i,m in enumerate(orders) if mask>>i&1]
        ell = lcm(*sel)
        if ell % d == 0:
            ans += (-1)**(len(orders)-len(sel))*prod(sel)//ell
    return ans


def orlik(ms):
    # Closed cyclotomic formula from the standard Orlik decomposition.
    orders = ms + ((2,) if len(ms)%2 == 0 else ())
    L = lcm(*orders)
    f = cyclotomic_count(orders, 1)
    powers = Counter()
    for p in prime_factors(L):
        a, _ = split(L, p)
        u = sorted((max(0, cyclotomic_count(orders,p**j)-f) for j in range(1,a+1)),reverse=True)+[0]
        for e in range(1,a+1):
            if u[e-1]>u[e]:
                powers[p**e] = u[e-1]-u[e]
    return f,powers


def weighted(ms, alpha, beta):
    """All Smith entries of alpha*C + beta*C.T, in divisibility order."""
    from sympy import Poly, cyclotomic_poly, symbols
    D = prod(m-1 for m in ms)
    g = gcd(alpha,beta)
    if g == 0:
        return [0]*D
    a,b = alpha//g,beta//g
    orders = ms + ((2,) if len(ms)%2 == 0 else ())
    L = lcm(*orders)
    cs = {d:cyclotomic_count(orders,d) for d in range(1,L+1) if L%d==0}
    J = max(cs.values())
    assert sum(cs[d]*int(Poly(cyclotomic_poly(d)).degree()) for d in cs) == D
    vals = [1]*J
    x = symbols('x')
    for d,c in cs.items():
        if c:
            coeff = [int(z) for z in Poly(cyclotomic_poly(d,x),x).all_coeffs()]
            e = len(coeff)-1
            h = sum(z*a**(e-i)*b**i for i,z in enumerate(coeff))
            for j in range(c):
                vals[j] *= abs(h)
    return [g]*(D-J) + [g*v for v in reversed(vals)]


def direct_diagonal(ms, alpha=1, beta=1):
    # Independent literal comparability matrix, no transfer or Tate machinery.
    from sympy import Matrix, ZZ
    from sympy.matrices.normalforms import smith_normal_form
    points = list(product(*(range(m-1) for m in ms)))
    n = len(points)
    matrix = Matrix(n,n, lambda i,j: alpha*int(all(a<=b for a,b in zip(points[i],points[j]))) + beta*int(all(a>=b for a,b in zip(points[i],points[j]))))
    snf = smith_normal_form(matrix, domain=ZZ)
    return [abs(int(snf[i,i])) for i in range(n)]


def direct(ms):
    f = 0
    powers = Counter()
    for x in direct_diagonal(ms):
        if x == 0:
            f += 1
        else:
            for p in prime_factors(x):
                a,_ = split(x,p)
                powers[p**a] += 1
    return f,powers


def test():
    cases = [ms for k in range(5) for ms in combinations_with_replacement(range(3,14),k) if prod(m-1 for m in ms)<=40]
    for ms in cases:
        got, want = predict(ms), direct(ms)
        assert got == want == orlik(ms), (ms,got,want,orlik(ms))
        assert weighted(ms,1,1)==direct_diagonal(ms)
    print(f'{len(cases)} exact integer SNFs pass; {sum(prod(m-1 for m in ms)**2 for ms in cases)} literal matrix entries.')
    big = [ms for k in range(5) for ms in combinations_with_replacement(range(3,17),k)]
    big.extend([(3,)*k for k in range(5,11)])
    big.extend([(2**a+1, 2**b, 3**c) for a in range(1,6) for b in range(2,7) for c in range(1,5)])
    for ms in big:
        assert predict(ms)==orlik(ms), (ms,predict(ms),orlik(ms))
    print(f'{len(big)} formula-to-formula comparisons pass (not literal matrix checks).')
    wc = [ms for ms in cases if prod(m-1 for m in ms)<=25]
    weights = [(1,-1),(2,3),(-3,2),(4,6),(-2,-2),(0,1),(1,0),(0,0)]
    for ms in wc:
        for a,b in weights:
            got,want=weighted(ms,a,b),direct_diagonal(ms,a,b)
            assert got==want,(ms,a,b,got,want)
    print(f'{len(wc)*len(weights)} weighted literal Smith diagonals pass; {len(weights)*sum(prod(m-1 for m in ms)**2 for ms in wc)} literal entries.')
    for ms in [(),(3,), (3,3), (3,3,3), (4,4), (4,8), (5,9), (4,4,16), (3,5,9), (3,32), (4,8,8), (9,9)]:
        print(ms,predict(ms))

if __name__ == '__main__':
    test()
