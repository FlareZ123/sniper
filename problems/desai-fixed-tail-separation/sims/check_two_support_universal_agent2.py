#!/usr/bin/env python3
"""Exact certificates for the all-pairs, all-fixed-bases rate-2/3 theorem.

Uses the derivative recurrence in the preceding checker. The finite and
interval certificates use only Fraction; --symbolic additionally checks
formal rational identities with SymPy. The infinite bounds are proved in
the accompanying manuscript, not inferred from a finite length census.
"""
from fractions import Fraction as F
from itertools import combinations
from check_two_support_agent2 import kj, jets, gcd_poly
import argparse


def data(l):
    k,j=kj(l)
    _,w2,_,w4,w5=jets(l)
    return j/(2*k), -w2/(18*k)+w4/(729*k), (-10*w4+w5)/(2*k*2187)


def D(l):
    r,b,g=data(l)
    return 2187*(g-F(2,9))/r


class I:
    """Closed exact rational interval."""
    def __init__(self,l,h=None):
        self.l=F(l);self.h=F(h) if h is not None else F(l)
        assert self.l<=self.h
    @staticmethod
    def cv(x):return x if isinstance(x,I) else I(x)
    def __add__(self,x):x=I.cv(x);return I(self.l+x.l,self.h+x.h)
    __radd__=__add__
    def __neg__(self):return I(-self.h,-self.l)
    def __sub__(self,x):return self+-I.cv(x)
    def __rsub__(self,x):return I.cv(x)+-self
    def __mul__(self,x):
        x=I.cv(x);p=[a*b for a in (self.l,self.h) for b in (x.l,x.h)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(self,x):
        x=I.cv(x);assert not x.l<=0<=x.h
        return self*I(1/x.h,1/x.l)
    def __rtruediv__(self,x):return I.cv(x)/self
    def nz(self):return self.l>0 or self.h<0


def coeff(r,b,g,R,B,G):
    d=(B-b)/(R-r);h=(G-g)/(R-r);b0=b-d*r
    f=[12*d*d-8*d-12*h+41,-12*d-22,F(27)]
    E=[48*b0+6*d+31,36*d-21,-36*d-24,F(18)]
    Q=[24*b0+12*d+14,-18*d-9,18*d,F(-9)]
    return f,E,Q


def remainder_test(f,E):
    """If f and E share a root, this rational expression vanishes."""
    a,b,c=f;d,e,g,h=E # ascending coefficients
    q=(g-h*b/c)/c
    u=e-h*a/c-q*b;v=d-q*a # remainder u*t+v
    return c*v*v-b*u*v+a*u*u


def symbolic():
    import sympy as s
    l,z=s.symbols('l z')
    k=l*(s.Rational(1,2)-z)/(1+z)
    j=s.Rational(3,4)*l*l*z*((3*l+1)*z-3*l+1)/(1+z)**3
    c=[1]+[s.prod(l-q for q in range(i))*s.Rational(3,2)**i*(1+(-2)**i*z)/(s.factorial(i)*(1+z)) for i in range(1,6)]
    log=[0]
    for i in range(1,6):
        log.append(s.factor(c[i]-sum(q*log[q]*c[i-q] for q in range(1,i))/i))
    w=[s.factor(s.factorial(i)*log[i]) for i in range(1,6)]
    r=j/(2*k); b=-w[1]/(18*k)+w[3]/(729*k); D=(-10*w[3]+w[4]-972*k)/j
    r_formula=3*l*z*((3*l+1)*z-3*l+1)/(4*(1-2*z)*(1+z)**2)
    b_formula=s.Rational(1,6)+9*l*z*(l*l*(z*z-4*z+1)+2*l*(z*z-1)+(z+1)**2)/(8*(1+z)**3*(1-2*z))
    F0=(9*l**3-10*l*l+35*l-10)/(3*l-1)
    BB=162*l**3*(1-z)+l*l*(21*z*z+6*z-123)+30*l*(z+1)-5*(z+1)**2
    diff=2*l*z*BB/((3*l-1)*(1+z)**2*((3*l+1)*z-3*l+1))
    assert s.cancel(r-r_formula)==0
    assert s.cancel(b-b_formula)==0
    assert s.cancel(8*D/2187-F0-diff)==0
    assert s.cancel(F0-(3*l*l-s.Rational(7,3)*l+s.Rational(98,9)+s.Rational(8,9)/(3*l-1)))==0
    e,r,a,a4,d,d4,d5,u,u4,v,v4,a5=s.symbols('e r a a4 d d4 d5 u u4 v v4 a5')
    al=-e*e/8+e/8+r/6-s.Rational(1,12)
    beta=3*e**3/8-5*e*e/8+e-a/9+2*a4/729-2*r/3+s.Rational(1,6)
    assert s.cancel(s.rem(beta,al,e)-((r+1)*e/2-a/9+2*a4/729-r+s.Rational(1,3)))==0
    assert s.discriminant(24*al,e)==48*r-15
    p=beta/18+al*(4*a/27-s.Rational(11,18)); qb=2*a/81-d/162+d4/6561-s.Rational(5,36)
    q0=(-4*a*a/243+8*a*a4/19683-8*a*r/81+5*a/54-7*a4/2187+a5/6561+r*r/2+2*r*v/81-11*r/36-v/54+v4/6561-s.Rational(2,9)
        +e*(4*a/27+2*r*u/81+3*r/8-u/54+u4/6561+v/54-s.Rational(47,48))
        +e**2*(-5*a/54-3*r/8+u/54-v/54-s.Rational(5,96))+e**3*(a/18-u/54)-3*e**4/32)
    delta1=(-10*d4+d5)/2187+4*(u*e+v)/27-s.Rational(13,6)
    A=s.expand(p/6-al*qb);B=s.expand(al**2*delta1-al*q0+p*beta)
    ds=-d/9+2*d4/729;gs=(-10*d4+d5)/2187
    a0=s.symbols('a0'); uval=-s.Rational(9,4)-a0
    # u is not independent: a=a0+d*r and u=log(x)''-a0.
    a0=a-d*r
    B=s.expand(B.subs(u,-s.Rational(9,4)-a0))
    T,_=s.div(-B,A,e)
    assert s.expand(T.coeff(e,2)+s.Rational(9,4)*ds+s.Rational(3,4))==0
    t=s.symbols('t');rval=(3*t*t-3*t+2)/4
    w=-2*t+2*ds+s.Rational(2,3)
    Tsplit=s.Rational(9,8)*(e-t)**2*(e-w)
    Fpoly=27*t*t-(12*ds+22)*t+12*ds*ds-8*ds-12*gs+41
    assert s.expand(s.Poly(s.expand(B+A*Tsplit),e).nth(4).subs(r,rval)+Fpoly/768)==0
    b0=-a/9+2*a4/729-ds*r
    E=18*t**3-(36*ds+24)*t*t+(36*ds-21)*t+48*b0+6*ds+31
    Q=-9*t**3+18*ds*t*t-(18*ds+9)*t+24*b0+12*ds+14
    # Substitute a=a0+d*r and a4=a40+d4*r to hold the intercept fixed.
    a0,a40=s.symbols('a0 a40')
    sub={a:a0+d*r,a4:a40+d4*r}
    ep=beta.subs(e,1-t)
    assert s.expand((8*(Tsplit.subs(e,1-t)+6*ep)-E).subs(sub,simultaneous=True).subs(r,rval))==0
    assert s.expand((24*ep-Q).subs(sub,simultaneous=True).subs(r,rval))==0
    print('PASS symbolic rational derivative, quadratic remainder and split polynomial identities')


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--symbolic',action='store_true');args=ap.parse_args()
    if args.symbolic: symbolic()
    ds=[D(l) for l in range(2,9)]
    assert len(set(ds))==len(ds) and ds[-1]>max(ds[:-1])
    print('PASS seven small D values:',', '.join(map(str,ds)))
    z=F(1,256)
    assert 162*(1+z)+(21*z*z+6*z+123)/8+30*(1+z)/64+5*(1+z)**2/512<200
    assert (3-F(1,8))*(1-z)**2*(3-F(1,8)-(3+F(1,8))*z)>F(25,4)
    assert 64*(1+F(81,128))*F(8,256)<5
    assert 3+F(25,8)*z < F(25,8)
    assert 4*(1-2*z)*(1-z)**2>F(25,8)
    assert 1+4*z+z*z+F(1,4)*(1+z*z)+(1+z)**2/64<F(4,3)
    assert 8*(1-z)**3*(1-2*z)>6
    assert F(9,8)**4<2
    assert 3*F(8**2,2**8)<1
    assert 3*F(10**2,2**10)<F(5,16)
    for l in range(2,10):
        r,b,_=data(l)
        assert (r<=-1)==(l in (3,5))
        assert (r>=F(5,16))==(l in (2,4,6,8))
    print('PASS exact constants in the uniform analytic estimates')
    # Irreducible quadratic: the only possible common-root offset is -1.
    r0,b0=F(-1),F(-4,3);n=0
    for l,m in combinations(range(2,33),2):
        r,b,_=data(l);rr,bb,_=data(m)
        if not min(r,rr)<=r0<=max(r,rr):continue
        assert (b-b0)*(rr-r0)-(bb-b0)*(r-r0)!=0,(l,m)
        n+=1
    for l in (3,5):
        r,b,_=data(l)
        limit=(b-b0)*(-r0)-(F(1,6)-b0)*(r-r0)
        err=abs(b-b0)*3*F(32**2,2**32)+abs(r-r0)*2*F(32**3,2**32)
        assert abs(limit)>err
    print(f'PASS irreducible exception: {n} bracketing finite pairs and two infinite-tail margins')
    # Split quadratic: one length is 2,4,6 or 8. A common root of one auxiliary polynomial is necessary.
    n=0
    for l,m in combinations(range(2,33),2):
        p,q=data(l),data(m)
        if max(p[0],q[0])<F(5,16):continue
        f,E,Q=coeff(*p,*q)
        assert gcd_poly(f,E)==gcd_poly(f,Q)==[F(1)],(l,m)
        assert remainder_test(f,E)!=0 and remainder_test(f,Q)!=0
        n+=1
    print(f'PASS split case: {n} finite pairs, both gcds')
    # m>=32: intervals enclose every possible long length.
    N=32;R=3*F(N**2,2**N);B=2*F(N**3,2**N);G=F(3,2)*F(N**4,2**N)
    for l in (2,4,6,8):
        f,E,Q=coeff(*data(l),I(-R,R),I(F(1,6)-B,F(1,6)+B),I(F(2,9)-G,F(2,9)+G))
        es,qs=remainder_test(f,E),remainder_test(f,Q)
        assert es.l>0 and qs.l>0,l
        print(f'PASS l={l} long partner: resultant lower floors {es.l.numerator//es.l.denominator}, {qs.l.numerator//qs.l.denominator}')
    print('PASS universal two-support residual exclusion')

if __name__=='__main__':main()
