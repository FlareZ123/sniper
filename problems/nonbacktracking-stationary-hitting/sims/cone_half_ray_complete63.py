#!/usr/bin/env python3
"""Complete exact arithmetic certificate for the cubic half-density cone ray.

Standard library only.  Reconstructs every rational scalar, all integer Bezout
identities, the unconditional divisor cap, every divisor/quadratic solution,
and the final two prime-valuation contradictions.  The graph-to-pole argument
is proved in q1-cone-half-shift-agent63.md; it is not inferred by this program.
"""

from fractions import Fraction as F
from functools import reduce
from itertools import product
from math import gcd, isqrt, lcm, prod
import argparse
import json


def trim(p):
    p = tuple(F(x) for x in p)
    while len(p) > 1 and p[-1] == 0:
        p = p[:-1]
    return p


def add(a, b):
    return trim((a[i] if i < len(a) else 0) +
                (b[i] if i < len(b) else 0)
                for i in range(max(len(a), len(b))))


def scale(a, k):
    return trim(x*k for x in a)


def mul(a, b):
    c = [F(0)] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return trim(c)


def divide(a, b):
    a, b = trim(a), trim(b)
    assert b != (0,)
    q = [F(0)] * max(1, len(a)-len(b)+1)
    while a != (0,) and len(a) >= len(b):
        k = len(a)-len(b)
        c = a[-1]/b[-1]
        q[k] += c
        a = add(a, (F(0),)*k + scale(b, -c))
    return trim(q), a


def bezout(a, b):
    r0, r1 = trim(a), trim(b)
    s0, s1, t0, t1 = (F(1),), (F(0),), (F(0),), (F(1),)
    while r1 != (0,):
        q, r = divide(r0, r1)
        r0, r1 = r1, r
        s0, s1 = s1, add(s0, scale(mul(q, s1), -1))
        t0, t1 = t1, add(t0, scale(mul(q, t1), -1))
    c = r0[-1]
    return scale(s0, 1/c), scale(t0, 1/c), scale(r0, 1/c)


def evaluate(a, x):
    v = F(0)
    for c in reversed(a):
        v = v*x+c
    return v


class R:
    """Reduced rational functions with primitive joint integer coefficients."""
    def __init__(self, n, d=1):
        n = trim(n if isinstance(n, (list, tuple)) else (n,))
        d = trim(d if isinstance(d, (list, tuple)) else (d,))
        assert d != (0,)
        if n == (0,):
            self.n, self.d = (0,), (1,)
            return
        common = bezout(n, d)[2]
        n, nr = divide(n, common)
        d, dr = divide(d, common)
        assert nr == dr == (0,)
        k = lcm(*(x.denominator for x in n+d))
        nn, dd = tuple(int(k*x) for x in n), tuple(int(k*x) for x in d)
        g = reduce(gcd, (abs(x) for x in nn+dd))
        if dd[-1] < 0:
            g = -g
        self.n, self.d = tuple(x//g for x in nn), tuple(x//g for x in dd)

    @staticmethod
    def make(x):
        return x if isinstance(x, R) else R(x)

    def __add__(self, x):
        x = self.make(x)
        return R(add(mul(self.n, x.d), mul(x.n, self.d)), mul(self.d, x.d))

    __radd__ = __add__

    def __neg__(self):
        return R(scale(self.n, -1), self.d)

    def __sub__(self, x):
        return self + (-self.make(x))

    def __rsub__(self, x):
        return self.make(x) - self

    def __mul__(self, x):
        x = self.make(x)
        return R(mul(self.n, x.n), mul(self.d, x.d))

    __rmul__ = __mul__

    def __truediv__(self, x):
        x = self.make(x)
        return R(mul(self.n, x.d), mul(self.d, x.n))

    def __rtruediv__(self, x):
        return self.make(x)/self

    def __pow__(self, e):
        assert isinstance(e, int) and e >= 0
        out = R(1)
        for _ in range(e):
            out *= self
        return out

    def at(self, x):
        return evaluate(self.n, x)/evaluate(self.d, x)


def scalar_model():
    z = R((0, 1))
    X, u, a, b = 4*z+4, 4*z, 2*z-1, 2*z-1
    d, e = 6*z, 3*z
    t, w, v, h = 1/(2*X), 1/d, 1/e, R(F(1, 2))
    eta = 1/(h*d+(1-h)*e)
    Gi, Go = 1/(1-t-w), 1/(1-t-v)
    ci, co, c = 1/(1-2*w), 1/(1-2*v), 1/(1-w-v)
    A0 = (1-2*t)*t/(1+eta)
    U, W = A0+(w-t)**2, A0+(v-t)**2
    D = (1-t-w)*(w+t-2*t*eta/(1+eta))
    Q = (1-t-w)*(h+(1-h)*w/(1-t))
    Lam = Gi+(u+1)*ci+a*c
    out = dict(Gi=Gi, Go=Go, ci=ci, co=co, c=c, U=U, D=D, Q=Q,
               W=W, Lam=Lam, Lam_ci=Lam-ci)
    assert Go.n == (0, 24, 24) and Go.d == (-8, 13, 24)
    return out


def factors(n):
    """Full trial division: no probabilistic primality assumption."""
    assert n > 0
    out, p = {}, 2
    while p*p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0)+1
            n //= p
        p = 3 if p == 2 else p+2
    if n > 1:
        out[n] = out.get(n, 0)+1
    return out


