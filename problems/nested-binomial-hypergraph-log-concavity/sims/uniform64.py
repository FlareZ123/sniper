#!/usr/bin/env python3
"""Exact scalar margins for d>=64, even t>=48."""
from uniform160 import Q,q,ll,lu,ep_hi,ep_lo,en,lo_sqrt,hi_sqrt,coslo,PL,PU,B6
from math import factorial
W=Q(8); D=64; T=48; M=D*T; R=Q(24); A=Q(15)*D
assert Q(D*T,27*75)>Q(3,2) and Q(3,2)*Q(27,28)**2>q('1.37')
assert hi_sqrt(Q(2,3)/M)+Q(2,3)<q('.682')
assert 1/(q('.682')+Q(1,D))>q('1.42')>lu(4)
assert hi_sqrt(Q(2,3)*M)+1<T*(D-1)/2
assert B6(2*W-q('5.5'))>W*W and 6*2*W/(2*W+6)>2
assert 4*W/(1+4/W)*Q(27,28)*Q(75,76)>q('20.3')
assert D*Q(27,28)*Q(48,97)>q('20.3') and q('1.37')*27>q('20.3')
assert q('1.8')*PU/q('20.3')<q('.279')
assert (q('1.8')*PU)**2/(q('20.3')-q('1.8')*PU)<q('2.19')<q('.8')*PL
assert 1-q('2.19')/q('20.3')>q('.892')
assert (PU+q('2.19'))/(q('20.3')-q('2.19'))<q('.295')
assert (PL-q('2.19'))/q('1.5')>q('.63')
assert 1+(PU+q('2.19'))/q('20.3')<q('1.263')
assert q('1.5')*((1+Q(1,27))/q('.892'))**2<q('2.1')
assert 16+PU**2/D<q('4.02')**2
Q0=W/q('4.02'); L=1-1/(8*Q0**2)
assert Q0>q('1.99') and Q(2,3)/(L**2*(1-1/(2*Q0*L)))<q('.97')
assert 1/(1-q('.25'))<q('1.334') and 1/(1+q('.25')+q('.03125'))>q('.780')
assert 1+q('.334')*q('.22')<q('1.074')
assert q('1.074')*(PU+16*(q('4.02')+4)/(8*W))<q('1.8')*PL
assert (2*W)**2/(4*W**2+PU**2)>q('.981')**2
assert Q(49,96)+1/(8*Q0)<q('.574')
assert q('.981')-q('.574')/Q0>q('.692')
assert (PU/(2*W)+1/(8*Q0**2))/q('.692')<q('.33')
assert (PL/q('4.02')**2-q('.063'))*T>q('.63')
assert q('2.1')*T*(1/q('4.02')**2-q('.148')/(q('4.02')*W)-q('.244524')/W**2)>1
assert q('.892')*27>R
assert q('.892')*lo_sqrt(32)>5 and q('.892')*q('24.5')<22
assert T*(W/q('4.02')-q('.574'))>R
assert T*(q('.981')*W/q('4.02')-q('.574'))>5*W-22 and T*q('.981')/q('4.02')>5
assert 4+PU**2/D<q('2.039')**2
QF=W/q('2.039')
assert Q(49,96)+1/(8*QF)<q('.543')
assert 1/(QF-q('.543'))<q('.296') and 1/q('2.039')-q('.543')/W>q('.422')
assert (1+q('.543')/QF)/PL<Q(1,2)
assert 1-Q(49,96)*2/W-q('2.039')**2/(8*D)>0
assert q('2.039')**2/(8*D)<q('.0082') and PL/q('2.039')**2-q('2.039')/(8*W)>q('.72')
assert D*q('.1')/(q('.1')**2+PU**2)>q('.543') and 2*W/(4+PU**2/D)>q('.543')
assert q('.1')**2+PU**2<q('3.15')**2 and 1/(D/q('3.15')-q('.543'))<q('.051')
assert 1-2*q('1.086')*q('.051')**2>q('.997')**2
assert q('.997')*(D/q('3.15')-q('.543'))>q('.422')*W and q('.997')*2*W/q('3.15')>q('.422')
# Far split q<5 and q>=5.
assert 1/(5-q('.543'))<q('.225')
assert 1-(PU*5/D)**2>q('.969')**2
assert q('.969')-q('.543')/QF>q('.83')
assert (PU*5/D+1/(8*QF**2))/q('.83')<q('.31')
assert 1+q('.0082')-q('.969')/10<q('.912')
assert lu(q('.696')/q('1.296'))+q('.6')*q('.912')<-q('.065')
assert lu(q('.296'))+q('.912')<-q('.065')
assert lu(q('.625')/q('1.225'))+q('.6')*q('1.0082')<-q('.065')
assert lu(q('.225')/q('.775'))+q('1.0082')<-q('.065')
print('64: geometry, far split PASS')
# Entropy and product.
assert coslo(q('.33'))>q('.945') and coslo(q('.66'))>q('.78')
assert Q(8,27)*q('.055')/q('.9725')**2<q('.018')
assert R*(ll(2)-q('.018'))-lu(1+R)>lu(q('4.2'))+q('1.02')*lu(R)+6
assert ll(2)-q('.018')-1/(1+R)-q('1.02')/R>0
assert lu(q('2.1'))<q('.742')
f=Q(T+1,2)-q('1.52')*lu(T)-q('7.742')-lu(2)-q('.018')*T
G=Q(T+1,2)-q('1.5')*lu(T)-7-q('.018')*T
assert f>0 and G>0 and q('.5')-q('.018')-q('1.52')/T>0
assert ll(q('.422'))-q('.0082')>-q('.88')
farF=(24-q('1.02'))*ll(D)-q('.88')*T-q('.52')*lu(T)-7+q('.02')*ll(2)
farG=(24-1)*ll(D)-q('.88')*T-q('1.5')*lu(T)-7+ll(2)
assert farF>0 and farG>0 and ll(D)/2-q('.88')-q('1.5')/T>0
for y,m in [(q('.5'),2),(q('.8'),4)]:
    p=Q(1)
    for k in range(1,49):p*=1+y*(5*W-22)/k
    assert p>10**6*W**m and 48*y*5*W/(y*5*W+48)>m
    assert (q('.422')*y*48)**48*W**(48-m)/factorial(48)>10**6
