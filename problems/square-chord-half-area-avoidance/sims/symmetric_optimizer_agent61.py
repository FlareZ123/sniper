"""Exact rational interval certificate for A61's symmetric chord optimizer.

The existence and global-optimality proof is analytic. These calculations
only certify narrow brackets for the scalar root and probability. No
floating arithmetic, numerical quadrature, or external dependencies.
"""
from fractions import Fraction as F
from math import factorial

GRID = 10**36

def floor_grid(x):
    return F((x.numerator * GRID) // x.denominator, GRID)

def ceil_grid(x):
    return -floor_grid(-x)

class Interval:
    def __init__(self, lo, hi=None):
        self.lo = F(lo)
        self.hi = F(lo if hi is None else hi)
        assert self.lo <= self.hi
    def __add__(self, other):
        other = as_i(other)
        return Interval(floor_grid(self.lo + other.lo),
                        ceil_grid(self.hi + other.hi))
    __radd__ = __add__
    def __neg__(self):
        return Interval(-self.hi, -self.lo)
    def __sub__(self, other):
        return self + (-as_i(other))
    def __rsub__(self, other):
        return as_i(other) + (-self)
    def __mul__(self, other):
        other = as_i(other)
        xs = [self.lo*other.lo, self.lo*other.hi,
              self.hi*other.lo, self.hi*other.hi]
        return Interval(floor_grid(min(xs)), ceil_grid(max(xs)))
    __rmul__ = __mul__
    def __truediv__(self, other):
        other = as_i(other)
        assert other.lo > 0
        return self * Interval(floor_grid(1/other.hi),
                               ceil_grid(1/other.lo))
    def square(self):
        if self.lo <= 0 <= self.hi:
            return Interval(0, ceil_grid(max(self.lo**2,self.hi**2)))
        return self*self
    def show(self, places=12):
        # Human-readable, outward-rounded decimal enclosure.
        scale = 10**places
        lo = self.lo.numerator * scale // self.lo.denominator
        hi = -((-self.hi.numerator * scale)//self.hi.denominator)
        def fmt(i):
            return ("-" if i<0 else "") + str(abs(i)//scale) + "." + str(abs(i)%scale).zfill(places)
        return f"[{fmt(lo)}, {fmt(hi)}]"

def as_i(x):
    return x if isinstance(x,Interval) else Interval(x)

def log_inv(a):
    # For 0<a<=1: log(1/a)=2 sum t^(2j+1)/(2j+1),
    # t=(1-a)/(1+a), positive terms. Tail bounded geometrically.
    assert 0 < a <= 1
    t = (1-a)/(1+a)
    N=140
    total=F(0)
    power=t
    for j in range(N):
        total += 2*power/(2*j+1)
        power *= t*t
    tail = 2*power / ((2*N+1)*(1-t*t))
    return Interval(floor_grid(total),ceil_grid(total+tail))

def log_inv_interval(a):
    # log(1/a) is decreasing.
    return Interval(log_inv(a.hi).lo,log_inv(a.lo).hi)

def positive_series(x, parity):
    """sum_{j>=0} x^j/(2j+parity)! for 0<=x<=4."""
    assert 0 <= x.lo <= x.hi <= 4
    N=28
    term=Interval(1)
    total=term
    for j in range(1,N):
        term = term*x/((2*j+parity-1)*(2*j+parity))
        total += term
    next_term=term*x/((2*N+parity-1)*(2*N+parity))
    # All later successive ratios <=4/((2N+1)(2N+2))<1/2.
    return Interval(total.lo,ceil_grid(total.hi+2*next_term.hi))

def scalar_eq(a, L, k):
    m=F(1,4)-k
    x=m*L.square()
    C=positive_series(x,0)
    S=m*L*positive_series(x,1)
    # Sign of k*a - mu*tanh(mu*L), multiplied by C>0.
    return k*a*C-S

def solve_k(a):
    L=log_inv(a)
    lo,hi=F(0),F(1,4)
    for _ in range(64):
        mid=(lo+hi)/2
        f=scalar_eq(a,L,mid)
        if f.hi<0:
            lo=mid
        elif f.lo>0:
            hi=mid
        else:
            raise AssertionError("precision exhausted in monotone k bisection")
    return Interval(lo,hi)

def area_prob(a,k):
    a=as_i(a);k=as_i(k)
    L=log_inv_interval(a)
    m=F(1,4)-k
    x=m*L.square()
    C=positive_series(x,0)
    J=L/2 + L*positive_series(4*x,1)/2
    I=a*J/C.square()
    A=1-a-4*k*a.square()-F(4,3)*k.square()*a.square()*a-4*k*I
    p=F(4,3)*(a/2+a.square()/4+k*a.square()*a/3+I/2)
    return A,p

def main():
    a_lo,a_hi=F(1948413297,10**10),F(1948413298,10**10)
    k_lo_a=solve_k(a_lo)
    k_hi_a=solve_k(a_hi)
    A_lo,_=area_prob(a_lo,k_lo_a)
    A_hi,_=area_prob(a_hi,k_hi_a)
    assert A_lo.lo>F(1,2)>A_hi.hi, (A_lo.show(18),A_hi.show(18))
    # k(a) decreases with a: the left side ka increases with a while
    # mu*tanh(mu*log(1/a)) decreases. Thus this encloses k at any root.
    a=Interval(a_lo,a_hi)
    k=Interval(k_hi_a.lo,k_lo_a.hi)
    _,p=area_prob(a,k)
    assert F(2228161585,10**10)<k.lo<=k.hi<F(2228161587,10**10)
    assert F(345865019,10**9)<p.lo<=p.hi<F(345865022,10**9)
    # Independent coarse rational comparisons in analytic root proof.
    assert 1-F(3,20)-F(3,20)**2-F(3,20)**3/12-2*F(3,20)>F(1,2)
    assert F(4,3)/20-F(3,2)**3/1200>F(1,20)
    assert F(160,151)**2<F(5,4)
    assert F(3,4)-F(1,20)-F(16,75)<F(1,2)
    print("A(a_lo):",A_lo.show(18)," > 1/2")
    print("A(a_hi):",A_hi.show(18)," < 1/2")
    print("a:",a.show(12))
    print("k:",k.show(12))
    print("p_sym:",p.show(12))
    print("Exact rational enclosures passed.")

if __name__=="__main__":
    main()
