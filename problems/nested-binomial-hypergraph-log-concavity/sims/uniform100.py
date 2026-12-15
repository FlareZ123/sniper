#!/usr/bin/env python3
"""Exact scalar margins for d>=100, even t>=12. Import checked rational primitives."""
from uniform160 import Q,q,ll,lu,ep_hi,ep_lo,en,lo_sqrt,hi_sqrt,coslo,PL,PU,B6
from math import factorial
W=Q(10); D=100; T=12; M=D*T; R=Q(20); A=q('4.6')*D
# Jensen seam, support, upper and centered Rouche disks.
assert lo_sqrt(8)*W-q('6.5')>21
assert Q(3,2)*Q(22,23)**2>q('1.37')
assert hi_sqrt(Q(2,3)/M)+Q(2,3)<q('.694')
assert 1/(q('.694')+Q(1,D))>q('1.42')>lu(4)
assert hi_sqrt(Q(2,3)*M)+1<T*(D-1)/2
assert B6(2*W-q('5.5'))>W*W and 6*2*W/(2*W+6)>2
assert q('3.8')*W/(1+q('3.8')/W)**2>q('19.9')
assert D*Q(22,23)*Q(12,25)>q('19.9') and q('1.37')*22>q('19.9')
assert q('1.6')*PU/q('19.9')<q('.253')
assert (q('1.6')*PU)**2/(q('19.9')-q('1.6')*PU)<q('1.701')<q('.6')*PL
assert 1-q('1.701')/q('19.9')>q('.914')
assert (PU+q('1.701'))/(q('19.9')-q('1.701'))<q('.267')
assert (PL-q('1.701'))/q('1.5')>q('.95')
assert 1+(PU+q('1.701'))/q('19.9')<q('1.244')
assert q('1.5')*((1+Q(1,22))/q('.914'))**2<2
assert q('3.8')**2+PU**2/D<q('3.814')**2
Q0=W/q('3.814'); L=1-1/(8*Q0**2)
assert Q0>q('2.62') and Q(2,3)/(L**2*(1-1/(2*Q0*L)))<q('.87')
assert q('3.8')/(2*W)<=q('.19') and q('3.8')**2/(8*D)<=q('.01805')
assert 1/(1-q('.19'))<q('1.235') and 1/(1+q('.19')+q('.01805'))>q('.827')
assert 1+q('.235')*q('.173')<q('1.041')
assert q('1.041')*(PU+q('3.8')**2*(q('3.814')+q('3.8'))/(8*W))<q('1.6')*PL
assert (2*W)**2/(4*W**2+PU**2)>q('.987')**2
assert Q(13,24)+1/(8*Q0)<q('.59')
assert q('.987')-q('.59')/Q0>q('.761')
assert (PU/(2*W)+1/(8*Q0**2))/q('.761')<q('.267')
assert (PL/q('3.814')**2-q('.048'))*T>q('.95')
assert 2*T*(1/q('3.814')**2-q('.18')/(q('3.814')*W)-q('.2419')/W**2)>1
assert q('.914')*22>R
assert q('.914')*lo_sqrt(8)>q('2.58') and q('.914')*q('6.5')<6
assert T*(W/q('3.814')-q('.59'))>R
assert T*(q('.987')*W/q('3.814')-q('.59'))>q('2.58')*W-6
assert T*q('.987')/q('3.814')>q('2.58')
# Far saddle, sharpened negative-real geometry.
assert 4+PU**2/D<q('2.025')**2
assert Q(13,24)+q('2.025')/(8*W)<q('.57')
assert 1/(W/q('2.025')-q('.57'))<q('.229')
assert 1/q('2.025')-q('.57')/W>q('.436')
assert (1+q('.57')/(W/q('2.025')))/PL<Q(1,2)
assert 1-Q(13,24)*2/W-q('2.025')**2/(8*D)>0
assert q('2.025')**2/(8*D)<q('.0052')
assert PL/q('2.025')**2-q('2.025')/(8*W)>q('.74')
assert D*q('.1')/(q('.1')**2+PU**2)>q('.57')
assert 2*W/(4+PU**2/D)>q('.57')
assert q('.1')**2+PU**2<q('3.15')**2
assert 1/(D/q('3.15')-q('.57'))<q('.033')
assert 1-2*q('1.14')*q('.033')**2>q('.998')**2
assert q('.998')*(D/q('3.15')-q('.57'))>q('.436')*W
assert q('.998')*2*W/q('3.15')>q('.436')
print('100: seam/geometry PASS')
# Entropy with twelve factors.
assert coslo(q('.267'))>q('.964') and coslo(q('.534'))>q('.86')
assert Q(8,27)*q('.036')/q('.982')**2<q('.012')
assert ll(5)-Q(4,5)>q('.8') and ll(3)-Q(2,3)>q('.43') and ll(2)-Q(1,2)>q('.19')
assert (q('.3905')-q('.33'))*25>q('1.42')
assert q('.33')*25>lu(4)+q('1.02')*lu(25)+q('2.8')
assert q('.33')>q('1.02')/25
assert lu(2)<q('.694')
def fg(t,a):
    return ((t-q('2.02'))*ll(a)-q('1.52')*lu(t)-q('4.494')-lu(1+1/a)+(t+1)/(a+1)-q('.012')*t,(t-1)*ll(a)-q('1.5')*lu(t)-q('3.8')+(t+1)/(a+1)-q('.012')*t)
for t in (Q(12),R):
    f,g=fg(t,R/t); assert f>0 and g>0
    print('100: near entropy endpoint',float(t),float(f),float(g))
