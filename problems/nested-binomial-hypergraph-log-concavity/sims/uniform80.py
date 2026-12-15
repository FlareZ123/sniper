#!/usr/bin/env python3
"""Exact scalar margins for d>=80, even t>=24."""
from uniform160 import Q,q,ll,lu,ep_hi,ep_lo,en,lo_sqrt,hi_sqrt,coslo,PL,PU,B6
from math import factorial
W=q('8.94'); D=80; T=24; M=D*T; R=q('23.3'); A=Q(11)*D
assert W*W<D
# Seam from the integral lower bound, then discrete sign curvature.
assert Q(D*T,25*(25+T))>Q(3,2)
assert Q(3,2)*Q(25,26)**2>q('1.37')
assert hi_sqrt(Q(2,3)/M)+Q(2,3)<q('.686')
assert 1/(q('.686')+Q(1,D))>q('1.42')>lu(4)
assert hi_sqrt(Q(2,3)*M)+1<T*(D-1)/2
assert B6(2*W-q('5.5'))>W*W and 6*2*W/(2*W+6)>2
# Sharper upper-disk curvature from the integral lower bound.
assert q('3.8')*W/(1+q('3.8')/W)*Q(25,26)*Q(49,50)>q('22.4')
assert D*Q(25,26)*Q(24,49)>q('22.4') and q('1.37')*25>q('22.4')
assert q('1.6')*PU/q('22.4')<q('.225')
assert (q('1.6')*PU)**2/(q('22.4')-q('1.6')*PU)<q('1.456')<q('.6')*PL
assert 1-q('1.456')/q('22.4')>=q('.935')
assert (PU+q('1.456'))/(q('22.4')-q('1.456'))<q('.22')
assert (PL-q('1.456'))/q('1.5')>q('1.1')
assert 1+(PU+q('1.456'))/q('22.4')<q('1.206')
assert q('1.5')*((1+Q(1,25))/q('.935'))**2<q('1.9')
assert q('3.8')**2+PU**2/D<q('3.817')**2
Q0=W/q('3.817'); L=1-1/(8*Q0**2)
assert Q0>q('2.34') and Q(2,3)/(L**2*(1-1/(2*Q0*L)))<q('.9')
assert q('3.8')/(2*W)<q('.213') and q('3.8')**2/(8*D)<q('.02257')
assert 1/(1-q('.213'))<q('1.271') and 1/(1+q('.213')+q('.02257'))>q('.809')
assert 1+q('.271')*q('.191')<q('1.052')
assert q('1.052')*(PU+q('3.8')**2*(q('3.817')+q('3.8'))/(8*W))<q('1.6')*PL
assert (2*W)**2/(4*W**2+PU**2)>q('.984')**2
assert Q(25,48)+1/(8*Q0)<q('.575')
assert q('.984')-q('.575')/Q0>q('.738')
assert (PU/(2*W)+1/(8*Q0**2))/q('.738')<q('.27')
assert (PL/q('3.817')**2-q('.054'))*T>q('1.1')
assert q('1.9')*T*(1/q('3.817')**2-q('.15')/(q('3.817')*W)-q('.244375')/W**2)>1
assert q('.935')*25>R
assert q('.935')*4>q('3.7') and q('.935')*q('12.5')<q('11.7')
assert T*(W/q('3.817')-q('.575'))>R
assert T*(q('.984')*W/q('3.817')-q('.575'))>q('3.7')*W-q('11.7')
assert T*q('.984')/q('3.817')>q('3.7')
# Far saddle.
assert 4+PU**2/D<q('2.031')**2
assert Q(25,48)+q('2.031')/(8*W)<q('.55')
assert 1/(W/q('2.031')-q('.55'))<q('.26')
assert 1/q('2.031')-q('.55')/W>q('.43')
assert (1+q('.55')/(W/q('2.031')))/PL<Q(1,2)
assert 1-Q(25,48)*2/W-q('2.031')**2/(8*D)>0
assert q('2.031')**2/(8*D)<q('.0065')
assert PL/q('2.031')**2-q('2.031')/(8*W)>q('.73')
assert D*q('.1')/(q('.1')**2+PU**2)>q('.55')
assert 2*W/(4+PU**2/D)>q('.55')
assert q('.1')**2+PU**2<q('3.15')**2
assert 1/(D/q('3.15')-q('.55'))<q('.041')
assert 1-2*q('1.1')*q('.041')**2>q('.998')**2
assert q('.998')*(D/q('3.15')-q('.55'))>q('.43')*W
assert q('.998')*2*W/q('3.15')>q('.43')
print('80: seam/geometry PASS')
# Exact integral entropy lower bound for r<=t.
assert coslo(q('.27'))>q('.963') and coslo(q('.54'))>q('.85')
assert Q(8,27)*q('.037')/q('.9815')**2<q('.012')
assert R*(ll(2)-q('.012'))-lu(1+R)>lu(q('3.8'))+q('1.02')*lu(R)+q('4.8')
assert ll(2)-q('.012')-1/(1+R)-q('1.02')/R>0
assert lu(q('1.9'))<q('.642')
f=Q(T+1,2)-q('1.52')*lu(T)-q('6.442')-lu(2)-q('.012')*T
g=Q(T+1,2)-q('1.5')*lu(T)-q('5.8')-q('.012')*T
assert f>0 and g>0 and q('.5')-q('.012')-q('1.52')/T>0
assert ll(q('.43'))-q('.0065')>-q('.86')
farF=(12-q('1.02'))*ll(D)-q('.86')*T-q('.52')*lu(T)-q('5.8')+q('.02')*ll(2)
farG=(12-1)*ll(D)-q('.86')*T-q('1.5')*lu(T)-q('5.8')+ll(2)
assert farF>0 and farG>0 and ll(D)/2-q('.86')-q('1.5')/T>0
print('80: entropy margins',float(f),float(g),float(farF),float(farG))
# Product and stronger integral variance.
def B24(v):
    a=Q(1)
    for k in range(1,25): a*=1+v/k
    return a
