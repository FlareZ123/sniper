#!/usr/bin/env python3
"""Independent exact-integer enclosure of Mittag-Leffler series.
No external numerical library, no floating-point predicates.  The analytic
inputs are the classical enveloping Stirling expansions (Binet integral),
Gamma/digamma monotonicity on [2,infinity), and their recurrence relations.
"""
from dataclasses import dataclass
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial
from time import monotonic

P = 640
S = 1 << P


def ceildiv(x, y):
    assert y > 0
    return -((-x) // y)


@dataclass(frozen=True, slots=True)
class I:
    """Closed interval with endpoints lo/S and hi/S."""
    lo: int
    hi: int

    @staticmethod
    def of(x):
        if isinstance(x, I):
            return x
        x = Q(x)
        n = x.numerator * S
        return I(n // x.denominator, ceildiv(n, x.denominator))

    def __add__(self, other):
        other = I.of(other)
        return I(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-I.of(other))

    def __rsub__(self, other):
        return I.of(other) + (-self)

    def __mul__(self, other):
        other = I.of(other)
        z = (self.lo*other.lo, self.lo*other.hi, self.hi*other.lo, self.hi*other.hi)
        return I(min(z)//S, ceildiv(max(z), S))

    __rmul__ = __mul__

    def reciprocal(self):
        assert self.lo > 0 or self.hi < 0
        if self.hi < 0:
            return -(-self).reciprocal()
        return I(S*S//self.hi, ceildiv(S*S, self.lo))

    def __truediv__(self, other):
        return self * I.of(other).reciprocal()

    def __rtruediv__(self, other):
        return I.of(other) * self.reciprocal()

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        p, a = I.of(1), self
        while n:
            if n & 1:
                p = p*a
            n >>= 1
            if n:
                a = a*a
        return p

    def contains(self, x):
        return Q(self.lo,S) <= x <= Q(self.hi,S)

    def positive(self):
        return self.lo > 0

    def negative(self):
        return self.hi < 0

    def inside(self, l, h):
        return Q(self.lo,S) > Q(l) and Q(self.hi,S) < Q(h)

    def show(self, n=30):
        """Display enclosing decimal rationals without floating point."""
        m=10**n
        def f(k):
            sign='-' if k < 0 else ''
            k=abs(k)
            return sign+str(k//m)+'.'+str(k%m).zfill(n)
        return '['+f(self.lo*m//S)+', '+f(ceildiv(self.hi*m,S))+']'


def atan_small(x, n):
    x=I.of(x)
    assert 0 < x.lo and x.hi < S
    p=x
    x2=x*x
    v=I.of(0)
    for k in range(n):
        term=p/(2*k+1)
        v=v+term if k%2==0 else v-term
        p=p*x2
    err=(p/(2*n+1)).hi
    return v+ (I(0,err) if n%2==0 else I(-err,0))


# Machin identity, with exact alternating-series remainder.
PI=16*atan_small(Q(1,5), 110)-4*atan_small(Q(1,239), 35)
assert PI.inside(Q(314,100), Q(22,7))


def log_unit(x, n=100):
    # x in [1,2+roundoff]. Atanh series with positive geometric remainder.
    x=I.of(x)
    assert x.lo >= S and x.hi <= 2*S+2
    z=(x-1)/(x+1)
    assert z.lo >= 0 and z.hi < S
    z2=z*z
    p=z
    v=I.of(0)
    for k in range(n):
        v=v+p/(2*k+1)
        p=p*z2
    err=(p/(2*n+1)/(1-z2)).hi
    return 2*(v+I(0,err))


LOG2=log_unit(2)


def log_i(x):
    x=I.of(x)
    assert x.lo > 0
    k=x.lo.bit_length()-S.bit_length()
    if k>=0:
        m=I(x.lo//(1<<k),ceildiv(x.hi,1<<k))
    else:
        m=I(x.lo<<(-k),x.hi<<(-k))
    return log_unit(m)+k*LOG2


def exp_positive(x, n=80):
    x=I.of(x)
    assert x.lo >= 0
    k=max(0,x.hi.bit_length()-(S//2).bit_length()+1)
    z=I(x.lo//(1<<k),ceildiv(x.hi,1<<k))
    assert z.hi <= S//2
    t=v=I.of(1)
    for j in range(1,n):
        t=t*z/j
        v=v+t
    e=(t*z/n/(1-z/(n+1))).hi
    v=v+I(0,e)
    for _ in range(k):
        v=v*v
    return v


def exp_i(x):
    x=I.of(x)
    if x.lo>=0:
        return exp_positive(x)
    if x.hi<=0:
        return exp_positive(-x).reciprocal()
    return I(exp_i(I(x.lo,x.lo)).lo,exp_i(I(x.hi,x.hi)).hi)


# Bernoulli B_0=1, B_n=-sum_{j<n} C(n+1,j) B_j/(n+1).
B=[Q(1)]
for n in range(1,65):
    B.append(-sum(comb(n+1,j)*B[j] for j in range(n))/(n+1))
assert B[2]==Q(1,6) and B[4]==Q(-1,30) and B[6]==Q(1,42)
LOG2PI=log_i(2*PI)


@lru_cache(maxsize=16384)
def gamma_inv_psi(x):
    """Return intervals for 1/Gamma(x), psi(x), x an exact rational >=1."""
    x=Q(x)
    assert x>=1
    shift=max(0,ceildiv(64*x.denominator-x.numerator,x.denominator))
    y=x+shift
    iy=I.of(y)
    ly=log_i(iy)
    inv=iy.reciprocal()
    inv2=inv*inv
    power=inv
    lg=(iy-Q(1,2))*ly-iy+LOG2PI/2
    psi=ly-inv/2
    # Binet's expansion: remainder has sign of first omitted term and
    # magnitude at most that term, for positive real arguments.
    for j in range(1,33):
        a=power*Q(B[2*j],2*j*(2*j-1))
        b=power*inv*Q(-B[2*j],2*j)
        if j==32:
            lg=lg+I(min(0,a.lo),max(0,a.hi))
            psi=psi+I(min(0,b.lo),max(0,b.hi))
        else:
            lg=lg+a
            psi=psi+b
        power=power*inv2
    prod=I.of(1)
    for j in range(shift):
        q=I.of(x+j)
        prod=prod*q
        psi=psi-q.reciprocal()
    assert lg.lo>0
    return prod/exp_positive(lg), psi


def gamma_inv(x):
    return gamma_inv_psi(Q(x))[0]


def gamma_range(x,y):
    """x>=2: reciprocal Gamma decreases, digamma increases."""
    assert 2<=x<=y
    gx,px=gamma_inv_psi(Q(x))
    gy,py=gamma_inv_psi(Q(y))
    return I(gy.lo,gx.hi), I(px.lo,py.hi)


def polys(a,b,n, beta=2):
    """Bounds for E_{a,2}(-x) on a parameter interval [a,b].
    n odd: lower; n even: upper.  Monotonic reciprocal Gamma for args>=2.
    """
    c=[]
    for k in range(n+1):
        g,_=gamma_range(a*k+beta,b*k+beta)
        c.append(g if k%2==0 else -g)
    return c


def shift_bound(c,l,r, upper=False):
    """Exact rational sign bound via center-radius power basis on [l,r].
    c are integer coefficients with common positive denominator S.
    Scale by S*q^n, then compare signed powers y^j on [-1,1].
    """
    m=(l+r)/2
    h=(r-l)/2
    q=m.denominator*h.denominator
    p=m.numerator*h.denominator
    v=h.numerator*m.denominator
    n=len(c)-1
    mp=[p**k for k in range(n+1)]
    qp=[q**k for k in range(n+1)]
    hp=[v**k for k in range(n+1)]
    cq=[c[k]*qp[n-k] for k in range(n+1)]
    d=0
    for j in range(n+1):
        bj=hp[j]*sum(cq[k]*comb(k,j)*mp[k-j] for k in range(j,n+1))
        if j==0:
            d=bj
        elif j%2:
            d += abs(bj) if upper else -abs(bj)
        elif upper:
            d += max(0,bj)
        else:
            d += min(0,bj)
    return d, S*qp[n]


def positive_cover(coeff,l,r,maxdepth=65, margin=Q(0)):
    """Prove positivity over all x, not sampled points. Return leaves/depth."""
    c=[z.lo for z in coeff]
    todo=[(Q(l),Q(r),0)]
    leaves=0; depth=0
    while todo:
        l,r,d=todo.pop()
        v,q=shift_bound(c,l,r)
        if v*margin.denominator > margin.numerator*q:
            leaves+=1; depth=max(depth,d); continue
        # If center polynomial itself is nonpositive then this lower
        # coefficient vector cannot prove the whole parameter rectangle.
        m=(l+r)/2
        mid=0
        for i,z in enumerate(reversed(c)):
            mid=mid*m+z
        if mid<=margin*S or d>=maxdepth:
            return None
        todo.append((l,m,d+1)); todo.append((m,r,d+1))
    return leaves,depth


def point_poly(c,x):
    v=I.of(0)
    for a in reversed(c):
        v=v*x+a
    return v


def check_tail_ratio(a,x,n):
    # Gamma(y+a)>=Gamma(y+1)=y Gamma(y) for y>=2, a>=1.
    # Alternating remainder is signed once all omitted terms decrease.
    assert a>=1 and x < a*(n+1)+2


def cos_i(x,n=45):
    # Taylor with absolute Lagrange remainder, valid on positive real intervals.
    v=t=I.of(1)
    x2=x*x
    for k in range(1,n):
        t=t*x2/((2*k-1)*(2*k))
        v=v+t if k%2==0 else v-t
    err=(t*x2/((2*n-1)*(2*n))).hi
    return v+I(-err,err)


def log_range(x):
    return I(log_i(I(x.lo,x.lo)).lo,log_i(I(x.hi,x.hi)).hi)


def certify_c8():
    a=Q('1.5991152063230130193'); b=Q('1.5991152063230130194')
    x=Q('14.00869902555538')
    n=49
    check_tail_ratio(a,32,n)
    cover=positive_cover(polys(a,a,n),0,32,margin=Q(1,10**20))
    print('C8 lower global [0,32]',cover,flush=True)
    assert cover is not None
    u=point_poly(polys(b,b,n+1),x)
    print('C8 upper witness',u.show(26),flush=True)
    assert u.hi*10**20 < -S
    return a,b


def certify_c10():
    a=Q(8,5); b=Q(9,5); n=49
    check_tail_ratio(a,32,n)
    assert positive_cover(polys(a,a,n),0,11,margin=Q(1,1000)) is not None
    assert point_poly(polys(a,a,n+1),14).hi*10000 < -S
    assert point_poly(polys(b,b,n+1),Q(49,5)).hi*100 < -S
    print('C10 three point/interval witnesses PASS',flush=True)
    lo=Q(1599,1000)
    todo=[(lo,b,0)]; leaves=0; xleaves=0; maxdepth=0
    while todo:
        l,r,d=todo.pop()
        p=polys(l,r,31)
        z=positive_cover(p,0,Q(47,5),maxdepth=18,margin=Q(1,10000))
        if z is not None:
            leaves+=1; xleaves+=z[0]; maxdepth=max(maxdepth,d)
            continue
        assert d<20
        m=(l+r)/2
        todo.extend([(l,m,d+1),(m,r,d+1)])
    print('C10 uniform lower',leaves,'parameter cells,',xleaves,'x cells, parameter depth',maxdepth,flush=True)
    # Bound L over the whole rectangle by direct interval evaluation, not
    # the original proof's rational power comparison.
    todo=[(lo,b,0)]; leaves=0
    while todo:
        l,r,d=todo.pop()
        aa=I(I.of(l).lo,I.of(r).hi)
        theta=PI/aa
        s=cos_i(theta-PI/2)
        if s.positive():
            v=exp_i(aa*log_range((theta+PI/2)/s))
            if v.hi*10 < 89*S:
                leaves+=1; continue
        assert d<20
        m=(l+r)/2
        todo.extend([(l,m,d+1),(m,r,d+1)])
    print('C10 uniform L < 8.9',leaves,'cells',flush=True)
    print('PASS: independent integer interval replay',flush=True)


def certify_saddle(a,b):
    # Localize the threshold root using positivity outside a small box.
    n=49
    l=Q('14.00869'); r=Q('14.00871')
    p=polys(a,b,n)
    for x,y in [(0,l),(r,32)]:
        z=positive_cover(p,x,y)
        assert z is not None
        print('saddle localization',x,y,z,flush=True)
    x=I(I.of(l).lo,I.of(r).hi)
    aa=I(I.of(a).lo,I.of(b).hi)
    ca=[]; cxx=[]
    for k in range(n+1):
        g,psi=gamma_range(a*k+2,b*k+2)
        g=g if k%2==0 else -g
        ca.append(-k*psi*g)
        if k>=2: cxx.append(k*(k-1)*g)
    fa=point_poly(ca,x); fxx=point_poly(cxx,x)
    # First omitted absolute derivative term, with ratio at most 1/2.
    # psi(y)<=y follows from Jensen for Gamma(y) density.
    k=n+1
    assert 2*Q(k+1,k)**2*32 < a*k+2
    g=gamma_inv(a*k+2)
    err_a=(2*k*(b*k+2)*I.of(r)**k*g).hi
    err_xx=(2*k*(k-1)*I.of(r)**(k-2)*g).hi
    fa=fa+I(-err_a,err_a); fxx=fxx+I(-err_xx,err_xx)
    assert fa.negative() and fxx.positive()
    t=exp_i(log_range(x)/aa)
    c2=exp_i(2*(1/aa-1)*log_range(x))*(-2*fa/fxx)/(aa*aa)
    print('saddle t_c',t.show(12),'F_a',fa.show(12),'F_xx',fxx.show(12),'coefficient squared',c2.show(12),flush=True)
    assert c2.inside(Q(47,10)**2,Q(49,10)**2)
    print('PASS: nondegenerate saddle, 4.7 < square-root coefficient < 4.9',flush=True)


if __name__=='__main__':
    a,b=certify_c8()
    certify_c10()
    certify_saddle(a,b)
