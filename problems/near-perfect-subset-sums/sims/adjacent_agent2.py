#!/usr/bin/env python3
"""Independent exact replay for the Q12 adjacent-radius branch.
No external packages; arithmetic only. The analytic cutoff and group-algebra
implication are mathematical premises, not tested by this program.
"""
from collections import Counter
from math import comb


def witnesses():
    survivors = []
    rejected = Counter()
    zeros_used = 0
    for k in range(1, 3072):
        a, b = (1 << k) - 1, 1 << k
        for p in (3, 5, 7):
            powers = [1]
            while powers[-1] <= b:
                powers.append(powers[-1] * p)
            d = len(powers) - 1
            zeros = [i for i in range(1, d + 1)
                     if a % powers[i] + b % powers[i] < powers[i]]
            bad = [h for h in range(d)
                   if powers[h + 1] + powers[h] <=
                   a % powers[h + 1] + b % powers[h + 1] + 1]
            if bad and len(zeros) >= d - max(bad):
                h = max(bad)
                zs = zeros[:d - h]
                assert len(set(zs)) == len(zs) and b < p**d
                assert all(1 <= i <= d and a % p**i + b % p**i < p**i
                           for i in zs)
                assert d <= h + len(zs)
                # Separate floor-valuation and greedy-max replay.
                v = sum((a+b)//powers[i]-a//powers[i]-b//powers[i]
                        for i in range(1, d+1))
                u = 0
                smaller = False
                for i in range(d-1, -1, -1):
                    ai, bi = a//powers[i] % p, b//powers[i] % p
                    ui = p-1-bi if smaller else min(ai, p-1-bi)
                    u += ui*powers[i]
                    smaller = smaller or ui < ai
                assert 0 <= u <= a and a-u >= p**v
                assert v <= h and a-u >= p**h
                rejected[p] += 1
                zeros_used += len(zs)
                break
        else:
            survivors.append(k)
    assert survivors == [1, 2, 3, 5]
    assert rejected == Counter({3: 3061, 5: 3, 7: 3})
    assert zeros_used == 9397
    print('exponents:', survivors, 'rejections:', dict(rejected),
          'no-carry witnesses:', zeros_used)


def compositions(m, q):
    if q == 1:
        yield (m,)
        return
    for a in range(m+1):
        for xs in compositions(m-a, q-1):
            yield (a, *xs)


def coeff(ns, r, p, w):
    cs = [1] + [0]*r
    for i, count in enumerate(ns):
        a = pow(w, i, p)
        for _ in range(count):
            for k in range(r, 0, -1):
                cs[k] = (cs[k] + a*cs[k-1]) % p
    return cs[r]


def prime(p):
    return p >= 2 and all(p % d != 0 for d in range(2, p))


def check_profiles_moments():
    tests = [
        (7, 3, 7, 5, [(29, 7), (29, 16)], [1716, 64, 1]),
        (15, 7, 5, 13, [(11, 3), (11, 4), (11, 5), (31, 2), (31, 4)],
         [3876, 696, 391, 351, 6, 1]),
        (63, 31, 3, 43, [(7, 2), (7, 4), (13, 3), (13, 9), (19, 7), (31, 5)],
         [2080, 685, 412, 49, 13, 4, 1]),
    ]
    for m, r, q, p, roots, expected in tests:
        profiles = list(compositions(m, q))
        counts = [len(profiles)]
        assert len(profiles) == comb(m+q-1, q-1)
        for l, w in roots:
            assert prime(l) and 1 < w < l and pow(w, q, l) == 1
            profiles = [ns for ns in profiles if coeff(ns, r, l, w) == 0]
            counts.append(len(profiles))
        M, j, K, N = m//q, m-p, m//q+m-p-1, comb(m, r)
        assert counts == expected and profiles == [(M,)*q]
        assert prime(p) and prime(q) and p != q and m%q == 0 and r%q != 0
        assert N%q == N%p == 0 and N%(p*p) != 0
        assert r < p <= m and j < r and M < p and K < p-1
        mu = [sum((-1)**l*comb(M,l)*(r-l*q)**(k-1)
                  for l in range(r//q+1)) % p for k in range(1, M+1)]
        lam = [sum((-1)**l*comb(j,l)*(r-l)**(k-1)
                   for l in range(j+1)) % p for k in range(j+1, K+1)]
        assert all(mu) and all(lam)
        print('m,r=', m,r, 'profile counts=', counts, 'mu=', mu, 'lambda=', lam)


if __name__ == '__main__':
    witnesses()
    check_profiles_moments()
    print('PASS: all adjacent exponent, marginal, and scalar-moment arithmetic')
