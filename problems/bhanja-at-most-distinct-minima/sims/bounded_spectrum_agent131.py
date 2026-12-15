#!/usr/bin/env python3
"""Finite regression for the analytic bounded-spectrum and power-dilate lemmas.

This is not a classification by finite sampling: the general proofs are in
bounded-spectrum-agent131.md. No third-party dependencies.
"""
from itertools import combinations, product
from math import gcd, lcm, prod
from random import Random


def prime(p):
    return p >= 2 and all(p % d for d in range(2, int(p**0.5) + 1))


def ordinary_cyclic(A, h, p):
    out = {0}
    for _ in range(h):
        out = {(a + b) % p for a in out for b in A}
    return out


def restricted_cyclic(A, h, p):
    return {(i*a + (h-i)*b) % p for a in A for b in A for i in range(h+1)}


def least_prime_witnesses():
    count = 0
    for p in range(7, 300):
        if not prime(p):
            continue
        if p == 11:
            A, h, missing = {0, 1, 2, 4}, 4, 9
        else:
            seen, A = {0}, set()
            for x in range(1, p):
                if x in seen:
                    continue
                cycle, y = [], x
                while y not in seen:
                    seen.add(y)
                    cycle.append(y)
                    y = -2*y % p
                assert y == x
                A.update(cycle[2*j] for j in range(len(cycle)//2))
            h, missing = 3, 0
            assert 5*len(A) > 2*p
        assert missing not in restricted_cyclic(A, h, p)
        assert h*(len(A)-1)+1 >= p
        assert len(ordinary_cyclic(A, h, p)) == p
        count += 1
    assert restricted_cyclic({0,1,3},3,7) == {0,1,2,3,5,6}
    return count


class Group:
    def __init__(self, moduli):
        self.moduli = moduli
        self.n = prod(moduli)
        self.points = list(product(*(range(m) for m in moduli)))
        index = {x:i for i,x in enumerate(self.points)}
        self.add = [[index[tuple((a+b)%m for a,b,m in zip(x,y,moduli))]
                     for y in self.points] for x in self.points]
        self.exp = lcm(*moduli)
        self.mul = [[index[tuple(c*a%m for a,m in zip(x,moduli))]
                     for x in self.points] for c in range(self.exp)]
        self.divisors = [d for d in range(1,self.n+1) if self.n % d == 0]

    def dilation(self, A, c):
        row = self.mul[c%self.exp]
        return {row[a] for a in A}

    def sums(self, A, B):
        return {self.add[a][b] for a in A for b in B}

    def restricted(self, A, h):
        out = set()
        for i in range(h//2+1):
            out |= self.sums(self.dilation(A,i),self.dilation(A,h-i))
        return out

    def stabilizer(self, A):
        return {x for x in range(self.n) if all(self.add[x][a] in A for a in A)}

    def order(self, x):
        return next(d for d in range(1,self.exp+1) if self.mul[d%self.exp][x] == 0)

    def minus(self, a, b):
        return self.add[a][self.mul[-1%self.exp][b]]


def regressions():
    rng = Random(13120261215)
    profiles = witnesses = powers = no3 = long_profiles = 0
    for moduli in [(5,), (7,), (9,), (11,), (13,), (3,3), (15,), (17,), (25,), (5,5), (21,), (35,)]:
        G = Group(moduli)
        for k in range(3,min(7,G.n)+1):
            if G.n <= 13:
                subsets = [(0,*c) for c in combinations(range(1,G.n),k-1)]
            else:
                subsets = [(0,*sorted(rng.sample(range(1,G.n),k-1))) for _ in range(120)]
            for A in subsets:
                for h in range(3,13):
                    R = G.restricted(A,h)
                    profiles += 1
                    if any(k <= d <= len(R) for d in G.divisors):
                        continue
                    s = len(R)-k
                    assert s > 0
                    witnesses += 1
                    M = max(d*(1+s//d) for d in G.divisors if d <= s)
                    i = 1
                    while i < h:
                        U = G.dilation(A,h-i)
                        S = G.sums(G.dilation(A,i),U)
                        H = G.stabilizer(S)
                        d = len(H)
                        assert 1 <= d <= s
                        assert len(G.sums(U,H)) <= d+s
                        assert len(U) <= M
                        powers += 1
                        i *= 2
                    assert k <= M*M
                    if G.n % 3 and s <= 4:
                        assert k <= s+1, (moduli,A,h,k,s)
                        no3 += 1
                # Long-length reduction: all pair progressions saturate by the exponent.
                h = G.exp + 1
                R = G.restricted(A,h)
                E = lcm(*(G.order(G.minus(a,b)) for a in A for b in A))
                assert G.restricted(A,h+E) == R
                assert all(G.order(G.minus(a,b)) <= len(R) for a in A for b in A)
                long_profiles += 1
    return profiles,witnesses,powers,no3,long_profiles


def gap_regressions():
    count = 0
    # With no involutions and at most two bounded odd prime-power orders,
    # three consecutive odd integers cannot all be forbidden.
    prime_powers = [3,5,7,9,11,13,17,19,23,25,27,29,31,37,41,43,47,49]
    for a,b in combinations(prime_powers,2):
        if gcd(a,b) != 1:
            continue
        period = 2*a*b
        valid = [k for k in range(1,period+1) if k%2 and k%a and k%b]
        assert max(y-x for x,y in zip(valid,valid[1:]+[valid[0]+period])) <= 6
        count += 1
    return count


if __name__ == '__main__':
    print('least-prime witnesses:',least_prime_witnesses())
    print('gap moduli:',gap_regressions())
    print('profiles, no-order intervals, power checks, small-excess checks, long reductions:',regressions())
