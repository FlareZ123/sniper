#!/usr/bin/env python3
"""Independent outward-MPFR certificate for the 2024 C1/C3 positivity endpoints.
No external Python libraries, no floating-point predicates.  Requires libmpfr.so.6.
Analytic reduction: even 24-term alternating truncation is a lower bound;
midpoint value + interval derivative times interval displacement encloses Q.
"""
import ctypes as C
from fractions import Fraction
from functools import total_ordering
import sys

P = 192
DOWN, UP = 3, 2  # MPFR_RNDD, MPFR_RNDU
lib = C.CDLL('libmpfr.so.6')

class Raw(C.Structure):
    _fields_ = [('prec', C.c_long), ('sign', C.c_int),
                ('exp', C.c_long), ('limbs', C.c_void_p)]
Ptr = C.POINTER(Raw)

def bind(name, args, restype=C.c_int):
    f = getattr(lib, 'mpfr_' + name)
    f.argtypes, f.restype = args, restype
    return f

init = bind('init2', [Ptr, C.c_long], None)
clear = bind('clear', [Ptr], None)
setsi = bind('set_si', [Ptr, C.c_long, C.c_int])
setstr = bind('set_str', [Ptr, C.c_char_p, C.c_int, C.c_int])
cmp = bind('cmp', [Ptr, Ptr])
getd = bind('get_d', [Ptr, C.c_int], C.c_double)
binary = {n: bind(n, [Ptr, Ptr, Ptr, C.c_int])
          for n in ('add', 'sub', 'mul', 'div')}
unary = {n: bind(n, [Ptr, Ptr, C.c_int])
         for n in ('log', 'exp', 'gamma', 'digamma', 'neg')}
const = {n: bind('const_'+n, [Ptr, C.c_int]) for n in ('pi', 'euler')}

@total_ordering
class M:
    def __init__(self, value=None, rnd=DOWN):
        self.x = Raw()
        init(C.byref(self.x), P)
        if value is not None:
            if not isinstance(value, int):
                raise TypeError('only exact integers')
            if -(1<<62) < value < (1<<62):
                setsi(C.byref(self.x), value, rnd)
            else:
                if setstr(C.byref(self.x), str(value).encode(), 10, rnd):
                    raise ValueError('bad integer')
    def __del__(self):
        clear(C.byref(self.x))
    def __eq__(self, other):
        return cmp(C.byref(self.x), C.byref(other.x)) == 0
    def __lt__(self, other):
        return cmp(C.byref(self.x), C.byref(other.x)) < 0
    def bin(self, op, other, rnd):
        z = M()
        binary[op](C.byref(z.x), C.byref(self.x), C.byref(other.x), rnd)
        return z
    def un(self, op, rnd):
        z = M()
        unary[op](C.byref(z.x), C.byref(self.x), rnd)
        return z
    def approx(self, rnd=DOWN):  # diagnostics only
        return getd(C.byref(self.x), rnd)

ZERO, ONE, TWO = M(0), M(1), M(2)

class I:
    def __init__(self, l, h=None):
        if isinstance(l, M):
            self.l, self.h = l, l if h is None else h
        else:
            f = Fraction(l)
            nl, nh = M(f.numerator, DOWN), M(f.numerator, UP)
            dl, dh = M(f.denominator, DOWN), M(f.denominator, UP)
            # Inputs here are small exact integers; keep general signed rule.
            self.l = nl.bin('div', dh if f >= 0 else dl, DOWN)
            self.h = nh.bin('div', dl if f >= 0 else dh, UP)
            assert self.l <= self.h
    @staticmethod
    def coerce(x):
        return x if isinstance(x, I) else I(x)
    def __add__(self, other):
        b = I.coerce(other)
        return I(self.l.bin('add', b.l, DOWN), self.h.bin('add', b.h, UP))
    __radd__ = __add__
    def __neg__(self):
        return I(self.h.un('neg', DOWN), self.l.un('neg', UP))
    def __sub__(self, other):
        return self + (-I.coerce(other))
    def __rsub__(self, other):
        return I.coerce(other) + (-self)
    def __mul__(self, other):
        b = I.coerce(other)
        pairs = [(self.l,b.l),(self.l,b.h),(self.h,b.l),(self.h,b.h)]
        if self.l >= ZERO and b.l >= ZERO:
            return I(self.l.bin('mul', b.l, DOWN), self.h.bin('mul', b.h, UP))
        return I(min(x.bin('mul',y,DOWN) for x,y in pairs),
                 max(x.bin('mul',y,UP) for x,y in pairs))
    __rmul__ = __mul__
    def __truediv__(self, other):
        b = I.coerce(other)
        if b.l <= ZERO:
            raise ValueError('denominator not strictly positive')
        return self * I(ONE.bin('div',b.h,DOWN), ONE.bin('div',b.l,UP))
    def monotone(self, op):
        return I(self.l.un(op,DOWN),self.h.un(op,UP))
    def exp(self): return self.monotone('exp')
    def log(self):
        assert self.l > ZERO
        return self.monotone('log')
    def digamma(self):
        assert self.l > ZERO
        return self.monotone('digamma')
    def rgamma(self):
        # Gamma is increasing on [2,infinity); recurrence handles [1,2].
        assert self.l >= ONE
        if self.l >= TWO:
            return I(1)/self.monotone('gamma')
        return self/(self+1).monotone('gamma')
    def show(self): return self.l.approx(), self.h.approx(UP)

