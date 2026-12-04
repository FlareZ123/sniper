#!/usr/bin/env python3
"""Exact decision for complex rational lifts with positive commensurate rational rates.

Uses rational polynomial arithmetic (SymPy), certified exponential intervals,
recursive critical-point isolation, and the Wronskian criterion in the paper.
No floating point or unproved sign oracle. The algebraic-coefficient extension
is proved in the manuscript; this implementation is for rational coefficients.
"""
from dataclasses import dataclass
from functools import cmp_to_key
from fractions import Fraction as F
import sympy as sp

x, y, s = sp.symbols('x y s')


def frac(v):
    v = sp.Rational(v)
    return F(int(v.p), int(v.q))


def rat(v):
    return sp.Rational(v.numerator, v.denominator)


def poly(p):
    return sp.Poly(p, x, y, domain=sp.QQ)


def sign(v):
    return int(v > 0) - int(v < 0)


def exp_neg_bounds(t, n):
    """For rational t>=0, enclose e^(-t) with exact fractions.

    Geometric bound on the positive Taylor tail for e^t, then invert.
    Divide argument by a power of two first to keep its Taylor ratio <=1/2.
    """
    assert t >= 0 and n >= 2
    if not t:
        return F(1), F(1)
    halvings = 0
    while t > 1:
        t /= 2
        halvings += 1
    total = term = F(1)
    for k in range(1, n + 1):
        term *= t / k
        total += term
    first = term * t / (n + 1)
    tail = first / (1 - t / (n + 2))
    lo, hi = 1 / (total + tail), 1 / total
    # Round outwards to keep fraction size linear in precision, not in t.
    den = 1 << (4 * n + halvings + 8)
    def down(q): return F((q.numerator * den) // q.denominator, den)
    def up(q): return -down(-q)
    lo, hi = down(lo), up(hi)
    for _ in range(halvings):
        lo, hi = down(lo * lo), up(hi * hi)
    return lo, hi


def bound(p, lo, hi, g, n):
    """Interval enclosure of p(x,exp(-g*x)) on [lo,hi] subset [0,infty)."""
    assert 0 <= lo <= hi
    yl = exp_neg_bounds(g * hi, n)[0]
    yh = exp_neg_bounds(g * lo, n)[1]
    a = b = F(0)
    for (i, j), c0 in p.terms():
        c = frac(c0)
        ql = lo ** i * yl ** j
        qh = hi ** i * yh ** j
        if c >= 0:
            a += c * ql
            b += c * qh
        else:
            a += c * qh
            b += c * ql
    return a, b


def point_sign(p, q, g):
    if q == 0:
        return sign(frac(p.eval({x: 0, y: 1})))
    # Lindemann: exp(-g*q) is transcendental for rational q>0.
    # A rational-coefficient polynomial vanishes there iff the specialized
    # polynomial in y is identically zero.
    if sp.Poly(p.as_expr().subs(x, rat(q)), y).is_zero:
        return 0
    n = 4
    while True:
        a, b = bound(p, q, q, g, n)
        if a > 0:
            return 1
        if b < 0:
            return -1
        n *= 2


@dataclass
class Root:
    p: object
    g: F
    lo: F
    hi: F
    slo: int = 0
    shi: int = 0

    def __post_init__(self):
        if self.lo != self.hi:
            if not self.slo:
                self.slo = point_sign(self.p, self.lo, self.g)
            if not self.shi:
                self.shi = point_sign(self.p, self.hi, self.g)
            assert self.slo * self.shi == -1, (self.p, self.lo, self.hi)

    def refine(self):
        if self.lo == self.hi:
            return
        m = (self.lo + self.hi) / 2
        sm = point_sign(self.p, m, self.g)
        if not sm:
            self.lo = self.hi = m
            self.slo = self.shi = 0
        elif sm == self.slo:
            self.lo, self.slo = m, sm
        else:
            assert sm == self.shi
            self.hi, self.shi = m, sm


def root_compare(a, b):
    if a is b:
        return 0
    while True:
        if a.hi < b.lo:
            return -1
        if b.hi < a.lo:
            return 1
        # All calls compare distinct roots (proved by the resultant lemma).
        a.refine()
        b.refine()


def sign_at_root(p, r, g):
    """Requires p not zero at r (guaranteed for an irreducible U and U')."""
    n = 4
    while True:
        if r.lo == r.hi:
            v = point_sign(p, r.lo, g)
            assert v
            return v
        a, b = bound(p, r.lo, r.hi, g, n)
        if a > 0:
            return 1
        if b < 0:
            return -1
        # Refine the geometric interval and exponential interval together.
        for _ in range(4):
            r.refine()
        n += 4


def derivative(p, g):
    return poly(sp.diff(p.as_expr(), x) - rat(g) * y * sp.diff(p.as_expr(), y))


def tail_sign(p):
    u0 = sp.Poly(p.as_expr().subs(y, 0), x)
    assert not u0.is_zero
    return sign(frac(u0.LC()))


def measure(p):
    """Lexicographic descent for a non-y-divisible nonconstant factor."""
    return p.degree(y), sp.Poly(p.as_expr().subs(y, 0), x).degree()


def roots(p, g, parent=None):
    """All distinct positive roots, disjoint rational intervals, refinable."""
    p = poly(p)
    assert not p.is_zero
    out = []
    for u, mult in p.factor_list()[1]:
        if u.as_expr() == y:
            continue
        if parent is not None:
            assert measure(u) < parent, (u, measure(u), parent)
        out.extend(irreducible_roots(u, g))
    out.sort(key=cmp_to_key(root_compare))
    return out


def irreducible_roots(u, g):
    if u.degree(y) == 0:
        p = sp.Poly(u.as_expr(), x, domain=sp.QQ)
        out = []
        # For irreducible univariate p, all roots are simple.
        for (a0, b0), m in p.intervals(inf=0, eps=sp.Rational(1, 16)):
            assert m == 1
            a, b = frac(a0), frac(b0)
            if b <= 0:
                continue
            if a == b:
                assert a > 0
                out.append(Root(u, g, a, b))
            else:
                out.append(Root(u, g, a, b))
        return out
    q = derivative(u, g)
    assert not q.is_zero
    crit = roots(q, g, parent=measure(u))
    # U and its derivative have no common positive zero by irreducibility,
    # polynomial resultant, and Lindemann-Weierstrass.
    signs = [point_sign(u, F(0), g)] + [sign_at_root(u, r, g) for r in crit] + [tail_sign(u)]
    out = []
    for j in range(len(signs)-1):
        sl, sr = signs[j:j+2]
        if sl * sr != -1:
            continue
        if j == 0:
            a = F(0)
        else:
            left = crit[j-1]
            while point_sign(u, left.hi, g) != sl:
                left.refine()
            a = left.hi
        if j == len(crit):
            b = max(a + 1, F(1))
            while point_sign(u, b, g) != sr:
                b = 2 * b + 1
        else:
            right = crit[j]
            while point_sign(u, right.lo, g) != sr:
                right.refine()
            b = right.lo
        # Refine adjacent critical intervals until the bracket lies in the
        # monotone interval (its endpoints can equal rational critical points).
        while a >= b:
            if j > 0:
                left.refine()
                a = left.hi
            if j < len(crit):
                right.refine()
                b = right.lo
        assert point_sign(u, a, g) == sl and point_sign(u, b, g) == sr
        out.append(Root(u, g, a, b, sl, sr))
    return out


def positivity(p, g):
    """Return (weak_nonnegative, strictly_positive, roots) on x>0."""
    p, g = poly(p), F(g)
    assert g > 0
    if p.is_zero:
        return True, False, []
    rr = roots(p, g)
    if not rr:
        good = point_sign(p, F(1), g) > 0
        return good, good, []
    while rr[0].lo == 0:
        rr[0].refine()
    for a, b in zip(rr, rr[1:]):
        assert root_compare(a, b) == -1
    samples = [rr[0].lo / 2] + [(a.hi + b.lo)/2 for a, b in zip(rr, rr[1:])] + [rr[-1].hi + 1]
    good = all(point_sign(p, z, g) > 0 for z in samples)
    return good, False, rr


def wronskians(f, g, d):
    q = [poly(f)]
    for _ in range(2*d-2):
        q.append(derivative(q[-1], F(g)))
    for k in range(1, d+1):
        yield poly(sp.Matrix(k, k, lambda i,j: (-1)**j*q[i+j].as_expr()).det(method='domain-ge'))


def rational_cutoff(L, g=F(1)):
    """For rational L with rational rates commensurate with g, exact D_C.

    Raises ValueError for input outside supported class or not a scalar LT.
    Returns sp.oo for all dimensions.
    """
    g = F(g)
    assert g > 0
    L = sp.cancel(L)
    num, den = (sp.Poly(p, s, domain=sp.QQ) for p in sp.fraction(L))
    if den.eval(0) == 0 or num.eval(0) != den.eval(0):
        raise ValueError('not normalized')
    R, n = den.degree(), num.degree()
    P = R-n
    if P < 0:
        raise ValueError('unbounded')
    if R == 0:
        return sp.oo
    f = 0
    for p, m in den.factor_list()[1]:
        if p.degree() != 1:
            raise ValueError('nonrational or nonreal pole')
        rate = frac(p.nth(0)/p.nth(1))
        k = rate/g
        if rate <= 0 or k.denominator != 1:
            raise ValueError('nonpositive or incommensurate rate')
        h = sp.cancel((s+rat(rate))**m * L)
        for j in range(1,m+1):
            c = sp.diff(h,s,m-j).subs(s,-rat(rate))/sp.factorial(m-j)
            f += c*x**(j-1)*y**int(k)/sp.factorial(j-1)
    if P == 0 and num.LC()/den.LC() < 0:
        raise ValueError('negative atom')
    good, strict, _ = positivity(f,g)
    if not good:
        raise ValueError('negative density')
    if P == 0:
        return 1
    if n == 0:
        return sp.oo
    for k, w in enumerate(wronskians(f,g,P+1),1):
        good, strict, _ = positivity(w,g)
        if not good:
            return k-1
        if not strict:
            return k
    return P+1


def normalized(L):
    return sp.cancel(L/L.subs(s,0))


def self_test():
    cases = [
        (x*y-sp.Rational(1,4),2,False,False),
        (x*y-sp.Rational(1,2),0,False,False),
        ((x-1)**2+(y-sp.Rational(1,2))**2,0,True,True),
        (x-y,1,False,False),
        (y*(x-1)**2*(y-sp.Rational(1,2))**2,2,True,False),
        (1-y,0,True,True),
        (x*(x-2),1,False,False),
        ((x*x-2)**2*(y-sp.Rational(1,2))**2,2,True,False),
        (x*y*(x*y-sp.Rational(1,4))**2,2,True,False),
    ]
    for p, nr, weak, strict in cases:
        w,t,rr = positivity(p, F(1))
        assert (len(rr),w,t) == (nr,weak,strict), (p,len(rr),w,t)
        print('SIGN PASS',p, 'roots=',len(rr),'weak=',w,'strict=',t)
    for z1,z2,D in [(sp.Rational(15,4),sp.Rational(19,5),2),(sp.Rational(21,10),sp.Rational(11,5),1)]:
        L=normalized((s+z1)*(s+z2)/((s+1)*(s+2)*(s+4)))
        assert rational_cutoff(L)==D
        print('CUTOFF PASS',L,D)
    # Repeated pole: adding a slow exponential to a sharp D=2 example.
    L=normalized((s+sp.Rational(15,4))*(s+sp.Rational(19,5))/((s+1)**2*(s+2)*(s+4)))
    D=rational_cutoff(L)
    print('REPEATED POLE',L,D)
    assert D==3
    assert rational_cutoff(1/(s+1)**4)==sp.oo
    assert rational_cutoff((s+2)/(2*(s+1)))==1
    print('ALL EXACT TESTS PASS')

if __name__ == '__main__':
    self_test()
