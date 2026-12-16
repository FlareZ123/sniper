#!/usr/bin/env python3
"""Independent literal finite-group checks of the low-valuation witnesses.
Standard library only.  The proof is all-parameter, not inferred from these tests.
"""
from functools import lru_cache
from itertools import product, combinations_with_replacement
from math import comb


def valuation(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


class Group:
    def __init__(self, p, size, add, actions):
        self.p = p
        self.size = size
        self.n = p * size
        self.add = add
        self.actions = actions
        self.comm = []
        for x in range(self.n):
            mask = 0
            for y in range(self.n):
                if self.mul(x, y) == self.mul(y, x):
                    mask |= 1 << y
            self.comm.append(mask)
        self.allowed = {}

    def mul(self, x, y):
        a, u = divmod(x, self.size)
        b, v = divmod(y, self.size)
        return ((a + b) % self.p) * self.size + self.add[u][self.actions[a][v]]

    def power(self, x, n):
        z = 0
        while n:
            if n & 1:
                z = self.mul(z, x)
            n >>= 1
            x = self.mul(x, x)
        return z

    def mask(self, h):
        if h not in self.allowed:
            self.allowed[h] = sum(1 << x for x in range(self.n)
                                  if self.power(x, self.p ** h) == 0)
        return self.allowed[h]

    def hom(self, heights):
        # Enumerate ordered commuting choices via exact common-centralizer masks.
        heights = tuple(sorted(heights))
        allowed = tuple(self.mask(h) for h in heights)
        @lru_cache(None)
        def count(i, common):
            if i == len(allowed):
                return 1
            m = common & allowed[i]
            if i + 1 == len(allowed):
                return m.bit_count()
            total = 0
            while m:
                bit = m & -m
                x = bit.bit_length() - 1
                m ^= bit
                total += count(i + 1, common & self.comm[x])
            return total
        return count(0, (1 << self.n) - 1)


def cyclotomic(p, a):
    """Use actual integer coefficients in pi=t-1; canonical pi-adic digits.
    No closed-form group count used in the literal multiplication.
    """
    n = p - 1
    size = p ** a
    coeff = [comb(p, i + 1) for i in range(n)]
    zero = (0,) * n
    def mul_pi(v):
        z = v[-1]
        return tuple((v[i-1] if i else 0) - coeff[i]*z for i in range(n))
    def div_pi(v):
        assert v[0] % p == 0
        z = -v[0] // p
        return tuple(v[i+1] + coeff[i+1]*z for i in range(n-1)) + (z,)
    def canon(v):
        out = 0
        place = 1
        for _ in range(a):
            digit = v[0] % p
            out += place * digit
            place *= p
            v = div_pi((v[0]-digit,) + v[1:])
        return out
    def vec(x):
        digits = []
        for _ in range(a):
            digits.append(x % p)
            x //= p
        v = zero
        for digit in reversed(digits):
            v = mul_pi(v)
            v = (v[0]+digit,) + v[1:]
        return v
    v = [vec(x) for x in range(size)]
    assert [canon(z) for z in v] == list(range(size))
    add = [[canon(tuple(x+y for x,y in zip(u,w))) for w in v] for u in v]
    act = [canon(tuple(x+y for x,y in zip(u,mul_pi(u)))) for u in v]
    acts = [list(range(size))]
    for _ in range(p):
        acts.append([act[x] for x in acts[-1]])
    assert acts.pop() == list(range(size))
    assert sum(x == act[x] for x in range(size)) == p
    for x in range(size):
        norm = 0
        for act_i in acts:
            norm = add[norm][act_i[x]]
        assert norm == 0
    return Group(p,size,add,acts)


def binary_mixed(a):
    q = 2 ** a
    size = 2*q
    def add(x,y):
        return 2*((x//2+y//2) % q) + ((x+y) % 2)
    act = [2*((-(x//2) + 2**(a-1)*(x%2)) % q) + x%2 for x in range(size)]
    assert all(act[act[x]] == x for x in range(size))
    fixed = [x for x in range(size) if act[x] == x]
    assert len(fixed) == 4
    assert sum(add(x,x) == 0 for x in fixed) == 2
    assert sum(add(x,act[x]) == 0 for x in range(size)) == q
    return Group(2,size,[[add(x,y) for y in range(size)] for x in range(size)],
                 [list(range(size)),act])


def dihedral(a):
    q = 2 ** a
    return Group(2,q,[[(x+y)%q for y in range(q)] for x in range(q)],
                 [list(range(q)),[(-x)%q for x in range(q)]])


def S(heights, a):
    return sum(min(h,a) for h in heights)


def check():
    cases = 0
    for p,a in [(3,2),(3,3),(3,4),(5,2),(5,3),(7,2)]:
        G = cyclotomic(p,a)
        for d in range(1,7):
            for hs in combinations_with_replacement(range(1,4),d):
                B = sum(min(a,(p-1)*h) for h in hs)
                pred = p**B + (p**d-1)*p**(a+d-1)
                actual = G.hom(hs)
                assert actual == pred, (p,a,hs,actual,pred)
                if a <= d:
                    assert valuation(actual,p) == a+d-1
                cases += 1
    print('Odd cyclotomic literal hom-count cases:',cases)
    binary = 0
    for a in range(2,7):
        G = binary_mixed(a)
        for d in range(1,7):
            for hs in combinations_with_replacement(range(1,5),d):
                k = sum(h >= 2 for h in hs)
                pred = 2**(S(hs,a)+d)+(2**d-1)*2**(a+d+k-1)
                actual = G.hom(hs)
                assert actual == pred, (a,hs,actual,pred)
                binary += 1
    print('Binary mixed-exponent literal hom-count cases:',binary)
    dihed = 0
    for a in range(2,7):
        G = dihedral(a)
        for d in range(1,7):
            for hs in combinations_with_replacement(range(1,5),d):
                pred = 2**S(hs,a)+(2**d-1)*2**(a+d-1)
                assert G.hom(hs) == pred
                dihed += 1
    print('Binary dihedral literal hom-count cases:',dihed)
    scalar = 0
    for d in range(1,15):
        for hs in combinations_with_replacement(range(1,8),d):
            k = sum(h>=2 for h in hs)
            for j in range(1,d):
                if j<=k:
                    a=j+1
                    B=S(hs,a)
                    assert B>=d+j
                    n=2**B if B==d+j else 2**B+(2**d-1)*2**(a+d-1)
                else:
                    a=j-k+1
                    n=2**(S(hs,a)+d)+(2**d-1)*2**(a+d+k-1)
                assert valuation(n,2)==d+j
                scalar += 1
    print('All-height binary witness selection cases:',scalar)
    p3=cyclotomic(3,3).hom((1,1,1))
    p2=binary_mixed(4).hom((1,1,1,1))
    assert (p3,p2)==(3**6+(3**3-1)*3**5,2**8+(2**4-1)*2**7)
    print('Former gaps: |Hom(C3^3,H81)| =',p3,'v3 =',valuation(p3,3),
          '; |Hom(C2^4,H64)| =',p2,'v2 =',valuation(p2,2))
    print('PASS')


if __name__ == '__main__':
    check()
