"""Independent exact small-order check of twisted Deuring sector formulas."""
from collections import Counter
from functools import lru_cache
from math import gcd, isqrt

SIGNS = ((1, 1), (1, -1), (-1, 1), (-1, -1))


def prime_support(n):
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def squarefree(n):
    return all(n % (p*p) != 0 for p in prime_support(n))


def mobius(n):
    return (-1)**len(list(prime_support(n))) if squarefree(n) else 0


def divisors(n):
    return [d for d in range(1, n+1) if n % d == 0]


def chi(m, p):
    x = pow(-m % p, (p-1)//2, p)
    assert x in (1, p-1), (m, p)
    return 1 if x == 1 else -1


@lru_cache(None)
def class_number(m):
    # Primitive reduced positive definite forms of discriminant -m.
    # Both boundary identifications use the representative b >= 0.
    assert m % 8 == 7
    h = 0
    for a in range(1, isqrt(m//3)+1):
        for b in range(-a if a % 2 else -a+1, a+1, 2):
            v = m+b*b
            if v % (4*a):
                continue
            c = v//(4*a)
            if c < a or ((abs(b)==a or a==c) and b < 0):
                continue
            if gcd(gcd(a, b), c) == 1:
                h += 1
    assert h > 0
    return h


def norm_discriminants(t):
    # u,v > 0 odd, u^2 + m*v^2 = 4*2^t.
    q4 = 1 << (t+2)
    out = set()
    for u in range(1, isqrt(q4-1)+1, 2):
        r = q4-u*u
        for v in range(1, isqrt(r//7)+1, 2):
            if r % (v*v) == 0:
                m = r//(v*v)
                assert m % 8 == 7 and m not in out, (t, u, v, m)
                assert m % 3 and m % 5 and v % 3 and v % 5
                out.add(m)
    return out


def trace_table(n):
    a = [2, 1]
    for _ in range(2, n+1):
        a.append(a[-1]-2*a[-2])
    return a


def sectors(ms):
    weights, rankzero = Counter(), Counter()
    for m in ms:
        s = (chi(m, 3), chi(m, 5))
        h = class_number(m)
        weights[s] += h
        omega = len(list(prime_support(m)))
        assert h % (1 << (omega-1)) == 0
        assert (h % 2 == 1) == (omega == 1)
        if omega == 1:
            rankzero[s] += 1
    return weights, rankzero


def main():
    max_t = 15
    tr = trace_table(180)
    cumulative = {}
    exact_total = nonfundamental = 0
    for t in range(1, max_t+1, 2):
        ms = norm_discriminants(t)
        cumulative[t] = ms
        q = 1 << t
        a = tr[t]
        expected = ((q-3+a)//4, (q-1-a)//4, (q-1-a)//4, (q+1+a)//4)
        got, _ = sectors(ms)
        assert tuple(got[s] for s in SIGNS) == expected, (t, got, expected)
        exact = ms - set().union(*(cumulative[d] for d in divisors(t) if d < t))
        got, rz = sectors(exact)
        if t > 1:
            I = sum(mobius(t//d)*(1 << d) for d in divisors(t))
            M = sum(mobius(t//d)*tr[d] for d in divisors(t))
            for s in SIGNS:
                assert 4*got[s] == I+s[0]*s[1]*M, (t, s)
                assert got[s] % t == 0
                assert rz[s] % 2 == int(squarefree(t) and s[0]*s[1] == -1)
        exact_total += len(exact)
        nonfundamental += sum(not squarefree(m) for m in exact)
        print(f't={t:2} orders={len(ms):3} exact={len(exact):3} cumulative={expected}')
    # Residue checks independent of class-number enumeration.
    for n in range(7, 12, 2):
        P = tr[3*n]-tr[n]
        M = tr[15*n]-tr[5*n]-tr[3*n]+tr[n]
        assert P % 32 == (72*n) % 32 and M % 64 == 32
    print(f'TWISTED_DEURING_142_PASS odd_t_max={max_t} exact_orders={exact_total} nonfundamental={nonfundamental}')


if __name__ == '__main__':
    main()
