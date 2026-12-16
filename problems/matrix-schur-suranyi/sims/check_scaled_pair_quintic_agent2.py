#!/usr/bin/env python3
"""Exact certificate for F_3(aP,bQ,C)>=0, arbitrary C>=0.

Python 3.10+ standard library only.  No sampling, floating point, or SDP.
All polynomial variables use slots (t,s,c), or the indicated transformed cube
coordinates. Bernstein arrays use a common positive integer denominator.
"""
from collections import deque
from fractions import Fraction as F
from itertools import product
from math import comb, lcm

ZERO = (0, 0, 0)


class Poly:
    def __init__(self, p=0):
        if isinstance(p, Poly):
            self.p = p.p.copy()
        elif isinstance(p, dict):
            self.p = {m: v for m, v in p.items() if v}
        else:
            self.p = {ZERO: p} if p else {}

    def __add__(self, other):
        other = Poly(other)
        q = self.p.copy()
        for m, v in other.p.items():
            q[m] = q.get(m, 0) + v
        return Poly(q)

    __radd__ = __add__

    def __neg__(self):
        return Poly({m: -v for m, v in self.p.items()})

    def __sub__(self, other):
        return self + (-Poly(other))

    def __rsub__(self, other):
        return Poly(other) - self

    def __mul__(self, other):
        other = Poly(other)
        q = {}
        for m, a in self.p.items():
            for n, b in other.p.items():
                k = tuple(x+y for x, y in zip(m, n))
                q[k] = q.get(k, 0) + a*b
        return Poly(q)

    __rmul__ = __mul__

    def __pow__(self, n):
        assert n >= 0
        r = Poly(1)
        b = self
        while n:
            if n & 1:
                r = r*b
            b = b*b
            n >>= 1
        return r

    def __eq__(self, other):
        return self.p == Poly(other).p

    def degree(self):
        return tuple(max((m[i] for m in self.p), default=0) for i in range(3))

    def coeff(self, i, k):
        return Poly({m[:i]+(0,)+m[i+1:]: v for m, v in self.p.items() if m[i] == k})

    def subst(self, *args):
        assert len(args) == 3
        pp = [[Poly(a)**i for i in range(n+1)] for a, n in zip(args, self.degree())]
        q = Poly(0)
        for m, v in self.p.items():
            q += v*pp[0][m[0]]*pp[1][m[1]]*pp[2][m[2]]
        return q

    def divide_monomial(self, m):
        assert all(all(a >= b for a, b in zip(n, m)) for n in self.p)
        return Poly({tuple(a-b for a, b in zip(n, m)): v for n, v in self.p.items()})


t, s, c = [Poly({tuple(int(i == j) for j in range(3)): 1}) for i in range(3)]


def schur(a, b, d):
    a, b, d = map(Poly, (a, b, d))
    return a**3*(a-b)*(a-d) + b**3*(b-d)*(b-a) + d**3*(d-a)*(d-b)


def determinant():
    pp = schur(1, t, c)
    mm = schur(0, 0, c)
    pm = schur(1, 0, c)
    mp = schur(0, t, c)
    # Four times the Bloch scalar and coordinates, with sqrt(s) and
    # sqrt(1-s) factored out of their respective coordinates.
    k4 = t*(2-t) + t**3*(2*t-1)
    l4 = -t*(2-t) + t**3*(2*t-1)
    scalar = 2*(s*(pp+mm)+(1-s)*(pm+mp))
    xp = 2*(pp-mm)+(1-s)*k4
    yq = 2*(pm-mp)+s*l4
    return scalar**2 - s*xp**2 - (1-s)*yq**2


def bernstein(P):
    """Tensor Bernstein coefficients at the actual multidegree."""
    deg = P.degree()
    a = {m: F(v) for m, v in P.p.items()}
    for i, n in enumerate(deg):
        b = {}
        for m, v in a.items():
            k = m[i]
            for j in range(k, n+1):
                z = m[:i]+(j,)+m[i+1:]
                b[z] = b.get(z, F(0)) + v*F(comb(j, k), comb(n, k))
        a = b
    denom = lcm(*(v.denominator for v in a.values()))
    keys = list(product(*(range(n+1) for n in deg)))
    return deg, {m: int(a.get(m, F(0))*denom) for m in keys}, denom


def split(a, deg, axis):
    """Dyadic de Casteljau: multiply both output arrays by 2**deg[axis]."""
    n = deg[axis]
    left, right = {}, {}
    ranges = [range(k+1) if i != axis else range(1) for i, k in enumerate(deg)]
    for base in product(*ranges):
        def key(j):
            return base[:axis]+(j,)+base[axis+1:]
        b = [a[key(j)] for j in range(n+1)]
        left[key(0)] = b[0]*2**n
        right[key(n)] = b[-1]*2**n
        for k in range(1, n+1):
            b = [x+y for x, y in zip(b, b[1:])]
            left[key(k)] = b[0]*2**(n-k)
            right[key(n-k)] = b[-1]*2**(n-k)
    return left, right


