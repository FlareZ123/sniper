#!/usr/bin/env python3
"""Independent exact diagnostics for the extremal socle-gluing theorem.

Chain A = Z[T]/(T^r-2,T^L), including r=L (F2[T]/T^L).
The proof, not sampling, covers arbitrary finite chain rings.
"""
from itertools import product
import random


def valuation2(n):
    return (n & -n).bit_length() - 1 if n else float('inf')


class Chain:
    def __init__(self, length, ramification):
        self.L = length
        self.r = ramification
        self.mod = tuple(1 << ((length - i + self.r - 1)//self.r)
                         for i in range(self.r))
        self.zero = (0,) * self.r
        self.one = self.pow_pi(0)

    def pow_pi(self, n):
        z = [0] * self.r
        if n < self.L:
            j, i = divmod(n, self.r)
            z[i] = 1 << j
        return tuple(z)

    def add(self, x, y):
        return tuple((a+b) % m for a,b,m in zip(x,y,self.mod))

    def mul(self, x, y):
        z = [0] * self.r
        for i,a in enumerate(x):
            if not a:
                continue
            for j,b in enumerate(y):
                if b:
                    q,k = divmod(i+j,self.r)
                    z[k] += (a*b) << q
        return tuple(a % m for a,m in zip(z,self.mod))

    def power(self, x, n):
        z = self.one
        while n:
            if n & 1:
                z = self.mul(z,x)
            x = self.mul(x,x)
            n >>= 1
        return z

    def val(self, x):
        return min([self.L] + [i+self.r*valuation2(a)
                               for i,a in enumerate(x) if a])


def construction(a, r):
    e = 1 << a
    na, nb = 3*e+1, 2*e+a+3
    A = Chain(na,r)
    modulus = 1 << nb
    sa, sb = A.pow_pi(na-1), 1 << (nb-1)
    x, y, z = (A.pow_pi(1),2), (A.pow_pi(2),2), (A.zero,6)
    target = (A.zero, (1 << (2*e))+sb)
    alt = (sa, 1 << (2*e))
    def canonical(p):
        q = (A.add(p[0],sa), (p[1]+sb)%modulus)
        return min(p,q)
    for p,q in [(x,y),(y,z),(z,x)]:
        edge = (A.power(A.mul(p[0],q[0]),e), pow(p[1]*q[1],e,modulus))
        assert canonical(edge) == canonical(target)
    assert canonical(target) != canonical((A.zero,0))
    assert len({canonical(p) for p in (x,y,z)}) == 3
    # Valuation exclusions: all 2e-th power valuations possible in A.
    valuations = {min(na,2*e*v) for v in range(na+1)}
    assert na-1 not in valuations and A.val(alt[0]) == na-1
    assert target[1] != 0 and valuation2(target[1]) == 2*e
    # Odd-unit powers depend only on this small modulus. Exhaust all residues.
    mod = 1 << (a+3)
    assert all(pow(u,2*e,mod) == 1 for u in range(1,mod,2))
    assert pow(3,e,mod) == 1+(1 << (a+2))
    assert 4*e >= nb
    # Actual chain-ring valuation tests, including nontrivial unit lifts.
    rng = random.Random((a << 16)+r)
    for _ in range(5):
        unit = tuple(rng.randrange(m) for m in A.mod)
        unit = (unit[0] | 1,)+unit[1:]
        for v in [0,1,2,na-1,na]:
            q = A.mul(A.pow_pi(v),unit)
            assert A.val(A.power(q,2*e)) == min(na,2*e*v)
    assert sum(m.bit_length()-1 for m in A.mod) == na
    return 3


def parity_profiles():
    # Each internal class permits no edge or opposite bits. Cross-class
    # edges permit no edge, equal bits, or opposite bits. Exhaust all cases.
    vertices = list(product(range(2),repeat=2))
    cases = 0
    for p00,p11,p01 in product((None,1),(None,1),(None,0,1)):
        cross = 0 if p01 is None else p01
        def color(v):
            i,b = v
            return b ^ (i & (1-cross))
        for x,y in product(vertices,repeat=2):
            i,b = x; j,d = y
            parity = p00 if i==j==0 else p11 if i==j==1 else p01
            if parity is not None and b^d == parity:
                assert color(x) != color(y)
        cases += 1
    return cases


if __name__ == '__main__':
    cases = edges = 0
    for a in range(1,7):
        na = 3*(1 << a)+1
        for r in sorted({1,2,3,7,na} & set(range(1,na+1))):
            edges += construction(a,r)
            cases += 1
    print(f'{cases} exact constructed rings; {edges} triangle edges; '
          f'{parity_profiles()} high-label graphs; PASS')