def valuation(q, p):
    q = F(q)
    if q == 0:
        return float('inf')
    n, d, v = abs(q.numerator), q.denominator, 0
    while n % p == 0:
        n //= p
        v += 1
    while d % p == 0:
        d //= p
        v -= 1
    return v


def integer_bezout(J, f):
    A, B, g = bezout(J, f)
    assert g == (1,)
    C = lcm(*(x.denominator for x in A+B))
    A, B = tuple(int(C*x) for x in A), tuple(int(C*x) for x in B)
    assert add(mul(A, J), mul(B, f)) == (C,)
    return dict(polynomial=list(f), A=list(A), B=list(B), C=C,
                factors=factors(C))


def cap_certificate(model):
    J = model['Go'].d
    selection = [('Gn', 'Go', 'n'), ('dc', 'c', 'd'), ('dco', 'co', 'd'),
                 ('nci', 'ci', 'n'), ('dci', 'ci', 'd'), ('dU', 'U', 'd'),
                 ('dD', 'D', 'd'), ('dQ', 'Q', 'd'), ('nW', 'W', 'n'),
                 ('nLambda', 'Lam', 'n'), ('nLambda_minus_ci', 'Lam_ci', 'n')]
    records = {label: integer_bezout(J, getattr(model[key], side))
               for label, key, side in selection}
    Cs = [records[label]['C'] for label, _, _ in selection]
    assert Cs == [576, 9, 34, 24, 1, 86925312, 86925312, 27648,
                  1018368, 59424, 40704]
    primes = sorted({p for record in records.values() for p in record['factors']})
    caps, ledger = {}, {}
    for p in primes:
        vv = [valuation(C, p) for C in Cs]
        g, cc, o, inn, idd, ud, dd, qd, ww, la, lb = vv
        K, rr, cl = max(ud, dd, qd), max(cc, o), max(inn, la, lb)
        thresholds = [g+rr, g+2*cc+cl,
                      g+(ww+max(rr, 2*cc+K+idd+cl))//2]
        n = max(vv+thresholds)
        if n:
            caps[p] = n
        ledger[p] = dict(individual=vv, thresholds=thresholds, exponent=n)
    assert caps == {2: 21, 3: 7, 13: 1, 17: 1, 53: 1, 131: 1, 619: 1}
    return records, caps, ledger


def exhaust_divisors(caps):
    primes = list(caps)
    roots, count = [], 0
    for exps in product(*(range(caps[p]+1) for p in primes)):
        j = prod(p**e for p, e in zip(primes, exps))
        count += 1
        disc = 96*j+937
        s = isqrt(disc)
        if s*s == disc and s > 13 and (s-13) % 48 == 0:
            z = (s-13)//48
            assert 24*z*z+13*z-8 == j
            roots.append([z, j])
    roots.sort()
    assert count == prod(e+1 for e in caps.values()) == 5632
    assert roots == [[8, 1632], [12, 3604]]
    return dict(divisors=count, roots=roots)


def final_gate(model, z, p, odd_improvement):
    V = {name: expr.at(z) for name, expr in model.items()}
    assert not odd_improvement or p % 2 == 1
    b, v0 = 2*z-1, z
    zz = valuation(V['Go'], p)
    rr = min(valuation(b*V['c']+v0*V['co'], p), valuation(V['co'], p))
    gamma, alpha = valuation(V['c'], p), valuation(V['ci'], p)
    lam, mu = valuation(V['Lam'], p), valuation(V['Lam_ci'], p)
    m0 = min(valuation(V[name], p) for name in ['U', 'D', 'Q'])
    C = max(alpha, lam) if odd_improvement else max(alpha, lam, mu)
    perturbation = 2*gamma-zz
    j = m0+alpha-C
    lower = -2*zz+min(rr, 2*gamma+j)
    actual = valuation(V['W'], p)
    assert zz < rr and perturbation > C and lower > actual
    return dict(z=z, prime=p, odd_improvement=odd_improvement,
                spoke=zz, remainder=rr, gamma=gamma, alpha=alpha,
                Lambda=lam, Lambda_minus_ci=mu, m0=m0, C=C,
                perturbation=perturbation, inverse_lower=j,
                opposite_edge_lower=lower, opposite_edge_actual=actual,
                scalars={name: str(value) for name, value in V.items()})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--json', help='write the exact certificate as JSON')
    args = parser.parse_args()
    model = scalar_model()
    records, caps, ledger = cap_certificate(model)
    census = exhaust_divisors(caps)
    gates = [final_gate(model, 8, 17, False), final_gate(model, 12, 53, True)]
    output = dict(status='PASS', scope='all positive integer z; author-level pole theorem',
                  scalars={name: dict(numerator=expr.n, denominator=expr.d)
                           for name, expr in model.items()},
                  bezout=records, cap=caps, cap_ledger=ledger,
                  exhaustion=census, final_gates=gates)
    if args.json:
        with open(args.json, 'w', encoding='utf-8') as f:
            json.dump(output, f, indent=2, sort_keys=True)
            f.write('\n')
    print('PASS: 11 exact integer Bezout identities and complete trial-division factorizations')
    print('Unconditional divisor cap:', caps)
    print('PASS: all', census['divisors'], 'divisors; only z=8,12')
    for gate in gates:
        print('PASS: z=%s, prime=%s, required opposite-edge valuation %s > actual %s' %
              (gate['z'], gate['prime'], gate['opposite_edge_lower'], gate['opposite_edge_actual']))
    print('No residual parameter; no graph enumeration or imposed order cutoff.')


if __name__ == '__main__':
    main()