def local_lemma(D):
    """D>=0 for 15/16<=t<=1, 15/16<=c<=17/16, 0<=s<=1/16."""
    d0, d1, d2, d3 = [D.coeff(1, i) for i in range(4)]
    assert D == d0+s*d1+s**2*d2+s**3*d3
    q = (c-1)*(c-t)
    K = 16*(c+1)*(c+t)*(c**2+1)*(c**2+t**2)
    E = 4*t*(4*c**4*t**2-c**4*t+4*c**4-4*c**3*t**3
             +3*c**3*t**2+3*c**3*t-4*c**3-3*c**2*t**3
             +3*c**2*t**2-3*c**2*t+c*t**4-2*c*t**3
             -2*c*t**2+c*t+2*t**4-13*t**3+2*t**2)
    R = t**3*(t-1)**2*(8*t**2-9*t+8)
    assert d0 == K*q**2 and d1 == q*E+R
    assert 9**2 < 4*8*8  # R>=0
    sub = (1-t*F(1,16), s*F(1,16), F(15,16)+c*F(1,8))
    inequalities = [K-190, E+40, 40-E, d2+s*d3-F(5,2)]
    minima = []
    for P in inequalities:
        _, a, den = bernstein(P.subst(*sub))
        assert min(a.values()) >= 0
        minima.append(F(min(a.values()), den))
    # 190*q^2-40*|q|*s+(5/2)*s^2 is a positive definite quadratic.
    assert 40**2 < 4*190*F(5,2)
    print('local bounds exact nonnegative margins:', *minima)


def in_local_box(bounds, kind):
    (a,b), (d,e), (g,h) = bounds
    if e > F(1,16):
        return False
    if kind == 'low': # original t=a..., original c=t*u
        return a >= F(15,16) and a*g >= F(15,16)
    if kind == 'midA': # original c=x, t=x^2*u
        return a >= F(15,16) and a*a*g >= F(15,16)
    if kind == 'midB': # original c=x*u, t=x^2*u
        return a*g >= F(15,16) and a*a*g >= F(15,16)
    if kind == 'high': # original c=1/(1-u)
        return a >= F(15,16) and h <= F(1,17)
    raise AssertionError(kind)


def prove_cube(P, kind, expected):
    deg, a, _ = bernstein(P)
    initial = ((F(0),F(1)),)*3
    queue = deque([(a,(0,0,0),initial)])
    accepted = local = maxdepth = 0
    while queue:
        a, depths, bounds = queue.popleft()
        maxdepth = max(maxdepth,sum(depths))
        if min(a.values()) >= 0:
            accepted += 1
            continue
        if in_local_box(bounds, kind):
            local += 1
            continue
        assert sum(depths) < 35, (kind, depths, bounds)
        # Deterministic exact search for a finite dyadic cover.
        options = []
        for axis in range(3):
            if depths[axis] > min(depths)+5:
                continue
            aa, bb = split(a,deg,axis)
            na = sum(v<0 for v in aa.values())
            nb = sum(v<0 for v in bb.values())
            options.append(((na+nb,max(na,nb),depths[axis],axis),aa,bb))
        score, aa, bb = min(options,key=lambda e:e[0])
        axis=score[-1]
        d=list(depths);d[axis]+=1;d=tuple(d)
        lo,hi=bounds[axis];mid=(lo+hi)/2
        for arr, interval in ((aa,(lo,mid)),(bb,(mid,hi))):
            b=list(bounds);b[axis]=interval
            queue.append((arr,d,tuple(b)))
        assert accepted+local+len(queue) < 1000
    assert (accepted,local,maxdepth)==expected, (kind, accepted,local,maxdepth)
    print(kind, 'degree',deg,'Bernstein leaves',accepted,'local leaves',local,'max depth',maxdepth)


def main():
    D = determinant()
    assert D.degree() == (7,3,10)
    local_lemma(D)
    # Low: c=t*u, 0<=t,u<=1. Remove a nonnegative factor t^3.
    low = D.subst(t,s,t*c).divide_monomial((3,0,0))
    # Mid, t<=c<=1, split t<=c^2 from t>=c^2 to resolve the corner.
    # x=c, u=t/c^2 (first); x=t/c, u=c/x (second).
    midA = D.subst(t**2*c,s,t).divide_monomial((5,0,0))
    midB = D.subst(t**2*c,s,t*c).divide_monomial((5,0,3))
    # High: c=1/(1-u), multiply by (1-u)^10, then u in [0,1].
    high = sum(D.coeff(2,i)*(1-c)**(10-i) for i in range(11))
    for kind,P,expected in [('low',low,(28,1,21)),('midA',midA,(1,0,0)),
                           ('midB',midB,(1,0,0)),('high',high,(19,1,18))]:
        prove_cube(P,kind,expected)
    print('PASS: 49 exact Bernstein leaves + 2 analytic local-box leaves; whole domain.')


if __name__ == '__main__':
    main()
