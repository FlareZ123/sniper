#!/usr/bin/env python3
"""Exact certificates removing the sparse-extra D=0 branch for all pairs.

All finite and interval tests are rational/integer arithmetic. No search over
collision masses. Optional --symbolic checks the compact polynomial identities.
"""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import gcd,lcm,isqrt,comb
import argparse
from check_two_support_agent2 import (kj,jets,affine_jets,residual_coeffs,
    add,scale,mul,divmod_poly)
from check_two_support_universal_agent2 import data,I


def v2(x):
    if not x:return 10**9
    n=abs(x.numerator);d=x.denominator
    return (n&-n).bit_length()-(d&-d).bit_length()


def peval(p,x):
    y=0
    for a in reversed(p):y=y*x+a
    return y


def modq(x,m):return x.numerator*pow(x.denominator,-1,m)%m


def alpha(r):return [r/6-F(1,12),F(1,8),F(-1,8)]


def beta(d,b0,r):return [b0+d*r-2*r/3+F(1,6),F(1),-F(5,8),F(3,8)]


def offset(d,h):return (h-d*d+F(7,6)*d-3)/3


def T(d,h,b0,r):
    return [-13*b0-9*d**3+15*d*d+9*d*h-F(99,4)*d-F(9,2)*h+(19-30*d)*r+F(317,12),
            F(9,2)*d*d-3*d-F(9,2)*h+9*r+F(87,8),-F(9,4)*d-F(3,4),F(9,8)]


def S_coprime(d,b0,r):
    return [-6*b0-3*d*r-3*d/2+11*r/2-F(7,4),9*d/4-9*r/2-F(21,8),
            -9*d/4-F(3,4),F(9,8)]


def Q(d,b0):
    # beta(t) modulo alpha, with r=(3t^2-3t+2)/4.
    r=[F(1,2),-F(3,4),F(3,4)]
    return add(scale(mul(add(r,[1]),[0,1]),F(1,2)),[b0+F(1,3)],scale(r,d-1))


@lru_cache(None)
def pair(l,m):
    r,b,g=data(l);R,B,G=data(m)
    d=(B-b)/(R-r);h=(G-g)/(R-r)
    return d,h,b-d*r,g-h*r,min(r,R),max(r,R)


def modsystem(rows,r):
    """Rows are (polynomials in e, as coefficients of H^j, valuation bound).
    e even and e/2 == 2r mod 2, H any odd 2-adic residue. Clear 2-powers
    in each row; odd denominators are invertible. This is exhaustive.
    """
    tests=[];M=4
    for ps,k in rows:
        a=max(0,-min(v2(x) for p in ps for x in p));m=2**(a+k)
        tests.append(([[modq(x*2**a,m) for x in p] for p in ps],m));M=max(M,m)
    ee=2*modq(2*r,2)
    for e in range(ee,M,4):
        vals=[([peval(p,e)%m for p in ps],m) for ps,m in tests]
        for H in range(1,M,2):
            if all(peval(p,H)%m==0 for p,m in vals):return False
    return True


def finite_coprime(l,m,d,h,b0,g0,r):
    S=S_coprime(d,b0,r);U=(21*b0-27*d-44)/3
    assert S==add(T(d,h,b0,r),[U])
    a=alpha(r);be=beta(d,b0,r)
    assert add(S,scale(be,6))==mul(a,[9*(2*d+1),F(-27)])
    bs,ds,us,vs=affine_jets(l,m)
    A,B0,_=residual_coeffs((bs,ds,us,{i:F(0) for i in vs}),r)
    X,rem=divmod_poly(add(scale(B0,-1),scale(mul(A,S),-1)),a)
    assert not rem and len(X)<=2
    J=[S,[r]]
    G=[scale(S,h),[g0+h*r-F(2,9)]]
    B=[add(scale(S,d),[F(-1,2),F(1,6)-b0],scale(X,-18)),[b0+d*r-F(1,6)]]
    return modsystem([(J,2),(G,3),(B,1)],r)


