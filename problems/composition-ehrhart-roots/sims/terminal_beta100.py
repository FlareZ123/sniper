"""Exact rational inequalities for arbitrary fixed terminal blocks.

This checks the scalar integral bound in the accompanying proof, not a
finite truncation of the Ehrhart conjecture. The infinite summation and
uniform-in-size reduction are analytic.
"""
from fractions import Fraction as F

PI_LO=F(333,106)
PI_HI=F(355,113)


def log_unit(x, n=12):
    """Rigorous log bounds, 1 <= x <= 2, using the atanh series."""
    assert 1 <= x <= 2
    y=(x-1)/(x+1)
    q=y*y
    z=y
    a=F(0)
    for i in range(n):
        a+=2*z/(2*i+1)
        z*=q
    b=a+2*z/((2*n+1)*(1-q))
    return a,b


def log_bounds(x):
    assert x>0
    if x<1:
        a,b=log_bounds(1/x)
        return -b,-a
    k=0
    while x>2:
        x/=2
        k+=1
    a,b=log_unit(x)
    c,d=log_unit(F(2))
    return a+k*c,b+k*d


def sin_lo(x):
    return PI_LO*x-(PI_HI*x)**3/6


def test():
    assert log_bounds(F(8))[1]<F(21,10)
    assert log_bounds(F(1000))[1]<7
    # For 0 < w <= .001, use w log(1/w) <= .007,
    # L >= 1-w-w log(1/w), and the simplified integral bound.
    e=F(1,1000)
    l0=1-8*e
    I=8/(PI_LO-PI_HI**3*e**2/6)+2*PI_HI*(e+F(16,7)*7*e+F(8,7)*F(10,49))
    assert I < F(23,25)*2*PI_LO*l0
    # All remaining small w: exact interval arithmetic.
    # The interval endpoints are rational, the only nonrational
    # functions (log, sin, exp) are bounded by series/elementary estimates.
    count=0
    worst=F(0)
    for j in range(10,834):
        l=F(j,10000)
        h=min(F(j+1,10000),F(1,12))
        if l>=h:
            break
        D=lambda w:F(7,8)-F(21,10)*w
        log_upper=log_bounds(D(l)/(F(49,10)*l))[1]
        # L=exp(-H)>=1-H; entropy H is increasing up to 1/2.
        Llower=1+h*log_bounds(h)[0]+(1-h)*log_bounds(1-h)[0]
        assert Llower>0
        Iupper=8/(PI_LO-PI_HI**3*h*h/6)+2*PI_HI*(
            h*(1-8*l)+F(16,7)*h*log_upper+F(8,7)*(F(10,49)-l/D(l)))
        ratio=Iupper/(2*PI_LO*Llower)
        assert ratio<F(23,25),(l,h,float(ratio))
        worst=max(worst,ratio)
        count+=1
    # Larger w: Abel bound 1/sin(pi w); L is decreasing on (0,1/2].
    # L(1/8)>137/200, by exact integer powers.
    assert F(7**7,8**8)>F(137,200)**8
    for w,L in [(F(1,12),F(137,200)),(F(1,8),F(1,2))]:
        assert 1/(2*PI_LO*L*sin_lo(w))<F(23,25)
    # g_max <= (1-r/N)^(-2) / (1-3r/N).
    # N>=64r is sufficient for weighted interval-sum bound.
    assert F(23,25)*F(64,63)**2*F(64,61)<1
    print('small-w endpoint bound PASS')
    print('small-w interval bounds PASS:',count,'intervals; maximum upper bound',float(worst))
    print('large-w two-strip bound PASS')
    print('finite-size weighted interval margin PASS')

if __name__=='__main__':
    test()
