#!/usr/bin/env python3
"""Independent exact diagnostics for exponent-constrained cyclic subgroup profiles.

Uses only Python stdlib. Two actual finite Frobenius bases, with explicit field
vectors, semidirect multiplication and coset cocycles; one induced module is
checked by every base element and its monomial matrix, not by the theorem's
fixed-space sum. The enormous obstruction cover is counted via its explicit
coset norms rather than enumerating all lifts. Abstract partition-polynomial
checks cover arbitrary tested mixed moduli, sizes and exponent patterns.
"""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations
from math import gcd, lcm, prod, factorial


def subsets(mask):
    s = mask
    while True:
        yield s
        if s == 0:
            return
        s = (s - 1) & mask


@lru_cache(None)
def partitions(mask):
    if not mask:
        return ((),)
    bit = mask & -mask
    return tuple((b | bit,) + rest for b in subsets(mask ^ bit)
                 for rest in partitions(mask ^ bit ^ b))


def logarithm(profile):
    return [0] + [sum((-1)**(len(parts)-1)*factorial(len(parts)-1)
                       * prod(profile[b] for b in parts)
                       for parts in partitions(s))
                  for s in range(1, len(profile))]


def logexp(log):
    return [sum(prod(log[b] for b in parts) for parts in partitions(s))
            for s in range(len(log))]


def mul(a, b, mod):
    return [sum(a[t]*b[s ^ t] for t in subsets(s)) % mod
            for s in range(len(a))]


def order_mod(q, r):
    y, f = q % r, 1
    while y != 1:
        y = y*q % r
        f += 1
    return f


def line_count(q, d):
    return (q**d-1)//(q-1)


def phi(m):
    return sum(gcd(j, m) == 1 for j in range(1, m+1))


class FrobeniusBase:
    """V=F_q[x]/poly, complement acts by x, with order m."""
    def __init__(self, q, poly, m):
        self.q, self.poly, self.m = q, poly, m
        self.f = len(poly)
        self.V = list(product(range(q), repeat=self.f))
        self.zero = (0,)*self.f
        self.one = (1,) + (0,)*(self.f-1)
        self.e = (self.zero, 0)
        self.elements = list(product(self.V, range(m)))
        self.act = {(v,0): v for v in self.V}
        for v in self.V:
            for j in range(1, m):
                self.act[v,j] = self.xmul(self.act[v,j-1])
            assert self.xmul(self.act[v,m-1]) == v
        for j in range(1, m):
            assert all(self.act[v,j] != v for v in self.V if v != self.zero)
        self.orders = {g: self.order(g) for g in self.elements}

    def xmul(self, v):
        z = v[-1]
        return tuple(((v[i-1] if i else 0)-z*self.poly[i]) % self.q
                     for i in range(self.f))

    def mul(self, a, b):
        u, j = a; v, k = b
        w = self.act[v,j]
        return (tuple((x+y) % self.q for x,y in zip(u,w)), (j+k) % self.m)

    def inv(self, a):
        v, j = a
        return (tuple(-x % self.q for x in self.act[v,-j % self.m]), -j % self.m)

    def order(self, g):
        x = self.e
        for n in range(1, self.q*self.m+1):
            x = self.mul(x, g)
            if x == self.e:
                return n
        raise AssertionError('order does not divide qm')

    def cyclic(self):
        seen = set()
        for g in self.elements:
            h = self.e
            C = []
            for _ in range(self.orders[g]):
                C.append(h)
                h = self.mul(h, g)
            key = frozenset(C)
            if key not in seen:
                seen.add(key)
                yield g, key


def induced_literal():
    # x^4+x^3+x^2+x+1 is irreducible over F3, x has order 5.
    B = FrobeniusBase(3, (1,1,1,1), 5)
    p, zeta = 7, 2  # order 3 in F7*
    assert pow(zeta, B.q, p) == 1 and zeta != 1
    d = B.m  # ord_3(7)=1
    counts = Counter()
    for (v,a), m in B.orders.items():
        # diag chi_j(v) followed by cyclic permutation by a.
        diag = [pow(zeta, B.act[v,-j % B.m][0], p) for j in range(B.m)]
        visited, fixed = set(), 0
        for i in range(B.m):
            if i in visited:
                continue
            j, scalar = i, 1
            while j not in visited:
                visited.add(j)
                scalar = scalar*diag[j] % p
                j = (j+a) % B.m
            assert j == i
            fixed += scalar == 1
        norm_zero = p**(d-fixed)
        counts[m] += norm_zero
        counts[p*m] += p**d-norm_zero
    assert sum(counts.values()) == p**d*len(B.elements)
    # Profile bit order p,q,r.
    ps = [p, B.q, B.m]
    profile = []
    for mask in range(8):
        m = prod(ps[j] for j in range(3) if mask >> j & 1)
        count, remainder = divmod(counts[m], phi(m))
        assert remainder == 0
        profile.append(count)
    # Direct subgroup counts give lambda_{p,q,r}=ord_q(p)=1 mod 2.
    lam = logarithm(profile)
    assert lam[7] % 2 == 1
    return len(B.elements), sum(counts.values()), profile, lam[7]


