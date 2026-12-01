"""Independent exact finite review of odd-order excess +2 (Agent32).
Uses lcm convolution for element orders and charges only excess above the
convex envelope for every low-order target, not a second full probability.
"""
from fractions import Fraction as Q
from collections import Counter
from functools import lru_cache
from itertools import product
from math import lcm


def V(k, L):
    n = k + 3
    return Q(3 if (n + 1) % L == 0 else 2, 2 ** (n - n // L + 1))


def coeff(k, L):
    return V(k - 1, L) + V(k + 1, L) - 2 * V(k, L)


def base(k):
    return 14 * k + (16 * k * k - 4 * k) // 3


def deficit(k, n, periodic7):
    return base(k) + (10 if periodic7 else 2 * (n % 5 == 0)) * (k == 1) + 10 * periodic7 * (k == 2) + 2 * (n % 11 == 0) * (k == 3)


@lru_cache(None)
def envelope_sum(L, f5, f7, f11, zero):
    period = lcm(L, 3)
    ratio = Q(1, 2 ** (period - period // L))
    S0 = 1 / (1 - ratio)
    S1 = ratio / (1 - ratio) ** 2
    S2 = ratio * (1 + ratio) / (1 - ratio) ** 3
    ans = Q(0)
    for i in range(1, period + 1):
        c = coeff(i, L)
        assert c >= 0 and coeff(i + period, L) == c * ratio
        # Interpolate the exact quadratic in j from j=0,1,2.
        A = base(i)
        C = Q(base(i + 2 * period) - 2 * base(i + period) + A, 2)
        B = base(i + period) - A - C
        ans += c * (A * S0 + B * S1 + C * S2)
    extras = {1: 10 if f7 else 2 if f5 else 0, 2: 10 if f7 else 0, 3: 2 if f11 else 0}
    ans += sum(coeff(i, L) * v for i, v in extras.items())
    if not zero:
        for i in range(1, 4 if f7 else 2):
            ans -= coeff(i, L) * (base(i) + extras.get(i, 0))
    return ans / 4


def W(r, L, periodic7, zero):
    k, m = divmod(r, 2)
    ans = (V(k, L) + V(k + 1, L)) / 2 if m else V(k, L)
    if not zero:
        ans -= sum(coeff(i, L) * max(Q(0), Q(i) - Q(r, 2)) for i in range(1, 4 if periodic7 else 2))
    return ans


def probability(r, l):
    E = (7 + r) // 2
    return Q(1, 2 ** (E - E // l))


def allowed(n, l, periodic7, zero):
    # ceil(n/(2*l)+5/2)-7; r_B is odd at l=3.
    lower = max(0, -(-(n + 5*l) // (2*l)) - 7)
    if not zero:
        lower = max(lower, 7 if periodic7 else 1)
    return tuple(r for r in range(lower, (n-7)//2 + 1)
                 if (not periodic7 or r % 7 == 0) and (l != 3 or r % 2 == 1))


def integer_parts(n, lo=1):
    if not n:
        yield ()
    else:
        for k in range(lo, n + 1):
            for tail in integer_parts(n-k, k):
                yield (k,) + tail


def types(n):
    primes = []
    p = 2
    while n > 1:
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        if e:
            primes.append(tuple(tuple(p ** k for k in part) for part in integer_parts(e)))
        p += 1
    for factors in product(*primes):
        yield tuple(x for part in factors for x in part)


def orders(group):
    distribution = {1: 1}
    for m in group:
        # Every prime-power cyclic factor C_m has phi(d) elements of order d.
        p = next(p for p in range(2, m+1) if m % p == 0)
        local = {1: 1}
        d = p
        while d <= m:
            local[d] = d - d // p
            d *= p
        nxt = Counter()
        for a, u in distribution.items():
            for b, v in local.items():
                nxt[lcm(a,b)] += u*v
        distribution = dict(nxt)
    assert distribution[1] == 1
    assert all(v % 2 == 0 for k,v in distribution.items() if k != 1)
    return {k:v//2 for k,v in distribution.items() if k != 1}


def top(weights, counts, m):
    total = Q(0)
    for l in sorted(weights, key=weights.get, reverse=True):
        take = min(m, counts[l])
        total += take * weights[l]
        m -= take
        if not m:
            break
    return total


def correction(values, l, L, periodic7, zero):
    return max((max(Q(0), probability(r,l)-W(r,L,periodic7,zero)) for r in values), default=Q(0))


def c3_c5_c5(zero):
    n, L = 75, 15
    all5 = allowed(n,5,False,zero)
    all3 = allowed(n,3,False,zero)
    worst = Q(0)
    for x in range(0,25,2):
        y = (40-x)//2
        I = lambda s: max(0,s-10,2*s-25)
        rmin = I(x)+2*I(y)-7
        vals = [r for r in all5 if r >= rmin]
        missing = 12-x//2
        odd = 2*max(0,missing-6)
        d = correction(vals,5,L,False,zero)
        do = correction([r for r in vals if r%2],5,L,False,zero)
        d3 = correction(all3,3,L,False,zero)
        worst = max(worst,envelope_sum(L,True,False,False,zero)+(missing-odd)*d+odd*do+d3)
    return worst


def main():
    total = 0
    unresolved = []
    for n in range(7,400,4):
        for group in types(n):
            counts = orders(group)
            assert sum(counts.values()) == (n-1)//2
            m = (n-7)//4
            for periodic7 in [False, True] if n % 7 == 0 else [False]:
                for zero in [False, True]:
                    total += 1
                    rs = {l:allowed(n,l,periodic7,zero) for l in counts}
                    direct = {l:max((probability(r,l) for r in values), default=Q(0)) for l,values in rs.items()}
                    best = top(direct,counts,m)
                    for L in range(5,32,2):
                        deltas = {l:correction(rs[l],l,L,periodic7,zero) for l in counts if l < L}
                        # If there are no feasible r for an order, assigning it zero cannot increase a bound.
                        best = min(best,envelope_sum(L,n%5==0,periodic7,n%11==0,zero)+top(deltas,counts,m))
                    if best >= (Q(9,8) if zero else Q(1)):
                        unresolved.append((n,group,periodic7,zero,best))
    print('finite cases',total,'generic successes',total-len(unresolved),'unresolved',len(unresolved))
    for n,group,f7,zero,bound in unresolved:
        assert (n,group,f7) == (75,(3,5,5),False)
        improved = c3_c5_c5(zero)
        print('special',n,group,zero,improved)
        assert improved < (Q(9,8) if zero else Q(1))
    assert len(unresolved) == 2
    # Independent large-order exact arithmetic.
    low = Q(425,524288)
    for f7 in [False,True]:
        for zero in [False,True]:
            high = envelope_sum(7,True,f7,True,zero)
            print('large bound',f7,zero,high)
            assert high + low < (Q(9,8) if zero else Q(1))
    assert total == 296
    print("PASS: all 296 cases and large-order bounds")
    return unresolved

if __name__ == '__main__':
    main()
