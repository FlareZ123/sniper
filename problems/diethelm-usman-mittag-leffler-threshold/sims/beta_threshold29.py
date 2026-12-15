#!/usr/bin/env python3
"""Deterministic MPFR coefficient bounds + exact integer Bernstein proof.

For alpha=7/5, certify a 10^-21 bracket on the largest beta admitting
negative real zeros, and uniqueness/localization at that endpoint.
Analytic series remainder and tail bound are proved in the manuscript.
Requires Python 3 and the system MPFR shared library (no mpmath).
"""
from fractions import Fraction as Q
from math import comb, lcm, factorial
from ctypes import (CDLL, Structure, POINTER, byref, c_long, c_int, c_ulong,
                    c_void_p, c_char_p, c_size_t, string_at)
from ctypes.util import find_library

LIB = CDLL(find_library('mpfr') or 'libmpfr.so.6')
PREC, SCALE = 384, 512
DOWN, UP, NEAR = 3, 2, 0

class Mpfr(Structure):
    _fields_ = [('prec', c_long), ('sign', c_int), ('exp', c_long),
                ('limbs', POINTER(c_ulong))]

P = POINTER(Mpfr)

def bind(name, args, rest):
    f = getattr(LIB, 'mpfr_' + name)
    f.argtypes, f.restype = args, rest
    return f

init = bind('init2', [P, c_long], None)
clear = bind('clear', [P], None)
set_str = bind('set_str', [P, c_char_p, c_int, c_int], c_int)
div = bind('div', [P, P, P, c_int], c_int)
gamma = bind('gamma', [P, P, c_int], c_int)
get_str = bind('get_str', [c_void_p, POINTER(c_long), c_int, c_size_t, P, c_int], c_void_p)
free_str = bind('free_str', [c_void_p], None)
version = bind('get_version', [], c_char_p)

class MP:
    def __init__(self):
        self.v = Mpfr()
        init(byref(self.v), PREC)
    def __del__(self):
        clear(byref(self.v))
    @property
    def p(self):
        return byref(self.v)
    def integer(self, n):
        assert abs(n).bit_length() < PREC
        assert set_str(self.p, str(n).encode(), 10, NEAR) == 0
        return self
    def rational(self, q, direction):
        a, b = MP().integer(q.numerator), MP().integer(q.denominator)
        div(self.p, a.p, b.p, direction)
        return self
    def fraction(self):
        e = c_long()
        ptr = get_str(None, byref(e), 2, 0, self.p, NEAR)
        assert ptr
        try:
            s = string_at(ptr).decode()
        finally:
            free_str(ptr)
        assert '@' not in s
        sign = -1 if s.startswith('-') else 1
        s = s.lstrip('-')
        assert all(x in '01' for x in s)
        shift = e.value - len(s)
        return Q(sign * int(s, 2)) * (Q(2) ** shift)

def inv_gamma_bounds(lo, hi):
    # q=alpha*k+beta>1, hence Gamma(q+1) increasing on [2,infty).
    assert Q(1) < lo <= hi
    qlo, qhi = MP().rational(lo, DOWN), MP().rational(hi, UP)
    plo, phi = MP().rational(lo+1, DOWN), MP().rational(hi+1, UP)
    assert plo.fraction() >= 2
    gl, gu = MP(), MP()
    gamma(gl.p, plo.p, DOWN)
    gamma(gu.p, phi.p, UP)
    low, high = MP(), MP()
    div(low.p, qlo.p, gu.p, DOWN)
    div(high.p, qhi.p, gl.p, UP)
    l, h = low.fraction(), high.fraction()
    assert 0 < l <= h
    a, b = l * (1 << SCALE), h * (1 << SCALE)
    return a.numerator // a.denominator, -((-b.numerator) // b.denominator)

A = Q(7, 5)
BL = Q('1.601730640568491077767')
BU = Q('1.601730640568491077768')
X0 = Q('9.5351585955191670311')
XL, XU = Q('9.53'), Q('9.54')
XTL, XTU = Q('9.5351585955191'), Q('9.5351585955193')
DEG = 51
XMAX = Q(30)


def poly(lo, hi, degree, lower):
    ans = []
    for k in range(degree+1):
        l, h = inv_gamma_bounds(A*k+lo, A*k+hi)
        ans.append((l if lower else h) if k % 2 == 0 else (-h if lower else -l))
    return ans


def eval_int(c, x):
    val = Q(0)
    for v in reversed(c):
        val = val*x+v
    return val


