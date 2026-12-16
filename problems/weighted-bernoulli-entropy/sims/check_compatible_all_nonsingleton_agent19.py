"""Exact rational Bernstein certificates for the nonsingleton swap theorem."""
from fractions import Fraction as F
from itertools import product
from math import comb

class Poly:
    def __init__(self, n, terms):
        self.n = n
        self.terms = {a: F(c) for a, c in terms.items() if c}
    @classmethod
    def const(cls, n, c):
        return cls(n, {(0,) * n: c})
    @classmethod
    def var(cls, n, i):
        return cls(n, {tuple(int(j == i) for j in range(n)): 1})
    def coerce(self, other):
        if isinstance(other, Poly):
            assert self.n == other.n
            return other
        return Poly.const(self.n, other)
    def __add__(self, other):
        other = self.coerce(other)
        terms = self.terms.copy()
        for a, c in other.terms.items():
            terms[a] = terms.get(a, 0) + c
        return Poly(self.n, terms)
    __radd__ = __add__
    def __neg__(self):
        return Poly(self.n, {a: -c for a, c in self.terms.items()})
    def __sub__(self, other):
        return self + (-self.coerce(other))
    def __rsub__(self, other):
        return self.coerce(other) + (-self)
    def __mul__(self, other):
        other = self.coerce(other)
        terms = {}
        for a, c in self.terms.items():
            for b, d in other.terms.items():
                k = tuple(x + y for x, y in zip(a, b))
                terms[k] = terms.get(k, 0) + c*d
        return Poly(self.n, terms)
    __rmul__ = __mul__
    def __pow__(self, exponent):
        assert isinstance(exponent, int) and exponent >= 0
        r = Poly.const(self.n, 1)
        for _ in range(exponent):
            r *= self
        return r
    def bernstein(self, degrees):
        assert all(all(k <= d for k, d in zip(a, degrees)) for a in self.terms)
        result = {}
        for alpha in product(*(range(d+1) for d in degrees)):
            total = F(0)
            for beta, c in self.terms.items():
                if all(b <= a for a, b in zip(alpha, beta)):
                    term = c
                    for a, b, d in zip(alpha, beta, degrees):
                        term *= F(comb(a, b), comb(d, b))
                    total += term
            result[alpha] = total
        return result

def prod(xs):
    p = 1
    for x in xs:
        p *= x
    return p

x = Poly.var(1, 0)
for i,minimum in enumerate([F(464,9),F(67,18),F(44,9)]):
    t = F(1,3)*(x+i)
    Q = 9*t**4+18*t**3+415*t**2-574*t+196
    B = Q.bernstein((4,))
    assert min(B.values()) == minimum > 0
    print('scalar third', i, 'minimum Bernstein coefficient', min(B.values()))

u,v = [Poly.var(2,i) for i in range(2)]
s = F(1,2)*(1+u*v)
a = F(1,4)*(1-u**2)
b = F(1,4)*(1-v**2)
P = 32*(2*(1-s)*(s-a)*(s-b)-s*((2-4*a)*b*(s-a)+(2-4*b)*a*(s-b)))
Q = (1-u**2)*(1-v**2)*((1+u*v)*(u**2+v**2)+4*u**2*v**2)
assert not (P-Q).terms
print('two-bit identity verified')

x = [Poly.var(3,i) for i in range(3)]
for pat in [(0,0,0),(0,0,1),(0,1,1),(1,1,1)]:
    t = [F(1,2)*(x[i]+pat[i]) for i in range(3)]
    alpha = [t[i] if pat[i]==0 else 1-t[i] for i in range(3)]
    A = []
    for i in range(3):
        j,k = [h for h in range(3) if h != i]
        D = 1+t[j]*t[k]*(4*t[i]-1)
        A.append((2-alpha[j]-alpha[k])*D+t[i])
    P = prod(A)-sum(t[i]*prod(A[j] for j in range(3) if j!=i) for i in range(3))
    B = P.bernstein((5,5,5))
    zeros = [a for a,c in B.items() if c==0]
    assert min(B.values()) >= 0
    assert zeros == ([(0,5,5)] if pat==(0,1,1) else [])
    assert min(B.values()) == (0 if pat==(0,1,1) else F(49,64))
    print('half-cube', pat, 'coefficients', len(B), 'min', min(B.values()), 'zeros', zeros)
print('PASS: all exact scalar, variance, and 864 tensor Bernstein checks')
