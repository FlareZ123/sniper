#!/usr/bin/env python3
"""Exact diagnostics for the quarter-cone top-depth period theorem.
No external libraries; no finite-data inference of the source tail.
"""
from math import gcd, isqrt, lcm


def prime_factors(n):
    out = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out.append(n)
    return out


def order2(n):
    if n == 1:
        return 1
    phi = n
    for p in prime_factors(n):
        phi = phi // p * (p-1)
    d = phi
    for p in prime_factors(phi):
        while d % p == 0 and pow(2, d//p, n) == 1:
            d //= p
    return d


def vp(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def odd_divisors(n):
    assert n > 0 and n % 2
    for d in range(1, isqrt(n)+1, 2):
        if n % d == 0:
            yield d
            if d*d != n:
                yield n//d


def literal_layer(n, j):
    """Count the actual positive and negative quarter-cone charts and E.
    P has c0 in (4^(j+1)e,4^(j+1)e+2^(j+2)t);
    N has c0<2^(j+2)t; E is the strict complementary count.
    """
    r = n-2*j
    H, Q, P = 1 << r, 1 << (j+2), 1 << (2*j+2)
    pos = neg = exc = tot = 0
    for t in range(1, isqrt(H-1)+1, 2):
        z = H-t*t
        for e in odd_divisors(z):
            c0 = z//e
            pos += P*e < c0 < P*e+Q*t
            neg += c0 < Q*t
            exc += c0 > Q*t
            tot += 1
    assert neg+exc == tot
    return pos, neg, exc, tot


def F(delta, r, orders=None):
    """Exact finite product-truncated root count, including modulus 1."""
    M = 1 << delta
    z = 0
    for e in range(1, M, 2):
        q = (M-1)//e
        if e == 1:
            z ^= ((q+1)//2) & 1
        else:
            o = order2(e) if orders is None else orders[e]
            target = pow(2, r % o, e)
            z ^= sum(t*t % e == target for t in range(1, q+1, 2)) & 1
    return z


def top(n, D, orders):
    z = 0
    for delta in range(1, D+1):
        if (n-delta-2) % 3 == 0:
            z ^= F(delta, (n+2*delta+4)//3, orders)
    return z


def window(n, D, orders):
    return sum(top(n+i,D,orders) for i in range(8)) & 1


def main():
    layer_checks = 0
    for D in range(1,7):
        orders = {e:order2(e) for e in range(1, 1<<D, 2)}
        for n in range(7*D,7*D+9):
            val = 0
            for delta in range(1,D+1):
                if (n-delta-2)%3:
                    continue
                j = (n-delta-2)//3
                r = n-2*j
                pos, neg, exc, tot = literal_layer(n,j)
                assert pos == 0
                assert tot%2 == 0
                assert exc%2 == F(delta,r,orders)
                val ^= (pos+neg)%2
                layer_checks += 1
            assert val == top(n,D,orders)
    print('stabilized literal quarter-cone layers:',layer_checks,'PASS')
    # One common DYADIC depth, one- and two-pulse special moduli.
    # These small exponents need not be members of the proof's sufficient
    # homogeneous progressions: test the exact isolation hypothesis instead.
    D = 13
    M = 1 << D
    orders = {e:order2(e) for e in range(1,M,2)}
    common = 3*lcm(*orders.values())
    product = 1
    for p,a in [(3,8),(5,5),(19,3)]:
        b = orders[p]
        w = vp((1<<b)-1,p)
        H = p**(a-w)
        e = p**a
        assert e<M<3*e
        assert [x for x,o in orders.items() if o%H==0] == [e]
        L = 3*orders[e]
        assert vp(common,p) == a-w+(p==3)
        deltas = [d for d in range(1,D+1) if e < 1<<d]
        pulses = {(-2*d-4)%L for d in deltas}
        winp = {(c-i)%L for c in pulses for i in range(8)
                if sum((c-i+j)%L in pulses for j in range(8))%2}
        assert len(winp) == (8 if len(pulses)==1 else 4)
        shift = common//p
        # All other summands have periods dividing shift.
        assert all(shift%(3*o)==0 for x,o in orders.items() if x!=e)
        assert shift%L != 0
        n = next(x for x in sorted(winp) if (x+shift)%L not in winp) + L*100
        assert n>=7*D
        v0,v1 = window(n,D,orders),window(n+shift,D,orders)
        assert v0 != v1
        product *= p**vp(common,p)
        print(f'p={p}, a={a}, D={D}, pulses={len(pulses)}, window support={len(winp)}, '
              f'v_p(common)={vp(common,p)}, shift witness {v0}!={v1}')
    print('simultaneous certified primary period divisor:',product,'PASS')
    # Check finite certificate construction for the extended 3p^a range.
    # The p^w values here are deliberately small; the proof covers all w.
    checks=0
    for p in [5,7,11,13,17,19,23,29,31]:
        b=order2(p); w=vp((1<<b)-1,p); A=p**w
        for c in range(2,3*A,2):
            ell=next(q for q in prime_factors(c+A) if q!=p)
            assert (c+A)%ell==0 and gcd(A,ell)==1
            checks+=1
    print('extended competitor exclusion certificate factors:',checks,'PASS')

if __name__ == '__main__':
    main()