assert R**2*T/((R+1)*(R+T+1))>15 and T/(1+q('.296'))**2>15
assert 1/(1-q('.296'))<q('1.421') and 1/(1-q('.296'))**2<q('2.018')
assert q('.225')<q('.33')-q('.33')**3/6
assert q('1.263')/4<W/4 and (1+q('.574')/Q0)/2<q('.645')<W/4
assert q('.58')**2<q('.721')**2/q('1.5')
assert T*(1/q('4.02')-q('.574')/W)**2>q('.58')**2 and T*q('.422')**2/q('2.018')>q('.58')**2
assert (1/q('.981')+1/(T*Q0))/q('.692')<q('1.5')
print('64: entropy/product/variance PASS')
# Gaussian and contour.
assert 1-2*(q('.225')/q('.5'))**2>q('.59')
assert q('.78')/q('1.5')**2>q('.30') and (1-2*q('.225')**2)/(1+q('.5')*q('1.421'))**2>q('.30')
assert 1-2*(q('.225')/q('.4'))**2>0 and q('.065')/q('2.018')>q('.032')
assert q('1.421')/(3*(1-q('.2')*q('1.421')))<q('.662')
assert q('.78')/2-q('.662')*q('.2')>q('.257')
assert q('.662')/(lo_sqrt(2*PL*A)*q('.257')**2)<q('.13')
Z=q('.2')*lo_sqrt(A)
assert 2*en(q('.78')*Z*Z/2)/(q('.78')*Z*lo_sqrt(2*PL))<q('.001')
assert 1/lo_sqrt(q('.78'))+q('.13')<q('1.27')
assert ep_lo(2*PL*q('.63')*q('.5'))>1+1/q('.17')
assert ep_lo(2*PL*q('.63')*q('.8'))>1+1/q('.045')
assert ep_hi(Q(1,2*10**6))<q('1.000001') and q('.000001')+q('1.000001')*q('.045')<q('.046')
left=q('1.17')*en((q('.295')*q('.04')-Q(1,30*10**6))*A)/(lo_sqrt(2*PL)*2*q('.295')*q('.2')*lo_sqrt(A))
right=q('1.17')*q('1.000001')*en(q('.15')*q('.04')*A)/(lo_sqrt(2*PL)*2*q('.15')*q('.2')*lo_sqrt(A))
outer=q('1.17')*q('1.000001')*en(q('.0375')*A)/(q('.15')*lo_sqrt(2*PL*A))
assert left<q('.001') and right<q('.002') and outer<q('.001')
assert 1+lu(2*A)<lo_sqrt(A)/2 and 1/4>1/lo_sqrt(A)
assert q('.032')-Q(1,3000)>q('.031') and A*en(q('.031')*A)/q('4.8')<q('.001') and q('.031')*A>1
assert lu(q('100.5'))<q('4.62') and 1+lu(R)<lo_sqrt(R)
assert q('.02')*D>1 and 2*D*en(q('1.38')*D)<q('.001') and q('1.38')*D>1
assert 6/(q('.58')*lo_sqrt(2*PL))<5
assert ll(R)/2+q('3.995')>5
assert 5*en(5*D)<q('.001') and 5*en(q('1.38')*D)<q('.001')
err=q('.13')+q('.001')+q('.046')*q('1.27')+q('.003')+5*q('.001')
assert err<q('.20')<Q(1,3)
print('64: relative error',float(err))
z=q('1.8')*PU/q('1.37')
for _ in range(4): z=PU/q('1.37')+z*z/(23-z)
assert z<q('2.66') and z*z/(23-z)<q('.36')
assert q('1.5')*z**3/(3*(23-z))<q('.464') and z/(22-z)<q('.138')
assert q('.464')+q('.75')*q('.36')**2+2*q('.138')<q('.9') and coslo(q('.9'))>q('.6')
assert PU**2/(8*D**2)<q('.01') and Q(49,96)*PU/(q('.99')*D)<q('.026')
assert q('.026')+q('.33')<q('.36') and coslo(q('.36'))>Q(1,3)
print('UNIFORM d>=64 t>=48: ALL EXACT SCALAR BOUNDS PASS')