def no_rational_root(q):
    D=lcm(*(x.denominator for x in q));ip=[int(x*D) for x in q]
    g=gcd(*ip);ip=[x//g for x in ip]
    for p in range(2,84):
        if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
        if ip[-1]%p and all(peval(ip,t)%p for t in range(p)):return p
    return None


def long_coprime_and_split_real():
    N=128;R=3*F(N*N,2**N);B=2*F(N**3,2**N);G=F(3,2)*F(N**4,2**N)
    for l in range(6,32):
        r,b,g=data(l);Rr=I(-R,R);d=(I(F(1,6)-B,F(1,6)+B)-b)/(Rr-r)
        h=(I(F(2,9)-G,F(2,9)+G)-g)/(Rr-r)
        off=offset(d,h)
        assert off.l>max(r,R),(l,off.l,max(r,R))
    # Split candidate r>=5/16. l=6,8 only: eliminate t via beta and alpha.
    # Cubic F(r)=3N(r)^2-3N(r)(r+1)+(2-4r)(r+1)^2, N=2[(1-d)r-b0-1/3].
    # Bernstein coefficients on [5/16,5/4] strictly positive, uniformly in long partner.
    for l in (6,8):
        r,b,g=data(l);Rr=I(-R,R);d=(I(F(1,6)-B,F(1,6)+B)-b)/(Rr-r);b0=b-d*r
        p=[I(F(5,16)),I(F(15,16))];Nn=add(scale(p,2*(1-d)),[-2*(b0+F(1,3))]);rp1=add(p,[I(1)])
        Fp=add(scale(mul(Nn,Nn),3),scale(mul(Nn,rp1),-3),mul(add([I(2)],scale(p,-4)),mul(rp1,rp1)))
        co=[sum((Fp[i]*F(comb(j,i),comb(3,i)) for i in range(j+1)),I(0)) for j in range(4)]
        assert all(x.l>0 for x in co),(l,[x.l for x in co])
        assert max(r,R)<F(5,4)
    print('PASS 26 long-pair coprime intervals and 2 split Bernstein certificates')


def long_padic():
    # At l fixed and m>=128 the long point is (0,1/6,2/9) modulo 2^58.
    # All l=2..8 used here have v2(r_l)<=8, slopes v2>=-4.
    # Hence d,h,b0,g0 differ from their limits by multiples of 2^46.
    for l in (2,3,4,5,6,8):
        r,b,g=data(l);d=(b-F(1,6))/r;h=(g-F(2,9))/r
        assert v2(r)<=8 and min(v2(d),v2(h))>=-4
    for l in (4,5):
        r,b,g=data(l);d=(b-F(1,6))/r;h=(g-F(2,9))/r
        assert v2(offset(d,h))<-1
    for l in (2,3):
        r,b,g=data(l);d=(b-F(1,6))/r;h=(g-F(2,9))/r
        rr=offset(d,h);assert v2(rr)>=-1
        assert modsystem([([S_coprime(d,F(1,6),rr),[rr]],2)],rr)
    # Split l=2,4: any 2-adic t solving Q(t)=0 must pass 8Q(t)=0 mod 64.
    # J polynomial in (t,e,H) has coefficients of valuation >=-3.
    for l in (2,4):
        r,b,g=data(l);d=(b-F(1,6))/r;h=(g-F(2,9))/r;b0=F(1,6)
        q=Q(d,b0);assert min(v2(x) for x in q)>=-3
        nq=[modq(8*x,64) for x in q];count=0
        for t in range(64):
            if peval(nq,t)%64:continue
            count+=1
            rr=F(3*t*t-3*t+2,4);a=alpha(rr);be=beta(d,b0,rr);C=F(27,2)*(rr-offset(d,h))
            S=add(mul(a,[9*(2*d+1),F(-27)]),scale(be,-6),[C*(t-1),C])
            assert min(v2(x) for x in S+[rr])>=-3
            ee=2*modq(2*rr,2)
            assert all(v2(peval(S,e)+rr*H)<2 for e in range(ee,64,4) for H in range(1,64,2))
        assert count>0
    print('PASS 4 long-pair coprime and 2 long-pair split 2-adic certificates')


def symbolic():
    import sympy as s
    e,r,a,a4,a5,d,d4,d5,u,u4,b0,dn,hn,U=s.symbols('e r a a4 a5 d d4 d5 u u4 b0 dn hn U')
    al=-e*e/8+e/8+r/6-s.Rational(1,12)
    be=3*e**3/8-5*e*e/8+e-a/9+2*a4/729-2*r/3+s.Rational(1,6)
    p=be/18+al*(4*a/27-s.Rational(11,18));qb=2*a/81-d/162+d4/6561-s.Rational(5,36)
    q0=(-4*a*a/243+8*a*a4/19683-8*a*r/81+5*a/54-7*a4/2187+a5/6561+r*r/2-11*r/36-s.Rational(2,9)
        +e*(4*a/27+2*r*u/81+3*r/8-u/54+u4/6561-s.Rational(47,48))
        +e**2*(-5*a/54-3*r/8+u/54-s.Rational(5,96))+e**3*(a/18-u/54)-3*e**4/32)
    de=(-10*d4+d5)/2187+4*u*e/27-s.Rational(13,6)
    A=s.expand(p/6-al*qb);B=s.expand(al**2*de-al*q0+p*be)
    a0,a40,a50=s.symbols('a0 a40 a50')
    sub={a:a0+d*r,a4:a40+d4*r,a5:a50+d5*r,u:-s.Rational(9,4)-a0,u4:-s.Rational(243,8)-a40}
    A,B=[s.expand(x.subs(sub,simultaneous=True)) for x in (A,B)];Tq,_=s.div(-B,A,e)
    Tformula=s.Rational(9,8)*e**3+(-s.Rational(9,4)*dn-s.Rational(3,4))*e**2+(s.Rational(9,2)*dn**2-3*dn-s.Rational(9,2)*hn+9*r+s.Rational(87,8))*e-13*b0-9*dn**3+15*dn**2+9*dn*hn-s.Rational(99,4)*dn-s.Rational(9,2)*hn+(19-30*dn)*r+s.Rational(317,12)
    assert s.expand(Tq-Tformula.subs({b0:-a0/9+2*a40/729,dn:-d/9+2*d4/729,hn:(-10*d4+d5)/2187}))==0
    beta0=3*e**3/8-5*e*e/8+e+b0+dn*r-2*r/3+s.Rational(1,6)
    quo,rem=s.div(Tformula+U+6*beta0,al,e)
    assert s.expand(quo-9*(2*dn-3*e+1))==0
    r0=(hn-dn**2+s.Rational(7,6)*dn-3)/3
    assert s.expand(rem.coeff(e)-s.Rational(27,2)*(r-r0))==0
    assert s.expand(rem.subs({r:r0,U:(21*b0-27*dn-44)/3},simultaneous=True))==0
    # Large-length idealized secant calculation.
    L,la,t=s.symbols('L la t');bar=L+la*t
    d0=-bar/2+s.Rational(5,6);h0=s.Rational(3,8)*(L**2+la*(2*L*t+t*t))-s.Rational(7,24)*bar+s.Rational(49,36)
    assert s.expand(h0-d0*d0+s.Rational(7,6)*d0-3-(bar**2/8+s.Rational(3,8)*la*(1-la)*t*t-bar/24-s.Rational(49,36)))==0
    # f_l - f_l^0 formula and simple interval constants.
    l,z=s.symbols('l z');f=s.Rational(3,2)*(l*l*(z*z-4*z+1)+2*l*(z*z-1)+(z+1)**2)/((1+z)*((3*l+1)*z-3*l+1));f0=-3*(l-1)**2/(2*(3*l-1))
    diff=3*l*z*(3*l*l*z-6*l*l+3*l+z+1)/((3*l-1)*(z+1)*((3*l+1)*z-3*l+1))
    assert s.cancel(f-f0-diff)==0
    assert s.cancel(f0-(-l/2+s.Rational(5,6)-2/(3*(3*l-1))))==0
    print('PASS symbolic cubic quotient, remainder, secant and f_l identities')


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--symbolic',action='store_true');args=ap.parse_args()
    if args.symbolic:symbolic()
    # Small lengths for global jet congruences. For l>=8 the derivative bounds prove these.
    for l in range(2,8):
        k,j=kj(l);r,b,g=data(l)
        assert v2(k)>=0 and v2(j)>=2
        assert v2(2*k*(b-F(1,6)))>=1 and v2(2*k*(g-F(2,9)))>=3
    # Large-length real inequality constants.
    z=F(1,2**32)
    assert 3*z+6+F(3,32)+(1+z)/32**2<7
    assert (3-F(1,32))*(1-z)*(3-F(1,32)-(3+F(1,32))*z)>8
    assert F(2,3*95)+3*32*z<F(1,32)
    assert F(1,9*95)+8*32**2*z<F(1,32)
    assert F(33,32)**2<F(16,15)
    assert F(5,3)*F(8,15)**2<F(1,2)
    assert F(10,3)*2*F(8,15)**2<2
    assert F(20,3)*9*F(8,15)**3<10
    assert F(30**2,16)-F(13,96)*30-F(49,36)-F(30,8)-F(3,32)-F(9,1024)>0
    assert 3*32**2*z<1
    n=sp=mp=0
    for l,m in combinations(range(2,129),2):
        d,h,b0,g0,lo,hi=pair(l,m);r=offset(d,h)
        if lo<=r<=hi and v2(r)>=-1:
            assert finite_coprime(l,m,d,h,b0,g0,r),(l,m)
            n+=1
        if hi>F(5,16):
            p=no_rational_root(Q(d,b0));assert p,(l,m);sp+=1;mp=max(mp,p)
    print(f'PASS finite pairs: {n} coprime residue exclusions, {sp} split cubic no-root primes <= {mp}')
    long_coprime_and_split_real();long_padic()
    print('PASS all universal sparse-extra cancellation certificates')


if __name__=='__main__':main()
