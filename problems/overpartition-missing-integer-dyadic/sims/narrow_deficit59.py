"""Exact narrow-deficit aggregate for the actual nonsquare chamber.
No floating point. See im-results/narrow-deficit-aggregate-agent59.md.
"""
from collections import defaultdict
from math import gcd, isqrt


def cap(t):
    k = 1 << t
    return (2*k + isqrt(2*k*k)) // 2

def nominal(n, r, i, c, b):
    s = n - 2*r - i
    assert s >= 1
    z = c << i
    k = c << s
    return b*b < 2*z*z and 2*(z*k)**2 < (b*k+1)**2

def ap_count(H, z, b, c):
    """All signed integers, not only odd, in the exact stable interval."""
    assert H >= 1 and gcd(b, c) == 1 and b*b < 2*z*z
    lo = -((H-1)//(2*z-b))
    hi = (H-1)//(2*z+b)
    u = H*pow(b, -1, c) % c if c > 1 else 0
    return (hi-u)//c - (lo-1-u)//c

def limit_odd_count(t, i, c, b):
    k = 1 << t
    d = isqrt(2*k*k)
    lo = -((2*k+d)//(2*c))
    hi = (2*k-d-1)//(2*c)
    u = (1 << (i+t))*pow(b, -1, c) % c if c > 1 else 0
    if u % 2 == 0:
        u += c
    return (hi-u)//(2*c) - (lo-1-u)//(2*c)

def convergents(i):
    """Exact regular CF of sqrt(2)*2**i, in increasing denominator order."""
    D = 2 << (2*i)
    a0 = isqrt(D)
    P, Q, a = 0, 1, a0
    p0, p1, q0, q1 = 0, 1, 1, 0
    while True:
        p, q = a*p1+p0, a*q1+q0
        yield p, q
        p0, p1, q0, q1 = p1, p, q1, q
        P = a*Q-P
        Q = (D-P*P)//Q
        a = (a0+P)//Q

def candidates(n, r, i):
    """All possible reduced odd numerators/denominators at this (r,i)."""
    C = cap(r-i)
    for b, c in convergents(i):
        if c > C:
            break
        if b % 2 and c % 2 and nominal(n, r, i, c, b):
            yield b, c

def narrow(n, M, details=False):
    """All inactive stable allocations with r<=M, 2*r+i<n.

    Return integer count; optional records retain the contribution for each
    candidate (i,b,c,T,t0,contribution). No loop over the determinant r.
    """
    total, rows = 0, []
    for i in range(1, min(M, (n-1)//3)+1):
        T = min(M-i, (n-3*i-1)//2)
        for b, c in candidates(n, i+T, i):
            lo, hi = 0, T
            while lo < hi:
                mid = (lo+hi)//2
                if nominal(n, i+mid, i, c, b):
                    hi = mid
                else:
                    lo = mid+1
            t0 = lo
            z = c << i
            count = ap_count(1 << (i+T), z, b, c) - ap_count(1 << (i+t0-1), z, b, c)
            assert count >= 0
            total += count
            if details:
                rows.append((i, b, c, T, t0, count))
    return (total, rows) if details else total

def stable(r, i):
    """Independent literal signed-tuple enumeration, not a CF search."""
    H = 1 << r
    for c in range(1, cap(r-i)+1, 2):
        z = c << i
        for b in range(1, isqrt(2*z*z)+1, 2):
            if gcd(b, c) != 1:
                continue
            lo, hi = -((H-1)//(2*z-b)), (H-1)//(2*z+b)
            u = H*pow(b, -1, c) % c if c > 1 else 0
            if u % 2 == 0:
                u += c
            for A0 in range(lo+(u-lo)%(2*c), hi+1, 2*c):
                x = (H-A0*b)//c
                y = abs(A0) << i
                assert x > 2*y and x % 2 and A0 % 2
                yield c, b, A0, x, y, z

def literal_inactive(n, r, i, row):
    c, b, A0, x, y, z = row
    p = (1 if A0 > 0 else -1)*x*b + 2*y*z
    B, Q = 2*z*z-b*b, 1 << (r+i)
    v = (B << (n-r-i))-abs(p)
    return v <= 0 or v*v < 2*Q*Q

def j0(n):
    """Original entire depth-zero first-band deficit, directly from A4."""
    total = 0
    for r in range(1, (n-1)//3+1):
        H = 1 << r
        b = isqrt(2*H*H)
        if b % 2:
            D = (1 << (n-2*r))+1
            total += 2*(H*D)**2 < (b*D+H)**2
    return total

def check():
    tests = states = windows = 0
    expected = defaultdict(int)
    for r in range(1, 9):
        for i in range(1, r+1):
            rows = list(stable(r, i))
            states += len(rows)
            for n in range(2*r+i+1, 4*r+4):
                direct = 0
                for row in rows:
                    c, b = row[:2]
                    act = literal_inactive(n, r, i, row)
                    assert act == nominal(n, r, i, c, b), (n,r,i,row)
                    direct += act
                    tests += 1
                expected[n, r] += direct
                cf = 0
                for b,c in candidates(n,r,i):
                    z = c << i
                    v = ap_count(1 << r,z,b,c)-ap_count(1 << (r-1),z,b,c)
                    cf += v
                    if n > 3*r:
                        assert v == limit_odd_count(r-i,i,c,b)
                assert cf == direct, (n,r,i,cf,direct)
    # For larger n the norm bound excludes all the r<=8 deficits tested here.
    for n in range(1, 36):
        for M in range(1, 9):
            assert narrow(n,M) == sum(expected[n,r] for r in range(1,M+1)), (n,M)
            windows += 1
    # Compare telescoped and untelescoped CF sums, with the full first-band
    # c=1 contribution and each exact limiting interval checked separately.
    large = 0
    for n in [37, 61, 62, 66, 73, 74, 76, 100, 145, 210, 274, 322, 501, 777]:
        for M in sorted({(n-1)//3, (n-1)//2}):
            v, rows = narrow(n,M,True)
            untel = 0
            c1 = 0
            for r in range(1,M+1):
                for i in range(1,r+1):
                    if 2*r+i >= n:
                        continue
                    cc = list(candidates(n,r,i))
                    if n > 3*r:
                        assert len(cc) <= 1
                    for b,c in cc:
                        z = c << i
                        w = ap_count(1<<r,z,b,c)-ap_count(1<<(r-1),z,b,c)
                        untel += w
                        if n > 3*r:
                            assert w == limit_odd_count(r-i,i,c,b)
                        if c == 1:
                            c1 += w
            assert v == untel, (n,M)
            if M == (n-1)//3:
                assert c1%2 == j0(n)%2
                assert len(rows) <= M
            large += 1
    n = 61
    v, rows = narrow(n,(n-1)//3,True)
    assert any(i==17 and c==5 and count%2 for i,b,c,T,t0,count in rows)
    n = 274
    v, rows = narrow(n,(n-1)//3,True)
    assert j0(n)%2 == 1 and v%2 == 0, (v, rows)
    print('PASS:',states,'literal stable allocations;',tests,'norm-threshold checks;',
          windows,'aggregate checks;',large,'large untelescoped checks')
    print('m=274 first-band depth-zero parity=1, all-depth parity=0; odd rows:',
          [(i,b,c,T,t0,count) for i,b,c,T,t0,count in rows if count%2])

if __name__=='__main__':
    check()