assert 2*R*(R-1)*(R/2)/(q('1.5')*R)**3<q('.3')
assert q('.5')-q('.012')-q('1.52')/R>0
assert ll(q('.436'))-q('.0052')>-q('.84')
farF=(6-q('1.02'))*ll(D)-q('.84')*12-q('.52')*lu(12)-q('3.8')+q('.02')*ll(2)
farG=(6-1)*ll(D)-q('.84')*12-q('1.5')*lu(12)-q('3.8')+ll(2)
assert farF>0 and farG>0
assert ll(D)/2-q('.84')-q('1.5')/12>0
print('100: far entropy endpoint',float(farF),float(farG))
# Product and variance.
def B12(v):
    a=Q(1)
    for k in range(1,13): a*=1+v/k
    return a
for y,m,c in [(q('.5'),2,1000),(q('.8'),4,1000)]:
    assert B12(y*(q('2.58')*W-6))>c*W**m
    assert 12*y*q('2.58')*W/(y*q('2.58')*W+12)>m
    assert (q('.43')*y*12)**12*W**(12-m)/factorial(12)>c
assert 12*(R/(R+12))**2>q('4.6') and 12/(1+q('.229'))**2>q('4.6')
assert 1/(1-q('.229'))<q('1.298') and 1/(1-q('.229'))**2<q('1.683')
assert q('.229')<q('.267')-q('.267')**3/6
assert q('1.244')/q('3.8')<W/4
assert (1+q('.59')/Q0)/2<q('.62')<W/4
assert q('.6')**2<q('.747')**2/q('1.5')
assert T*(1/q('3.814')-q('.59')/W)**2>q('.6')**2
assert T*q('.436')**2/q('1.683')>q('.6')**2
assert (1/q('.987')+1/(T*Q0))/q('.761')<q('1.4')
print('100: product/variance PASS')
# Curvature, Gaussian, Poisson kernel, absolute error.
assert 1-2*(q('.229')/q('.5'))**2>q('.58')
assert q('.86')/q('1.5')**2>q('.32')
assert (1-2*q('.229')**2)/(1+q('.5')*q('1.298'))**2>q('.32')
assert 1-2*(q('.229')/q('.4'))**2>0
assert lu(q('.629')/q('1.229'))+q('.6')*q('1.0052')<-q('.066')
assert lu(q('.229')/q('.771'))+q('1.0052')<-q('.066')
assert q('.066')/q('1.683')>q('.039')
assert q('1.298')/(3*(1-q('.2')*q('1.298')))<q('.585')
assert q('.86')/2-q('.585')*q('.2')>q('.31')
assert q('.585')/(lo_sqrt(2*PL*A)*q('.31')**2)<q('.114')
Z=q('.2')*lo_sqrt(A)
assert 2*en(q('.86')*Z*Z/2)/(q('.86')*Z*lo_sqrt(2*PL))<q('.001')
assert 1/lo_sqrt(q('.86'))+q('.114')<q('1.2')
assert ep_lo(2*PL*q('.95')*q('.5'))>1+1/q('.054')
assert ep_lo(2*PL*q('.95')*q('.8'))>1+1/q('.009')
assert ep_hi(Q(1,2000))<q('1.001')
assert q('.001')+q('1.001')*q('.009')<q('.011')
left=q('1.054')*en((q('.29')*q('.04')-Q(1,9200))*A)/(lo_sqrt(2*PL)*2*q('.29')*q('.2')*lo_sqrt(A))
right=q('1.054')*q('1.001')*en(q('.16')*q('.04')*A)/(lo_sqrt(2*PL)*2*q('.16')*q('.2')*lo_sqrt(A))
outer=q('1.054')*q('1.001')*en(q('.04')*A)/(q('.16')*lo_sqrt(2*PL*A))
assert left<q('.001') and right<q('.017') and outer<q('.001')
assert 1+lu(2*A)<lo_sqrt(A)/2 and 1/4>1/lo_sqrt(A)
assert q('.039')-Q(1,92)>q('.028')
assert A*en(q('.028')*A)/q('4.8')<q('.001') and q('.028')*A>1
assert lu(q('10.5'))<q('2.36')
assert q('.02')*D>=2 and 2*D*en(q('.44')*D)<q('.001') and q('.44')*D>1
assert 6/(q('.6')*lo_sqrt(2*PL))<4
assert ll(R)/2+q('.75')>2
assert 4*en(2*D)<q('.001') and 4*en(q('.44')*D)<q('.001')
err=q('.114')+q('.001')+q('.011')*q('1.2')+q('.018')+5*q('.001')
assert err<q('.16')<Q(1,3)
print('100: integral relative error bound',float(err))
# Phase.
z=q('1.6')*PU/q('1.37')
for _ in range(4): z=PU/q('1.37')+z*z/(23-z)
assert z<q('2.66') and z*z/(23-z)<q('.36')
assert q('1.5')*z**3/(3*(23-z))<q('.464') and z/(22-z)<q('.138')
assert q('.464')+q('.75')*q('.36')**2+2*q('.138')<q('.9') and coslo(q('.9'))>q('.6')
assert PU**2/(8*D**2)<q('.01')
assert Q(13,24)*PU/(q('.99')*D)<q('.018') and q('.018')+q('.267')<q('.29')
assert coslo(q('.29'))>Q(1,3)
print('UNIFORM d>=100 t>=12: ALL EXACT SCALAR BOUNDS PASS')
