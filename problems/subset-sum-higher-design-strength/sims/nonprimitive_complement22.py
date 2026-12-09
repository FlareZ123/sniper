#!/usr/bin/env python3
"""Exact order-p Fourier identity, finite tail, and literal residual DP.

No third-party packages.  The unbounded inequalities are in the manuscript;
this script checks the finite tail and independently tests the coefficient
compression against a direct character-denominator sum.
"""
from math import comb, isqrt
from random import Random


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def primes(lo, hi):
    return [p for p in range(lo, hi + 1)
            if p >= 2 and all(p % q for q in range(2, isqrt(p) + 1))]


def valuation(z, p, A):
    if z == 0:
        return A
    v = 0
    while z % p == 0:
        z //= p
        v += 1
    return v


def floor_sum(n, m, a, b):
    """Sum floor((a*j+b)/m) over 0 <= j < n, with m positive."""
    q, a = divmod(a, m)
    ans = q * n * (n - 1) // 2
    q, b = divmod(b, m)
    ans += q * n
    while True:
        if a >= m:
            ans += (n - 1) * n * (a // m) // 2
            a %= m
        if b >= m:
            ans += n * (b // m)
            b %= m
        y = a * n + b
        if y < m:
            return ans
        n, b = divmod(y, m)
        m, a = a, m


def lengths(k, i, e):
    if i > k:
        return 0
    n = (k - i) // e + 1
    return n * (k + 1 - i) - e * n * (n - 1) // 2


def error(k, X, y, d, i, e):
    if i > k:
        return 0
    n = (k - i) // e + 1
    T = (floor_sum(n, d, e * (y - 1), k - X + i * (y - 1))
         - floor_sum(n, d, e * y, -X + i * y - 1))
    return d * T - lengths(k, i, e)


def a_s(p, g, m, k, s):
    e, i = p * g, g * s
    if i > k:
        return 0
    q, r = divmod(k - i, e)
    M = m // g
    return (-1)**q * ((r + 1) * C(M - 2, q) - e * C(M - 3, q - 1))


def b_s_bound(p, g, m, d, k, s):
    e, i = p * g, g * s
    if i > k:
        return 0
    J = k // (d * e)
    t = ((k - i) // e + 1) % d
    return min(t, d - t) * (d - 1) * C(m // g // d - 1, J)


def compressed(p, A, d, k, X, y, z):
    """Coefficient vector in Z[Zeta_p], d*(-1)^(k-1) times the spatial Fourier sum."""
    m = d * p**(A - 1)
    v = valuation(z, p, A)
    vec = [0] * p
    for t in range(1, min(A, v + 1) + 1):
        g, e = p**(t - 1), p**t
        J = k // (d * e)
        pref = (-1)**J * C(m // g // d - 1, J)
        for s in range(1, p):
            a = a_s(p, g, m, k, s)
            b = pref * error(k, X, y, d, g * s, e)
            phase = (-(z // g) * pow(s, -1, p)) % p
            vec[phase] += g * (a + b)
    return vec


def direct(p, A, d, k, X, y, z):
    """No prefix or period compression; literal geometric denominator expansion."""
    n = d * p**A
    v = valuation(z, p, A)
    vec = [0] * p
    for t in range(1, min(A, v + 1) + 1):
        g, e = p**(t - 1), p**t
        M = n // e
        for i in range(g, k + 1, g):
            s = (i // g) % p
            if s == 0:
                continue
            a = sum((-1)**q * C(M, q) * (k - i - e*q + 1)
                    for q in range((k - i)//e + 1))
            b = 0
            for q in range((k - i)//(d*e) + 1):
                L = k - i - d*e*q + 1
                T = sum((i*y+u) % d == X for u in range(L))
                b += (-1)**q * C(M//d, q) * (d*T - L)
            phase = (-(z // g) * pow(s, -1, p)) % p
            vec[phase] += g * (a + b)
    return vec


def leading_tail_bound(p, A, d, k):
    m = d * p**(A - 1)
    lead = abs(sum(a_s(p, 1, m, k, s) for s in range(1, p)))
    tail = 0
    for t in range(1, A + 1):
        g = p**(t - 1)
        tail += g * sum(b_s_bound(p, g, m, d, k, s)
                        + (abs(a_s(p, g, m, k, s)) if t > 1 else 0)
                        for s in range(1, p))
    return lead, tail


def finite3():
    sizes, profiles, undominated = 0, 0, []
    for A in range(2, 5):
        E = 3**A
        for d in primes(5, 59):
            if d*(E//3) >= 180:
                continue
            for k in range(E, (d*E-3)//2+1):
                sizes += 1
                a, b = leading_tail_bound(3, A, d, k)
                if a <= b:
                    undominated.append((A,d,k,a,b))
                for X in range(d):
                    for v in range(1, A+1):
                        z = 0 if v == A else 3**v
                        # Multiplication by a unit of C_E preserves deletion and
                        # moves any nonprimitive target to exactly one such z.
                        profiles += 1
                        assert len(set(compressed(3,A,d,k,X,2,z))) > 1
    assert undominated == [(2,7,10,51,111)]
    assert (sizes,profiles) == (2743,179969)
    print('finite tail:', sizes, 'size bands;', profiles, 'exact y=2 profiles; sole bound residual', undominated)


def literal_residual():
    """Literal subset DP for all normalized targets of the sole bound residual.

    CRT group C_7 x C_9 represented by Z/63; its y=2 fiber is a residue class mod 7.
    Count forced-point blocks by excluding each forced point from the DP.
    """
    d,E,n,k=7,9,63,10
    a=next(x for x in range(n) if x%d==1 and x%E==0)
    U=[x for x in range(n) if x not in (0,a)]
    table={}
    for v in range(E):
        point=next(x for x in U if x%d==2 and x%E==v)
        dp=[[0]*n for _ in range(k)]
        dp[0][0]=1
        for u in U:
            if u==point:continue
            for j in range(k-1,0,-1):
                row,prev=dp[j],dp[j-1]
                for r in range(n):row[(r+u)%n]+=prev[r]
        table[v]=[dp[k-1][(r-point)%n] for r in range(n)]
    for X in range(d):
        for z in (0,3):
            target=next(r for r in range(n) if r%d==X and r%E==z)
            vec=[sum(table[w][target] for w in range(j,E,3)) for j in range(3)]
            assert len(set(vec))>1
            comp=compressed(3,2,7,k,X,2,z)
            # Fourier sum uses conjugate gamma(w): exponent -w.
            scaled=[d*(-1)**(k-1)*vec[-j%3] for j in range(3)]
            assert len({a-b for a,b in zip(scaled,comp)})==1
    print('literal residual: 14 target profiles, 9 forced-point DP tables PASS')


def main():
    rng=Random(221)
    for _ in range(1000):
        p,d=rng.sample([3,5,7,11],2)
        A=rng.choice([2,3]);E=p**A
        k=rng.randint(2,min((d*E-3)//2,400)); X=rng.randrange(d)
        y=rng.randrange(2,d);z=rng.randrange(E)
        assert compressed(p,A,d,k,X,y,z)==direct(p,A,d,k,X,y,z)
    print('1000 exact compressed/direct coefficient comparisons PASS')
    finite3()
    literal_residual()


if __name__=='__main__':
    main()
