"""Finite regression of the exact safe-insertion and Janson lemmas.
Not an exhaustive proof of the asymptotic theorem; standard library only.
"""
from fractions import Fraction
from itertools import combinations
from math import gcd


def difference(a):
    return {x-y for x in a for y in a}


def sums(a):
    return {x+y for x in a for y in a}


def check_insertions():
    cases = safe_count = mstd_safe = 0
    for n in range(4, 15):
        ell = n // 4
        for mask in range(1, 1 << n):
            a = {0} | {i+1 for i in range(n) if mask >> i & 1}
            d = difference(a)
            missing = set(range(1, n-ell+1)) - d
            central = set(range(ell, n-ell+1)) - a
            blocked = {x for x in central if any(abs(x-y) in missing for y in a)}
            safe = central - blocked
            assert len(safe) >= n-2*ell+1-len(a)-2*len(a)*len(missing)
            assert all(difference(a | {x}) == d for x in safe)
            assert all(difference(a | {x}) != d for x in blocked)
            if gcd(*a) == 1 and len(sums(a)) > len(d):
                for x in safe:
                    b = a | {x}
                    assert gcd(*b) == 1 and len(sums(b)) > len(difference(b))
                    mstd_safe += 1
            cases += 1
            safe_count += len(safe)
    print("PASS safe-insertion cases", cases, "safe choices", safe_count,
          "primitive MSTD choices", mstd_safe)
    return cases


def check_graphs():
    cases = steps = 0
    q = Fraction(1, 8)
    for n in range(4, 11):
        ell = n // 4
        all_masks = list(range(1 << n))
        weights = [7 ** (n-x.bit_count()) for x in all_masks]
        for m in range(1, min(3, n-ell)+1):
            for distances in combinations(range(1, n-ell+1), m):
                edges = [(i, i+d) for d in distances for i in range(n-d)]
                assert len(edges) == len(set(edges)) >= m*ell
                degree = [sum(v in e for e in edges) for v in range(n)]
                assert max(degree) <= 2*m
                overlaps = sum(bool(set(e) & set(f))
                               for e, f in combinations(edges, 2))
                assert overlaps == sum(v*(v-1)//2 for v in degree)
                assert overlaps <= 2*n*m*m
                remaining = all_masks[:]
                prev = []
                for i, j in edges:
                    edge = (1 << i) | (1 << j)
                    hit = [x for x in remaining if x & edge == edge]
                    total = sum(weights[x] for x in remaining)
                    cond = Fraction(sum(weights[x] for x in hit), total)
                    adjacent = sum(bool(edge & old) for old in prev)
                    assert cond >= q*q - adjacent*q*q*q
                    remaining = [x for x in remaining if x & edge != edge]
                    prev.append(edge)
                    steps += 1
                good = [0]*(n+1)
                total = [0]*(n+1)
                for x in all_masks:
                    total[x.bit_count()] += 1
                for x in remaining:
                    good[x.bit_count()] += 1
                probabilities = [Fraction(g, t) for g, t in zip(good, total)]
                assert all(a >= b for a,b in zip(probabilities, probabilities[1:]))
                cases += 1
    print("PASS difference graphs", cases, "exact conditional steps", steps)
    return cases


def check_constants():
    cases = 0
    for n in range(20, 2001):
        for K in {1, max(1,n//64), max(1,n//32), max(1,n//16), n//8}:
            p = Fraction(K, n)
            m = (n+16*K-1)//(16*K)
            q = p/8
            ell = n//4
            assert p <= Fraction(1,8)
            assert ell >= Fraction(n,5)
            assert m*p >= Fraction(1,16) and m*p <= Fraction(3,16)
            assert 10*m*q <= Fraction(15,64) < Fraction(1,2)
            mu_lower = Fraction(n*m,5)*q*q
            assert mu_lower/2 >= Fraction(n)*p/10240
            assert (m-1)*p < Fraction(1,16)
            assert 2*(K+1)*(m-1) < Fraction(n,8)+Fraction(n,8*K)
            cases += 1
    print("PASS exact scalar cases", cases)


if __name__ == "__main__":
    assert check_insertions() > 30000
    assert check_graphs() > 200
    check_constants()
    print("PASS safe-insertion sparse-threshold regression")