def const_interval(n):
    l,h=M(),M()
    const[n](C.byref(l.x), DOWN); const[n](C.byref(h.x),UP)
    return I(l,h)

# Exact rational intervals for t = T, alpha = [l,r].
def polynomial(a, logT, d, b, derivative):
    total=I(0)
    for k in range(24):
        y = (k+d)*a+b
        g = (k*a*logT).exp()*y.rgamma()
        if derivative:
            g = g*(k*logT-(k+d)*y.digamma())
        total = total + (-g if k%2 else g)
    return total

def certify(T,d,b):
    logT=I(T).log()
    stack=[(Fraction(1),Fraction(2),0)]
    count=0; maxdepth=0; worst=None
    while stack:
        l,r,depth=stack.pop(); m=(l+r)/2; h=(r-l)/2
        cell=I(I(l).l,I(r).h)
        value=polynomial(I(m),logT,d,b,False)
        deriv=polynomial(cell,logT,d,b,True)
        disp=I(I(-h).l,I(h).h)
        lower=(value+disp*deriv).l
        if lower > ZERO:
            count+=1; maxdepth=max(maxdepth,depth)
            worst=lower if worst is None else min(worst,lower)
        else:
            if depth>=24:
                raise AssertionError(('unresolved',l,r,value.show(),deriv.show()))
            stack.extend(((m,r,depth+1),(l,m,depth+1)))
    # The binary recursion covers [1,2] exactly; no sampled-only acceptance.
    print(f'T={T}, d={d}, b={b}: PASS {count} cells, depth {maxdepth}; '
          f'minimum lower bound >= {worst.approx():.12g}',flush=True)


def slope_c2():
    # C2 = (pi*Ci(pi)+Si(pi))/2, from harmonic-number series.
    # Ci(pi)=Euler+log(pi)+sum (-1)^k pi^(2k)/(2k*(2k)!).
    # Si(pi)=sum (-1)^k pi^(2k+1)/((2k+1)*(2k+1)!).
    # 16 terms, then alternating next-term absolute errors.
    import math
    pi=const_interval('pi'); euler=const_interval('euler')
    ci=euler+pi.log(); si=I(0); p2=pi*pi
    power=I(1)
    for k in range(17):
        if k:
            power=power*p2
            term=power/(2*k*math.factorial(2*k))
            ci=ci+(-term if k%2 else term)
        term=power*pi/((2*k+1)*math.factorial(2*k+1))
        si=si+(-term if k%2 else term)
    # Both k=17 terms are negative, remaining magnitudes decreasing.
    power=power*p2; k=17
    ci=I((ci-power/(2*k*math.factorial(2*k))).l,ci.h)
    si=I((si-power*pi/((2*k+1)*math.factorial(2*k+1))).l,si.h)
    c=(pi*ci+si)/2
    assert c.l > ONE
    # also give an exact decimal enclosure, verified by MPFR comparisons
    assert c.l>I(Fraction(1041685,1000000)).h
    assert c.h<I(Fraction(1041686,1000000)).l
    print('C2 slope PASS: 1.041685 < C2 < 1.041686',flush=True)

if __name__=='__main__':
    slope_c2()
    if '--slope-only' not in sys.argv:
        certify(Fraction(293785,100000),1,0)
        certify(Fraction(1559,1000),0,1)