def cover_literal(B):
    q, m = B.q, B.m
    C = {(tuple(a*x % q for x in B.one),0) for a in range(q)}
    # Explicit left cosets gC, representatives and inverse representatives.
    idx, reps = {}, []
    for g in B.elements:
        if g not in idx:
            i = len(reps)
            reps.append(g)
            for c in C:
                h = B.mul(g,c)
                assert h not in idx
                idx[h] = i
    d = len(reps)
    assert d*q == len(B.elements)
    inverses = [B.inv(g) for g in reps]

    def sections(g):
        n = B.orders[g]
        perm = [idx[B.mul(g, s)] for s in reps]
        # u(g) at the destination x = g y is s_x^-1 g s_y in C.
        w = [None]*d
        for y,x in enumerate(perm):
            c = B.mul(inverses[x], B.mul(g,reps[y]))
            assert c in C
            w[x] = c[0][0]
        seen, number, fixed = set(), 1, 0
        for i in range(d):
            if i in seen:
                continue
            j, cyc = i, []
            while j not in seen:
                seen.add(j); cyc.append(j); j = perm[j]
            assert j == i and n % len(cyc) == 0
            fixed += 1
            # Count choices of q-adic shifts satisfying the literal
            # cycle norm modulo q^2. The sum of shifts is uniform mod q.
            k = n//len(cyc)
            ws = sum(w[j] for j in cyc)
            good = sum(k*(ws+q*a) % (q*q) == 0 for a in range(q))
            number *= good * q**(len(cyc)-1)
        return number, fixed

    n_q, n_r, n_qr = line_count(q,d), 0, 0
    forbidden, allowed, complement = 0, 0, 0
    for g,S in B.cyclic():
        n = len(S)
        if n == q:
            v,_ = sections(g)
            if v:
                allowed += 1
                n_q += v
            else:
                forbidden += 1
        elif n == m:
            v,fixed = sections(g)
            assert v > 0
            complement += 1
            n_r += v
            n_qr += v*line_count(q,fixed)
    orbit = {frozenset((B.mul(B.mul(g,c),B.inv(g)) for c in C)) for g in B.elements}
    assert forbidden == len(orbit)
    assert forbidden+allowed == line_count(q,B.f)
    assert complement == q**B.f
    profile = [1,n_q,n_r,n_qr]
    base = [1,line_count(q,B.f),q**B.f,0]
    lam = logarithm(profile)
    base_lam = logarithm(base)
    assert (lam[3]-base_lam[3]) % 2 == 1
    assert (profile[1]-base[1]) % 2 == 0
    return d, forbidden, allowed, complement, lam[3] % 2, base_lam[3] % 2


def abstract_checks():
    # All listed primes are 1 modulo each indicated modulus. Compare the
    # partition-log formula with the numerator/quotient formula for arbitrary
    # complement sizes; also verify the ideal spans under genuine modular
    # addition (negative powers represented by M-1 repetitions).
    cases = [(2,[3,5,7,11,13,17]), (4,[5,13,17,29,37,41]),
             (6,[7,13,19,31,37,43]), (8,[17,41,73,89,97,113]),
             (12,[13,37,61,73,97,109]), (15,[31,61,151,181,211,241])]
    induced, covered, ideal_tests, inverses = 0,0,0,0
    for M, primes in cases:
        assert all(p % M == 1 for p in primes)
        for k in range(2,len(primes)+1):
            for T in combinations(primes,k):
                weights = []
                for p in T:
                    for q in T:
                        if p == q:
                            continue
                        R = [r for r in T if r not in (p,q)]
                        g = order_mod(p,q)
                        f = lcm(*(order_mod(q,r) for r in R)) if R else 1
                        # bit 0 p, bit 1 q; other bits complement. Direct
                        # n_S from the actual extension count formula mod M.
                        n = []
                        for mask in range(1 << k):
                            hasp,hasq = mask&1, mask&2
                            extra = mask>>2
                            if hasq and extra:
                                v = 0
                            elif hasq:
                                v = g*(f-1) if hasp else f
                            else:
                                v = g if hasp else 1
                            n.append(v % M)
                        log = logarithm(n)
                        assert log[-1] % M == (-1)**(len(R)+1)*g % M
                        assert [x % M for x in logexp(log)] == n
                        weights.append(log[-1] % M)
                        induced += 1
                d = gcd(M, *[order_mod(p,q) for p in T for q in T if p != q])
                # Explicit reachable residue set, not just gcd comparison.
                reach = {0}
                for a in weights:
                    reach = {(x+j*a)%M for x in reach for j in range(M)}
                assert reach == set(range(0,M,d))
                ideal_tests += 1
                # Permit any squared prime. bit 0 q, remaining complement.
                for q in T:
                    R = [r for r in T if r != q]
                    f = lcm(*(order_mod(q,r) for r in R))
                    base, lift = [], []
                    for mask in range(1 << k):
                        a = 1 if not(mask&1) else f if mask == 1 else 0
                        b = a if not(mask&1) or mask == 1 else 1
                        base.append(a%M); lift.append(b%M)
                    L0,L1 = logarithm(base),logarithm(lift)
                    assert (L1[-1]-L0[-1]) % M == (-1)**len(T) % M
                    assert gcd(M,L1[-1]-L0[-1]) == 1
                    # Inversion by nonnegative direct product repetitions.
                    Bpow = [1]+[0]*((1<<k)-1)
                    for _ in range(M-1):
                        Bpow = mul(Bpow,base,M)
                    delta = logarithm(mul(lift,Bpow,M))
                    assert all((d-(a-b))%M == 0 for d,a,b in zip(delta,L1,L0))
                    inverses += 1
                    covered += 1
    return induced,covered,ideal_tests,inverses


if __name__ == '__main__':
    print('induced literal:', induced_literal())
    print('cover q=3,m=5:', cover_literal(FrobeniusBase(3,(1,1,1,1),5)))
    # A forbidden line invariant under the entire complement: f=1, q=7.
    print('cover q=7,m=3:', cover_literal(FrobeniusBase(7,(-2,),3)))
    print('abstract induced, cover, ideal, inversion cases:', abstract_checks())
    print('PASS')
