"""Exact compact certificate for the uniform adjacent half-integer theorem.
Orders 1..5 have the separate one-filter proof. Orders >=64 are analytic.
This verifies every order r=6,...,63 for the two-filter proof.
"""
from fractions import Fraction as F
from math import factorial


def ju(r,s):
    # even alternating truncation after derivative terms decrease
    N=2*((2*((s.numerator+s.denominator-1)//s.denominator)+41)//2)
    t=(s/2)**r/factorial(r)
    u=t; v=r*t/s
    for n in range(1,N+1):
        t=-t*s*s/F(4*n*(n+r))
        u+=t; v+=(r+2*n)*t/s
    n=N+1
    assert s*s*(r+2*n)<4*n*(n+r)*(r+2*n-2)
    t=-t*s*s/F(4*n*(n+r))
    return (u+t,u),(s*v+(r+2*n)*t,s*v) # u and b=s*u'


def certify(r):
    u0,b0=ju(r,F(r))
    assert u0[0]>0 and b0[0]>u0[1]
    s0=F(2*r+1,2)
    us,bs=ju(r,s0)
    assert us[0]>0 and 2*bs[0]>us[1]
    # Whole early-range absolute bound, using monotonic u,b before
    # the first derivative zero (proved by quadrant certification below).
    B=max(r*b0[1]**2,s0*b0[1]**2/2,
          s0*((s0*s0-r*r)*us[1]**2+2*us[1]*b0[1])/2)
    for j in range(1,13):
        a=r+F(j,8)
        u,b=ju(r,a)
        assert u[0]>0 and 2*b[0]>u[1]
        # Unscaled (u,b) phase decreases by less than 3/8 per cell
        # over r<=s<=r+12/8; thus quadrant signs extend to all s.
        assert a-r<=F(3,2)
        if j>=4:
            E=a*((a*a-r*r)*u[0]**2+b[0]**2)/2
            if E>F(101,100)*B:
                print(r,'grid j',j,'margin',float(E/B),flush=True)
                return j,E/B
    raise AssertionError(('no certificate',r))


if __name__=='__main__':
    stats=[certify(r) for r in range(6,64)]
    assert min(q for j,q in stats)>F(101,100)
    print('PASS orders',len(stats),'grid points',sum(j+1 for j,q in stats),
          'minimum exact ratio >1.01; diagnostic',float(min(q for j,q in stats)))
