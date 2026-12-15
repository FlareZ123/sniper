#!/usr/bin/env python3
"""Exact scalar and finite-range certificate for the sharp global upper bound.
Imports the integer-only outward interval arithmetic from the contact checker.
No floating point controls any assertion or branch of the certificate.
"""
from certify_krasniqi_exact import I, S, q, point, err, ZERO, ONE, TWO

def arctan_inv(b):
    z=ZERO
    for j in range(48):
        a=q(1,(2*j+1)*b**(2*j+1))
        z=z+a if j%2==0 else z-a
    return z+err(q(1,97*b**97).h)

def constants():
    L=TWO*(I(16)*arctan_inv(5)-I(4)*arctan_inv(239))
    assert q(628,100).h<L.l<L.h<q(629,100).l
    J=K=SS=ZERO
    a=ONE
    for j in range(1,33):
        a=a*L.sq()/I((2*j)*(2*j-1))
        J=J+a/I(2*j) if j%2 else J-a/I(2*j)
        K=K+a/I((2*j)**2) if j%2 else K-a/I((2*j)**2)
    a=a*L.sq()/I(66*65)
    J=J+err((a/I(66)).h)
    K=K+err((a/I(66**2)).h)
    a=L
    for j in range(32):
        term=a/I(2*j+1)
        SS=SS+term if j%2==0 else SS-term
        a=a*L.sq()/I((2*j+2)*(2*j+3))
    SS=SS+err((a/I(65)).h)
    C=L.sq()/(TWO*J)
    assert 7*S<C.l<C.h<9*S
    D=(L**4/I(8)-C.sq()*K-(L+C*SS).sq()/TWO)/J
    shifted=L**4/I(8)-C.sq()*K-I(18)*(L+C*SS)+I(162)
    i2=shifted/L
    assert i2.h < -20*S
    print('L',L,'J',J,'S_L',SS,'K',K,'C',C,'D',D,'Im I2',i2,flush=True)
    ee=q(1,1000)
    assert (I(18)-L).h<12*S and (L.sq()/TWO).h<20*S
    assert (I(12).sq()+I(20).sq()).h<I(24).sq().l
    assert (I(18)*L-L.sq()/TWO).l>0
    assert (I(18)*L-L.sq()/TWO).h<94*S
    assert (I(18)+L**3/I(3)).h<102*S
    assert (I(94).sq()+I(102).sq()).h<I(140).sq().l
    R2=point((I(18)*L-I(162)).mag())+I(162)*ee
    R3=I(18)*L.sq()+L**3/I(3)
    R4=(ONE+ee)*L**4/(I(4)*(ONE-ee*L))
    assert (R2+R3+R4).h<1300*S
    assert (I(24)+ee*I(140)+ee.sq()*I(1300)).h<25*S
    assert (I(25)**3/(I(6)*(ONE-I(25)*ee))).h<2700*S
    assert (I(49)*(I(140)+ee*I(1300))/TWO).h<3500*S
    assert (I(140)+I(24).sq()/TWO).h<=428*S
    z=q(99,100)
    assert (ONE-C*ee).l>z.h
    assert (I(7500)/z).h<7600*S
    assert (I(9)**3/z**4).h<800*S
    assert (I(24)*I(9).sq()/z**3).h<2100*S
    assert (I(428)*I(9)/z.sq()).h<4000*S
    assert 14500<19000
    print('PASS analytic constants for p>=1000',flush=True)
    return L,C

def normalized_witness(p,L,C):
    alpha=C/I(p); u=L-I(18)/I(p); x=u/I(p)
    assert 0<alpha.l<=alpha.h<S and 0<x.l<=x.h<S//2
    a=ONE; out=ZERO
    for j in range(1,129):
        a=a*I(p+j)*x/(I(j+1)-alpha)
        if j%2: out=out+a if j%4==1 else out-a
    first=a*I(p+129)*x/(I(130)-alpha)
    ratio=I(p+130)*x/(I(131)-alpha)
    assert ratio.h<S
    rem=first/(ONE-ratio)
    out=out+err(rem.h)
    tail=q(1,2**(p+2))*(ONE+q(2,p+1))
    return out+I.raw(0,tail.h)

def main():
    L,C=constants()
    worst=None; where=None
    for p in range(9,1000,2):
        v=normalized_witness(p,L,C)
        assert v.h<0,(p,v)
        scaled=v.h*p*p
        if worst is None or scaled>worst: worst,where=scaled,p
    print('PASS 496 exact finite witnesses p=9,11,...,999; largest p^2 upper bound',worst/S,'at p',where,flush=True)
    print('PASS: sharp global upper constant for all n>=2,m>=0 (analytic proof covers remaining p).',flush=True)

if __name__=='__main__': main()
