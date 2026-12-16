#!/usr/bin/env python3
"""Independent exact finite-field diagnostics, not premises of the proof.

Construct a primitive polynomial by checking the order of its residue x.
The multiplicative cycle covers all nonzero residues, certifying that the
quotient ring is a field. In the binary case polynomial coefficients are bits;
for odd characteristic they are base-p digits. No third-party field package.
"""
from collections import Counter
from math import gcd


def prime_factors(n):
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


class Field:
    def __init__(self, p, degree):
        self.p, self.m = p, degree
        self.size = p**degree
        self.N = self.size - 1
        self.primes = list(prime_factors(self.N))
        for lo in range(1, self.size):
            if lo % p == 0:
                continue
            self.mod = self.size + lo
            if p != 2:
                self.lowdigits = self.digits(lo)
            if self.rpow(p, self.N) == 1 and all(self.rpow(p, self.N//l) != 1 for l in self.primes):
                break
        else:
            raise AssertionError('primitive polynomial not found')
        self.exp = []
        self.log = [-1]*self.size
        x = 1
        for i in range(self.N):
            assert self.log[x] == -1 and x != 0
            self.log[x] = i
            self.exp.append(x)
            x = self.shift(x)
        assert x == 1 and all(t >= 0 for t in self.log[1:])

    def digits(self, x):
        out = []
        for _ in range(self.m):
            x, d = divmod(x, self.p)
            out.append(d)
        return out

    def add(self, x, y):
        if self.p == 2:
            return x ^ y
        p, z, s = self.p, 0, 1
        while x or y:
            x, a = divmod(x, p)
            y, b = divmod(y, p)
            z += ((a+b)%p)*s
            s *= p
        return z

    def shift(self, x):
        if self.p == 2:
            x <<= 1
            return x ^ self.mod if x >= self.size else x
        p = self.p
        top, x = divmod(x, self.size//p)
        x *= p
        if top == 0:
            return x
        return sum(((d-top*c)%p)*p**i for i,(d,c) in enumerate(zip(self.digits(x),self.lowdigits)))

    def rmul(self, x, y):
        p, z = self.p, 0
        while y:
            y, d = divmod(y,p)
            for _ in range(d):
                z = self.add(z,x)
            x = self.shift(x)
        return z

    def rpow(self, x, n):
        z = 1
        while n:
            if n&1:
                z = self.rmul(z,x)
            x = self.rmul(x,x)
            n >>= 1
        return z

    def power(self, x, n):
        return self.exp[(self.log[x]*n)%self.N] if x else 0

    def mul(self, x, y):
        return self.exp[(self.log[x]+self.log[y])%self.N] if x and y else 0

    def div(self,x,y):
        assert y
        return self.exp[(self.log[x]-self.log[y])%self.N] if x else 0


def test(p,e,a,b):
    q, n = p**e, a*b
    K = Field(p,e*n)
    Q = q**a
    f = [0]*K.size
    g = [0]*K.size
    wf, wg = Counter(), Counter()
    t0 = 0
    for x in range(1,K.size):
        tr = 0
        for i in range(b):
            tr = K.add(tr,K.power(x,Q**i))
        if tr == 0:
            t0 += 1
        t = K.power(tr,q)
        f[x] = K.add(K.power(x,Q),t)
        g[x] = K.add(K.power(x,Q**(b-1)),t)
        wf[K.div(f[x],x)] += 1
        wg[K.div(g[x],x)] += 1
    assert wf == wg
    assert t0 == q**(n-a)-1
    assert (K.N//(q*q-1)) < len(wf) < K.N//(q-1)
    core_sizes = {}
    for d in range(2,n+1):
        if n%d:
            continue
        gen = K.exp[K.N//(q**d-1)]
        powers = [K.power(gen,i) for i in range(1,d)]
        sizes = tuple(sum(all(h[K.mul(c,x)] == K.mul(c,h[x]) for c in powers) for x in range(K.size)) for h in (f,g))
        if a%d == 0:
            assert sizes == (q**(n-a),)*2
        elif d == 2:
            assert max(sizes) <= q*q
        else:
            assert sizes == (1,1)
        core_sizes[d] = sizes
    print(f'q={q}, n={n}, a={a}, b={b}, primitive_poly={K.mod}, slopes={len(wf)}, multiplicities={dict(sorted(Counter(wf.values()).items()))}, cores={core_sizes}',flush=True)
    if (q,n,a,b)==(2,9,3,3):
        assert Counter(wf.values())=={1:385,7:18}


if __name__ == '__main__':
    for params in [(2,1,3,3),(2,1,3,4),(2,1,4,3),(2,1,3,5),(2,1,5,3),(2,1,4,4),(2,1,3,6),(2,1,6,3),(3,1,3,3),(2,2,3,3)]:
        test(*params)
    print('PASS: independent exact field, slope-multiplicity, and intrinsic-core diagnostics.',flush=True)