def bernstein(c, left, right):
    """Integer controls with a single strictly positive common multiplier."""
    n = len(c)-1
    p = lcm(left.denominator, right.denominator)
    l, r = int(left*p), int(right*p)
    w = r-l
    assert w>0
    # c((l+w*y)/p)*p**n: integer monomial coefficients.
    shifted = [sum(c[k]*comb(k,j)*l**(k-j)*w**j*p**(n-k)
                   for k in range(j,n+1)) for j in range(n+1)]
    denom = lcm(*(comb(n,j) for j in range(n+1)))
    return [sum(shifted[k]*comb(j,k)*(denom//comb(n,k))
                for k in range(j+1)) for j in range(n+1)]


def half_controls(v):
    n = len(v)-1
    left, right = [], []
    for level in range(n+1):
        left.append(v[0] << (n-level))
        right.append(v[-1] << (n-level))
        v = [v[i]+v[i+1] for i in range(len(v)-1)]
    return left, right[::-1]


def positive(c, left, right, label):
    stack = [(bernstein(c,left,right),0)]
    count, depth = 0, 0
    while stack:
        v, d = stack.pop()
        if min(v) > 0:
            count += 1
            depth = max(depth,d)
            continue
        assert v[0] > 0 and v[-1] > 0, (label, 'nonpositive endpoint', d)
        assert d < 100 and count+len(stack)<10000, (label, 'not certified')
        l, r = half_controls(v)
        stack.extend(((r,d+1),(l,d+1)))
    print(label, 'positive, leaves', count, 'max depth', depth, flush=True)
    return count, depth


def write_lean(path, u, low, high, band, upper_band):
    """The coefficient enclosures remain MPFR evidence; the independent Lean
    kernel checks the exact integer decisions using a different algorithm."""
    from pathlib import Path
    def ld(name, c):
        return 'def '+name+' : List Int := ['+',\n'.join(str(v) for v in c)+']\n'
    data='import BetaThreshold29\nset_option exponentiation.threshold 2048\nnamespace BetaThreshold29\n'
    data += ''.join(ld(name,c) for name,c in [('coeffLUpper',u),('coeffULower',low),('coeffUUpper',high),('coeffBandLower',band),('coeffBandUpper',upper_band)])
    data += r"""
set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem exact_point_certificate :
  evalScaled coeffLUpper 95351585955191670311 (10^19) * (10^23) <
      -((2: Int)^512 * (10^19)^50) ∧
  2*(2: Int)^512*(10^19)^51 <
      evalScaled coeffULower 95351585955191670311 (10^19) * (10^24) ∧
  -((2: Int)^512*(10^19)^50) <
      evalScaled (derivative coeffULower) 95351585955191670311 (10^19) * (10^23) ∧
  evalScaled (derivative coeffUUpper) 95351585955191670311 (10^19) * (10^23) <
      (2: Int)^512*(10^19)^49 ∧
  evalScaled (derivative coeffBandUpper) 95351585955191 (10^13) < 0 ∧
  0 < evalScaled (derivative coeffBandLower) 95351585955193 (10^13) := by decide

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem exact_left_certificate :
  bernPositive coeffBandLower 0 953 100 = true := by decide

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem exact_right_certificate :
  bernPositive coeffBandLower 954 3000 100 = true := by decide

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem exact_convex_certificate :
  bernPositive (derivative (derivative coeffBandLower)) 953 954 100 = true := by decide

#print axioms exact_point_certificate
#print axioms exact_left_certificate
#print axioms exact_right_certificate
#print axioms exact_convex_certificate
end BetaThreshold29
"""
    Path(path).write_text(data)


def main():
    print('MPFR',version().decode(),'prec',PREC,'scale',SCALE)
    assert Q(8,5) < BL < BU < Q(161,100) and BU-BL==Q(1,10**21)
    assert 11**7 < 30**5
    # For j=0,1,2, ratios of differentiated terms are <= 2*XMAX/q
    # at every k >= 50 (q>70); all alternating remainders have the sign
    # of their first omitted term. j=2 needs k>=2.
    assert A*50+BL > 2*XMAX
    u = poly(BL, BL, DEG-1, False)
    val = eval_int(u,X0) / (1<<SCALE)
    assert val < -Q(1,10**23)
    print('lower beta: upper E bound < -1e-23 at', X0, 'approx', float(val))
    low = poly(BU,BU,DEG,True)
    high=poly(BU,BU,DEG-1,False)
    f0=eval_int(low,X0)/(1<<SCALE)
    du0=eval_int([k*high[k] for k in range(1,len(high))],X0)/(1<<SCALE)
    dl0=eval_int([k*low[k] for k in range(1,len(low))],X0)/(1<<SCALE)
    assert f0>Q(2,10**24) and -Q(1,10**23)<dl0<=du0<Q(1,10**23)
    assert XL<X0<XU and max(X0-XL,XU-X0)<Q(1,100)
    print('upper beta: convex tangent lower f0>2e-24, |d0|<1e-23, radius<1/100')
    band = poly(BL,BU,DEG,True)
    positive(band,Q(0),XL,'uniform band: E on [0,xL]')
    positive(band,XU,XMAX,'uniform band: E on [xU,30]')
    second = [band[k]*k*(k-1) for k in range(2,len(band))]
    positive(second,XL,XU,'uniform band: E second derivative on [xL,xU]')
    upper_band=poly(BL,BU,DEG-1,False)
    d_upper=[k*upper_band[k] for k in range(1,len(upper_band))]
    d_lower=[k*band[k] for k in range(1,len(band))]
    val_l=eval_int(d_upper,XTL)/(1<<SCALE)
    val_u=eval_int(d_lower,XTU)/(1<<SCALE)
    assert val_l<0<val_u, (float(val_l),float(val_u))
    print('uniform band derivative signs at refined endpoints',float(val_l),float(val_u))
    # Exact rational constants in the analytic tail proof.
    C = Q(4,25)*Q(7,22)*Q(25,36)
    assert C==Q(7,198)
    assert Q(110,7)/640 + Q(2,3)/140 < C
    assert sum(Q(3)**k/factorial(k) for k in range(9)) > 20
    assert sum(Q(2)**k/factorial(k) for k in range(5)) == 7
    # cos(2*pi/7) > 3/5 using the first four terms of alternating Taylor
    z=Q(44,49)
    assert 1-z*z/2+z**4/24-z**6/720>Q(3,5)
    if len(__import__('sys').argv)>1:
        write_lean(__import__('sys').argv[1],u,low,high,band,upper_band)
    print('PASS: exact threshold bracket, unique double and root localization', BL, BU, XTL, XTU)

if __name__ == '__main__':
    main()