for y,m,c in [(q('.5'),2,10**6),(q('.8'),4,10**6)]:
    assert B24(y*(q('3.7')*W-q('11.7')))>c*W**m
    assert 24*y*q('3.7')*W/(y*q('3.7')*W+24)>m
    assert (q('.43')*y*24)**24*W**(24-m)/factorial(24)>c
assert R**2*T/((R+1)*(R+T+1))>11 and T/(1+q('.26'))**2>11
assert 1/(1-q('.26'))<q('1.352') and 1/(1-q('.26'))**2<q('1.827')
assert q('.26')<q('.27')-q('.27')**3/6
assert q('1.206')/q('3.8')<W/4
assert (1+q('.575')/Q0)/2<q('.624')<W/4
assert q('.6')**2<q('.775')**2/q('1.5')
assert T*(1/q('3.817')-q('.575')/W)**2>q('.6')**2
assert T*q('.43')**2/q('1.827')>q('.6')**2
assert (1/q('.984')+1/(T*Q0))/q('.738')<q('1.5')
print('80: product/variance PASS')
# Gaussian tails and Poisson contour.
assert 1-2*(q('.26')/q('.5'))**2>q('.45')
assert q('.85')/q('1.5')**2>q('.30')
assert (1-2*q('.26')**2)/(1+q('.5')*q('1.352'))**2>q('.30')
assert 1-2*(q('.26')/q('.4'))**2>0
assert lu(q('.66')/q('1.26'))+q('.6')*q('1.0065')<-q('.042')
assert lu(q('.26')/q('.74'))+q('1.0065')<-q('.039')
assert q('.039')/q('1.827')>q('.021')
assert q('1.352')/(3*(1-q('.2')*q('1.352')))<q('.62')
assert q('.85')/2-q('.62')*q('.2')>q('.30')
assert q('.62')/(lo_sqrt(2*PL*A)*q('.30')**2)<q('.093')
Z=q('.2')*lo_sqrt(A)
assert 2*en(q('.85')*Z*Z/2)/(q('.85')*Z*lo_sqrt(2*PL))<q('.001')
assert 1/lo_sqrt(q('.85'))+q('.093')<q('1.18')
assert ep_lo(2*PL*q('1.1')*q('.5'))>1+1/q('.034')
assert ep_lo(2*PL*q('1.1')*q('.8'))>201
assert ep_hi(Q(1,2*10**6))<q('1.000001')
assert q('.000001')+q('1.000001')*q('.005')<q('.006')
left=q('1.034')*en((q('.225')*q('.04')-Q(1,22*10**6))*A)/(lo_sqrt(2*PL)*2*q('.225')*q('.2')*lo_sqrt(A))
right=q('1.034')*q('1.000001')*en(q('.15')*q('.04')*A)/(lo_sqrt(2*PL)*2*q('.15')*q('.2')*lo_sqrt(A))
outer=q('1.034')*q('1.000001')*en(q('.0375')*A)/(q('.15')*lo_sqrt(2*PL*A))
assert left<q('.001') and right<q('.002') and outer<q('.001')
assert 1+lu(2*A)<lo_sqrt(A)/2 and 1/4>1/lo_sqrt(A)
assert q('.021')-Q(1,1100)>q('.020')
assert A*en(q('.020')*A)/q('4.8')<q('.001') and q('.020')*A>1
assert lu(q('50.5'))<q('3.93')
assert 1+lu(R)<lo_sqrt(R) and R>4
assert q('.02')*D>1 and 2*D*en(q('.87')*D)<q('.001') and q('.87')*D>1
assert 6/(q('.6')*lo_sqrt(2*PL))<4
assert ll(R)/2+q('2.79')>4
assert 4*en(4*D)<q('.001') and 4*en(q('.87')*D)<q('.001')
err=q('.093')+q('.001')+q('.006')*q('1.18')+q('.003')+5*q('.001')
assert err<q('.11')<Q(1,3)
print('80: integral relative error bound',float(err))
# Phase inherits the preceding conservative J>=22 estimates.
z=q('1.6')*PU/q('1.37')
for _ in range(4): z=PU/q('1.37')+z*z/(23-z)
assert z<q('2.66') and z*z/(23-z)<q('.36')
assert q('1.5')*z**3/(3*(23-z))<q('.464') and z/(22-z)<q('.138')
assert q('.464')+q('.75')*q('.36')**2+2*q('.138')<q('.9') and coslo(q('.9'))>q('.6')
assert PU**2/(8*D**2)<q('.01')
assert Q(25,48)*PU/(q('.99')*D)<q('.021') and q('.021')+q('.27')<q('.3')
assert coslo(q('.3'))>Q(1,3)
print('UNIFORM d>=80 t>=24: ALL EXACT SCALAR BOUNDS PASS')
