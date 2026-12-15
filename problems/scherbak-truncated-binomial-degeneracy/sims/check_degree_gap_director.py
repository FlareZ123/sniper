"""Exact regression of cubic-gap construction and gap-two counting rule."""
from itertools import combinations
from math import isqrt, comb


def repeated_quadratic(d, k, u, v):
    # k-node prefix with max k+1 and two omitted indices u<v.
    a, b, delta = k + 1 - u, k + 1 - v, d - k
    assert a > b >= 1 and delta >= 2
    return (a + b - 1)**2 * (delta - 1) == 4*a*b*delta


def by_holes(d):
    bad = set()
    for u, v in combinations(range(d), 2):
        for m in range(v+1, d):
            if repeated_quadratic(d, m-1, u, v):
                assert (u,v) not in bad  # uniqueness of repeated prefix
                bad.add((u,v))
    return bad


def by_runs(d):
    bad = set()
    for u,v in combinations(range(d),2):
        r, length, dd = v-u-1, d-v-1, d-u
        num, den = r*r*(dd-r-1), r*r+4*dd
        e, rem = divmod(num, den)
        if rem == 0 and 1 <= e <= length:
            bad.add((u,v))
    return bad


def divisors(n):
    for j in range(1,isqrt(n)+1):
        if n%j == 0:
            yield j
            if j*j != n:
                yield n//j


def by_divisors(d):
    bad = set()
    for r in range(3,d-2):
        K = r*r*(r+2)**2
        for h in divisors(K):
            if not (1 <= h <= r*r-4 and (r*r-h)%4 == 0):
                continue
            e = (r*r-h)//4
            q, rem = divmod(K//h-r*r,4)
            if rem or not r+e+2 <= q <= d:
                continue
            assert r*r*(q-r-1) == e*(r*r+4*q)
            holes = (d-q, d-q+r+1)
            assert holes not in bad
            bad.add(holes)
    return bad


def ceil_cube_root(g):
    s = 2
    while s**3 < g:
        s += 1
    return s


def cubic_witness(g):
    s = ceil_cube_root(g)
    r,e = 2*s,s*(s-1)
    k,d = r+e, s**3+s*s+s
    n = d-g
    assert (s-1)**3 < g <= s**3
    assert k <= n <= d-2 and n <= 4*s*s-2*s
    a,b,delta = k+1,e,d-k
    assert a+b-1 == 2*s*s and a*b == s*(s**3-1)
    assert delta == s**3 and repeated_quadratic(d,k,0,r+1)
    assert r*r*(d-r-1) == e*(r*r+4*d)
    # Every omitted degree is after the bad prefix, apart from its two holes.
    prefix = list(range(1,r+1))+list(range(r+2,k+2))
    ms = prefix+list(range(k+2,n+2))
    assert len(ms) == n and len(set(ms)) == n and max(ms) < d
    # At t=-s the residual has a double root, and t is neither 0 nor 1.
    x = -s
    assert delta*(delta-1)+(a+b-1)*(delta-1)*x+a*b*x*x == 0
    assert (a+b-1)*(delta-1)+2*a*b*x == 0
    return n,d


if __name__ == '__main__':
    cases = 0
    for d in range(2,61):
        a,b,c = by_holes(d),by_runs(d),by_divisors(d)
        assert a==b==c, (d,a,b,c)
        assert len(a) >= max(0,isqrt(d+2)//2-1)
        if d <= 7: assert not a
        if d >= 8: assert a
        cases += comb(d,2)
    print('gap-two exact hole/run/divisor agreement:', cases, 'flags through d=60')
    print('gap-two counts d=8,10,20,40,60:', [len(by_runs(d)) for d in (8,10,20,40,60)])
    for g in range(2,10001): cubic_witness(g)
    print('cubic-gap construction:',9999,'gaps, exact repeated-root/size checks')
    # Primitive widths for the sharp d_min cases (earliest finite exclusions are Critic's).
    for d,k,u,v in [(8,5,0,5),(9,4,0,4),(9,7,0,7)]:
        assert repeated_quadratic(d,k,u,v)
    print('sharp minimum witnesses: PASS')
