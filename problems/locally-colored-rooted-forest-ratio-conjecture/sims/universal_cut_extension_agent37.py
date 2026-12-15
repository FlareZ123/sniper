#!/usr/bin/env python3
"""Exact scalar bounds for the extended-cut universal increment proof."""
from fractions import Fraction as F

def expupper(x, N=16):
    z=F(1); total=z
    for k in range(1,N+1):
        z*=x/k; total+=z
    z*=x/(N+1)
    assert x < N+2
    return total+z/(1-x/(N+2))

def check_scalar():
    Q=2**72;r=F('0.23868564645498744')
    rd=F((r*Q).__floor__(),Q)
    R=F((rd*F((F(21,20)*Q).__floor__(),Q)*Q).__floor__(),Q)
    ca=rd+F((Q*F(1,500)).__floor__(),Q)
    cb=rd+F((Q*F(1,250)).__floor__(),Q)
    er=F((Q*F(1,10**7)).__ceil__(),Q)
    J=F((Q*F(1,1000)).__ceil__(),Q)
    td=F((F('0.5541956729728328')*Q).__floor__(),Q)
    et=F((Q*F(1,10**5)).__ceil__(),Q)
    assert (td+et)/(rd-er)<F(1161,500)<F(7,3)
    h=F(1,5); u=F(13,25); tlo=F(11,20);thi=F(14,25)
    rlo=F(23,100); rhi=F(251,1000); w=F(13,1000)
    assert tlo<td-et<td+et<thi
    assert F(1,4)<R<rhi and rd-er>rlo
    assert R-(rd-er)<w and R/(rd-er)<F(1051,1000)
    assert ca-(rd+er)>F(19,10000) and cb-ca>F(19,10000)
    assert cb<F(1,4) and F(103,100)<R/cb<F(1033,1000)
    assert 3*rhi*rhi/(4*(1-rhi))<F(64,1000)
    assert 3*rhi/(2*(1-rhi))<F(51,100)
    assert F(51,1000)+2*rhi/(1-rhi)*w<F(3,50)
    assert (h/u)**2<F(5,12) and 1/(4*thi*thi)>F(1,6)
    assert 1/(3*u*u)<F(5,4)
    assert expupper(thi+F(64,1000))<3
    assert u*expupper(u+F(64,1000))<1-F(5,4)*h*h
    assert F(1)-F(5,4)*h*h==F(19,20)
    Ylo=F(169,100);Yhi=F(193,100)
    assert (1-F(5,4)*h*h)/thi>Ylo and 1/u<Yhi
    d=thi-u; db=F(51,100)*w
    loss=d*d/(2*tlo*tlo*(1-d/tlo))+d*d/(2*tlo)+db/(tlo*(1-db))
    assert loss<F(17,1000)
    z2=(h/thi)**2
    assert (z2-z2*z2/2)/2>F(59,1000)
    assert Ylo*(h*h/2-h**4/24)>F(33,1000)
    assert F(59,1000)+F(33,1000)-F(17,1000)>F(3,50)
    assert rhi*(1/(u*u)+1/tlo)/2<F(7,10)
    C=F(7,10)*(1/rlo+F(51,100));assert C*h*h<1
    assert C/(1-C*h*h)<4
    P=-5*h*h+(2-F(5,2)*h*h)*(F(1,2)-h*h/24)+Ylo*(1-h*h/6)
    assert P>F(12,5)
    assert F(21,4)+Yhi*F(9,2)<14 and Yhi*F(5,4)<F(5,2)
    assert Ylo/rhi*(1-h*h/6)>F(33,5) and Yhi*h/rlo<F(17,10)
    assert (F(12,5)*F(33,5)-14)/2>=F(9,10)
    assert F(12,5)*F(5,6)-14*h*F(13,24)>F(9,10)*h
    assert F(17,10)-F(17,10)**3/6>F(4,5)
    assert F(3,2)-F(3,2)**3/6>F(4,5)
    assert F(12,5)*F(4,5)-F(5,2)*h>F(9,10)*h
    assert (F(5,4)*h+1+Yhi)**2<11
    assert F(9,110)>F(1,13) and Ylo*(1-h*h/2)>1+rhi
    assert F(19,10000)>F(7,10)*F(1,20)**2 and F(1,260)>F(1,300)
    assert F(1,300)*F(19,10000)/(4*F(1,4))>F(1,200000)
    assert J*(cb-ca)/(4*cb)*(R/cb)**429<3
    assert F(1)+3*R*F(8,3)>3
    assert expupper(F(1064,1000))<3
    assert 6*rhi*rhi/((1-6*rhi*rhi)*(1-rhi))<1
    assert 4/R+2<18
    assert expupper(F(1))<F(11,4) and F(11,4)**18<2**27
    assert 1+F(7,3)*rhi*3<3 and 3*2**27*Q<2**102
    N=3000
    assert F(1,200000)*F(103,100)**N>2*2**102
    assert F(1,200000)*4**N>2
    print('EXTENDED_CUT_SCALARS_PASS',flush=True)
    return N

if __name__=='__main__':
    check_scalar()
