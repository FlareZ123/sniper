"""Exploratory finite test of the norm-flexible Hermitian slice map.

This is not part of the established theorem. It checks whether, for the
small residual prime cases (19,9) and (37,9), one can choose for each
ratio x=a/bar(a) a norm-flexible u in H so that
P_x(u)=1+x*N(u)-(1+x)*u lies in a prescribed coset tH. It also checks
the norm-matched singleton absorption switch.

A successful run would give finite certificates for these parameter pairs;
a failure prints the first missing (x,t) or absorber. No external packages.
"""

class Fq2:
    def __init__(self, q, d):
        self.q, self.d = q, d
        self.zero, self.one = (0, 0), (1, 0)

    def add(self, x, y):
        q = self.q
        return ((x[0] + y[0]) % q, (x[1] + y[1]) % q)

    def neg(self, x):
        q = self.q
        return ((-x[0]) % q, (-x[1]) % q)

    def sub(self, x, y):
        return self.add(x, self.neg(y))

    def mul(self, x, y):
        q, d = self.q, self.d
        return ((x[0]*y[0] + d*x[1]*y[1]) % q,
                (x[0]*y[1] + x[1]*y[0]) % q)

    def bar(self, x):
        return (x[0], (-x[1]) % self.q)

    def norm(self, x):
        q, d = self.q, self.d
        return (x[0]*x[0] - d*x[1]*x[1]) % q

    def trace(self, x):
        return (2*x[0]) % self.q

    def inv(self, x):
        n = self.norm(x)
        assert n
        ni = pow(n, -1, self.q)
        bx = self.bar(x)
        return ((bx[0]*ni) % self.q, (bx[1]*ni) % self.q)

    def div(self, x, y):
        return self.mul(x, self.inv(y))


def prime_factors(n):
    out, p = [], 2
    while p*p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out


def run(q, r):
    assert q % 2 == 1 and (q-1) % r == 0 and r % 2 == 1
    d = next(x for x in range(2, q)
             if pow(x, (q-1)//2, q) == q-1)
    F = Fq2(q, d)
    one, zero = F.one, F.zero

    # Number quotient classes through the norm isomorphism C ~= K*/H0.
    factors = prime_factors(q-1)
    gk = next(g for g in range(2, q)
              if all(pow(g, (q-1)//p, q) != 1 for p in factors))
    kclass, x0 = {}, 1
    for j in range(q-1):
        assert x0 not in kclass
        kclass[x0] = j % r
        x0 = x0*gk % q
    assert x0 == 1 and len(kclass) == q-1

    def cls(x):
        return kclass[F.norm(x)]

    elements = [(a, b) for a in range(q) for b in range(q)
                if (a, b) != zero]
    H = [u for u in elements if cls(u) == 0]
    U = [u for u in elements if F.norm(u) == 1]
    assert len(H) == (q*q-1)//r and len(U) == q+1

    def P(x, u):
        c = (F.norm(u), 0)
        return F.sub(F.add(one, F.mul(x, c)),
                     F.mul(F.add(one, x), u))

    ratios = [x for x in U if x != F.neg(one)]
    witnesses = {}
    for x in ratios:
        for t in range(r):
            u = next((v for v in H
                      if P(x, v) != zero and cls(P(x, v)) == t), None)
            if u is None:
                print("BASE FAIL", q, r, "x=", x, "t=", t)
                return False
            witnesses[(x, t)] = u

    absorbers = {}
    for t in range(r):
        found = None
        for z in H:
            if z == one or F.bar(z) == z:
                continue
            if cls(F.sub(one, z)) != t:
                continue
            xp = F.neg(F.div(z, F.bar(z)))
            c = F.norm(z)
            u = next((v for v in H
                      if F.norm(v) == c and P(xp, v) != zero
                      and cls(P(xp, v)) == t), None)
            if u is not None:
                found = (z, xp, u)
                break
        if found is None:
            print("ABSORBER FAIL", q, r, "t=", t)
            return False
        absorbers[t] = found
        # The selected slice must use this norm-matched u, so its column
        # parameter is exactly N(z)/(a*z) = bar(z)/a.
        witnesses[(xp, t)] = u

    # Verify the full slice bijections on one representative of every
    # ratio line, for every target class and every point on its circle.
    for x in ratios:
        a = next(a for a in elements if F.div(a, F.bar(a)) == x)
        assert F.trace(a) != 0
        for t in range(r):
            u = witnesses[(x, t)]
            c = (F.norm(u), 0)
            e = F.div(c, a)
            assert F.trace(e) != 0 and cls(e) == (-cls(a)) % r
            for b in elements:
                if F.norm(b) != (-F.trace(a)) % q:
                    continue
                dd = F.div(F.mul(F.bar(u), b), a)
                assert F.norm(dd) == (-F.trace(e)) % q
                pair = F.add(one, F.sub(F.mul(a, F.bar(e)),
                                        F.mul(F.add(one, x), u)))
                assert pair != zero and cls(pair) == t

    # Verify each singleton absorption and the norm-matched selected slice.
    for t, (z, xp, u) in absorbers.items():
        c = F.norm(z)
        assert F.norm(u) == c and cls(F.sub(one, z)) == t
        for a in elements:
            if F.trace(a) != 0 or cls(a) == (-t) % r:
                continue
            ap = F.mul(a, z)
            e0 = F.inv(a)
            ep = F.div((c, 0), ap)
            assert F.trace(ap) != 0 and F.trace(ep) != 0
            assert cls(ap) == cls(a) and cls(ep) == (-cls(a)) % r
            p1 = F.add(one, F.mul(a, F.bar(ep)))
            p2 = F.add(one, F.mul(ap, F.bar(e0)))
            assert cls(p1) == t and cls(p2) == t
            for b in elements:
                if F.norm(b) != (-F.trace(ap)) % q:
                    continue
                dd = F.div(F.mul(F.bar(u), b), ap)
                assert F.norm(dd) == (-F.trace(ep)) % q
                pair = F.add(one, F.sub(F.mul(ap, F.bar(ep)),
                                        F.mul(F.add(one, xp), u)))
                assert cls(pair) == t

    print("PASS norm-flexible full matching criteria", q, r,
          "H-size=", len(H), "ratio-lines=", len(ratios),
          "absorbers=", len(absorbers))
    return True


if __name__ == "__main__":
    for params in ((19, 9), (37, 9)):
        if not run(*params):
            raise SystemExit(f"norm-flexible slice criterion failed at {params}")
