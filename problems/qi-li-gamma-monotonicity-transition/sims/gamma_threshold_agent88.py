#!/usr/bin/env python3
"""Independent exact rational enclosure of the unique Qi--Li contact.
All interval endpoints are on a dyadic 2^-110 grid. No floating point,
external libraries, or search over unbounded x or parameter ranges.
The global uniqueness and compact localization are proved analytically in
all-parameter-critical-points-agent88.md.
"""
from fractions import Fraction as F

S = 2**110


def floor_grid(q):
    return F(q.numerator * S // q.denominator, S)


def ceil_grid(q):
    return -floor_grid(-q)


class B:
    def __init__(self, lo, hi=None):
        self.lo = floor_grid(F(lo))
        self.hi = ceil_grid(F(lo if hi is None else hi))
        assert self.lo <= self.hi

    @staticmethod
    def box(x):
        return x if isinstance(x, B) else B(x)

    def __add__(self, other):
        b = self.box(other)
        return B(self.lo + b.lo, self.hi + b.hi)

    __radd__ = __add__

    def __neg__(self):
        return B(-self.hi, -self.lo)

    def __sub__(self, b):
        return self + (-self.box(b))

    def __rsub__(self, b):
        return self.box(b) - self

    def __mul__(self, other):
        b = self.box(other)
        t = [a*c for a in (self.lo, self.hi) for c in (b.lo, b.hi)]
        return B(min(t), max(t))

    __rmul__ = __mul__

    def inv(self):
        assert self.lo*self.hi > 0
        return B(1/self.hi, 1/self.lo)

    def __truediv__(self, b):
        return self * self.box(b).inv()

    def __rtruediv__(self, b):
        return self.box(b) * self.inv()

    def __pow__(self, n):
        assert n >= 0
        out = B(1)
        for _ in range(n):
            out *= self
        return out

    def show(self):
        # Display outward-rounded decimal bounds, without float conversion.
        Q = 10**18
        a = self.lo.numerator*Q//self.lo.denominator
        b = -((-self.hi.numerator*Q)//self.hi.denominator)
        return f'[{a}, {b}]*10^-18'


def atanh_log(u):
    assert 0 <= u <= F(1,3)
    t = sum(2*u**(2*j+1)/(2*j+1) for j in range(40))
    err = 2*u**81/(81*(1-u*u))
    return B(t,t+err)


LOG2 = atanh_log(F(1,3))


def point_log(q):
    assert q > 0
    k = 0
    while q >= 2:
        q /= 2
        k += 1
    while q < 1:
        q *= 2
        k -= 1
    return k*LOG2 + atanh_log((q-1)/(q+1))


def log(x):
    return B(point_log(x.lo).lo, point_log(x.hi).hi)


def arctan_inv(n):
    terms = [F((-1)**j, (2*j+1)*n**(2*j+1)) for j in range(32)]
    q = sum(terms)
    return B(q,q+F(1,65*n**65))


PI = 16*arctan_inv(5)-4*arctan_inv(239)
C = log(2*PI)/2


def gamma_point(x):
    # Binet expansion: first two Bernoulli terms, differentiated twice.
    # Use recurrence backwards by 64 so the remainder is tiny.
    z = B(x+64)
    L = (z-F(1,2))*log(z)-z+C+1/(12*z)-1/(360*z**3)
    P = log(z)-1/(2*z)-1/(12*z**2)+1/(120*z**4)
    T = 1/z+1/(2*z**2)+1/(6*z**3)-1/(30*z**5)
    L += B(0,(1/(1260*z**5)).hi)
    P += B(-(1/(252*z**6)).hi,0)
    T += B(0,(1/(42*z**7)).hi)
    prod = F(1)
    for i in range(64):
        u = x+i
        prod *= u
        P -= F(1)/u
        T += F(1)/u**2
    L -= log(B(prod))
    return L,P,T


def gamma_box(x):
    assert x.lo >= 2
    a,b = gamma_point(x.lo),gamma_point(x.hi)
    return B(a[0].lo,b[0].hi),B(a[1].lo,b[1].hi),B(b[2].lo,a[2].hi)


def G(x,t):
    L,P,T = gamma_box(x)
    A = x*x+t
    B0 = x+t
    D = log(A/B0)
    D1 = 2*x/A-1/B0
    D2 = 2*(t-x*x)/A**2+1/B0**2
    return P*D-L*D1,T*D-L*D2


def positive(x,label):
    print(label,x.show())
    assert x.lo>0


def negative(x,label):
    print(label,x.show())
    assert x.hi<0


def main():
    l,r = F('8.8913'),F('8.8915')
    lo,hi = F('212.4373248'),F('212.4373251')
    for name,x in [('left',l),('right',r)]:
        positive(G(B(x),B(lo))[0],f'G({name},parameter-lo)')
        negative(G(B(x),B(hi))[0],f'G({name},parameter-hi)')
    negative(G(B(l),B(lo,hi))[1],'G_x(left,parameter-box)')
    positive(G(B(r),B(lo,hi))[1],'G_x(right,parameter-box)')
    # G_t is negative at all zeros. Thus the endpoints bracket the unique
    # minimum of Theta by the analytic result. Prove a lower threshold bound
    # on the entire localized x interval with a centered mean-value bound.
    m=(l+r)/2
    low,high=F('212.4373'),F('212.4374')
    y=G(B(m),B(low))[0]+G(B(l,r),B(low))[1]*B(l-m,r-m)
    positive(y,'G(entire localized x-box,212.4373)')
    negative(G(B(m),B(high))[0],'G(midpoint,212.4374)')
    print('PASS: 8.8913 < x_* < 8.8915; 212.4373 < tau_* < 212.4374')


if __name__ == '__main__':
    main()
