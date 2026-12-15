#!/usr/bin/env python3
"""Exact scalar bounds for the uniform d>=160 saddle proof. Standard library only."""
from fractions import Fraction as Q
from math import isqrt

def q(x): return Q(str(x))
W=q('12.64'); R=q('20.8'); D=160; T=6; M=D*T; A=q('3.6')*D
PL=q('3.14'); PU=Q(22,7)
assert W*W < D

def lo_sqrt(x):
    x=Q(x); k=1<<80
    return Q(isqrt(x.numerator*k*k//x.denominator),k)
def hi_sqrt(x): return lo_sqrt(x)+Q(1,1<<80)
def log_unit(x):
    assert 1<=x<=2
    z=(x-1)/(x+1); n=64
    s=2*sum((z**(2*j+1)/Q(2*j+1) for j in range(n)),Q(0))
    return s,s+2*z**(2*n+1)/((2*n+1)*(1-z*z))
def log_bounds(x):
    x=Q(x); assert x>0
    k=0
    while x>2: x/=2; k+=1
    while x<1: x*=2; k-=1
    l,h=log_unit(x); l2,h2=log_unit(Q(2))
    return (l+k*l2,h+k*h2) if k>=0 else (l+k*h2,h+k*l2)
def ll(x): return log_bounds(x)[0]
def lu(x): return log_bounds(x)[1]
def ep_lo(x):
    x=Q(x); assert x>=0
    t=s=Q(1)
    for i in range(1,201): t=t*x/i; s+=t
    return s
def ep_hi(x):
    x=Q(x); assert 0<=x<201
    t=s=Q(1)
    for i in range(1,201): t=t*x/i; s+=t
    return s+t*x/201/(1-x/202)
def en(x): return 1/ep_lo(x)
def coslo(x): return 1-x*x/2+x**4/24-x**6/720

def B6(x):
    v=Q(1)
    for k in range(1,7): v*=1+x/k
    return v

# Seam: Jensen over first six, log-concavity, support.
assert 2*W-q('3.5')>21
assert Q(3,2)*Q(22,23)**2>q('1.37')
assert hi_sqrt(Q(2,3)/M)+Q(2,3)<q('.694')
assert 1/(q('.694')+Q(1,D))>q('1.42')>lu(4)
assert hi_sqrt(Q(2,3)*M)+1<T*(D-1)/2
assert B6(2*W-q('5.5'))>W*W
assert 6*2*W/(2*W+6)>2
print('seam/support PASS')

# Upper disk and centered construction, overlap, near/far geometry.
assert q('3.2')*W/(1+q('3.2')/W)**2>22
assert D*Q(22,23)*Q(6,13)>22
assert q('1.37')*22>22
assert q('1.4')*PU/22<=q('.2')
assert (q('1.4')*PU)**2/(22*q('.8'))<=q('1.1')<q('.4')*PL
assert 1-q('1.1')/22>=q('.95')
assert (PU+q('1.1'))/(22-q('1.1'))<q('.205')
assert (PL-q('1.1'))/q('1.5')>q('1.32')
assert 1+(PU+q('1.1'))/22<q('1.2')
assert q('1.5')*((1+Q(1,22))/q('.95'))**2<q('1.9')
assert q('3.2')**2+PU**2/D<q('3.213')**2
Q0=W/q('3.213'); L=1-1/(8*Q0**2)
assert Q0>q('3.93') and Q(2,3)/(L**2*(1-1/(2*Q0*L)))<q('.8')
assert q('3.2')/(2*W)<q('.127') and q('3.2')**2/(8*D)<=q('.008')
assert 1/(1-q('.127'))<q('1.146')
assert 1/(1+q('.127')+q('.008'))>q('.881')
assert 1+q('.146')*q('.119')<q('1.018')
assert q('1.018')*(PU+q('3.2')**2*(q('3.213')+q('3.2'))/(8*W))<q('1.4')*PL
assert (2*W)**2/(4*W**2+PU**2)>q('.99')**2
assert Q(7,12)+1/(8*Q0)<q('.62')
assert q('.99')-q('.62')/Q0>q('.832')
assert (PU/(2*W)+1/(8*Q0**2))/q('.832')<q('.205')
assert (PL/q('3.213')**2-q('.032'))*T>q('1.32')
assert q('1.9')*6*(1/q('3.213')**2-q('.24')/(q('3.213')*W)-q('.2356')/W**2)>1
assert PU**2/8+(q('3.213')+q('3.2'))/8<q('2.04')
assert 22-q('2.04')*6/W>R
assert q('.95')*22>R
assert 8*(W/q('3.213')-q('.62'))>R
assert q('.1')*W+q('.1')>=q('12.24')/W
assert 8*(q('.99')*W/q('3.213')-q('.62'))>q('1.9')*W-q('3.6')
assert q('.99')*8/q('3.213')>q('1.9')
assert 4+PU**2/D<q('2.02')**2
assert Q(7,12)+q('2.02')/(8*W)<q('.61')
assert 1/(W/q('2.02')-q('.61'))<q('.178')
assert 1/q('2.02')-q('.61')/W>q('.446')
assert (1+q('.61')/(W/q('2.02')))/PL<Q(1,2)
assert 1-Q(7,12)*2/W-q('2.02')**2/(8*D)>0
assert q('2.02')**2/(8*D)<q('.004')
assert PL/q('2.02')**2-q('2.02')/(8*W)>q('.74')
assert D*q('.1')/(q('.1')**2+PU**2)>q('.61')
assert 2*W/(4+PU**2/D)>q('.61')
assert q('.1')**2+PU**2<q('3.15')**2
assert 1/(D/q('3.15')-q('.61'))<q('.02')
assert 1-2*q('1.22')*q('.02')**2>q('.999')**2
assert q('.999')*(D/q('3.15')-q('.61'))>q('.446')*W
# Last inequality remains true as d grows, because linear vs sqrt.
assert q('.999')*2*W/q('3.15')>q('.446')
print('saddle geometry and overlap PASS')

# Entropy. All logs enclosed by rational atanh series.
assert coslo(q('.205'))>q('.979')
assert coslo(q('.41'))>q('.917')>q('.91')
assert Q(8,27)/q('.9895')**2*q('.021')<q('.007')
assert ll(3)-Q(2,3)>q('.43') and ll(2)-Q(1,2)>q('.19')
assert q('.91')*(q('.43')*(R/2-1)+q('.19')*(R/2-1))>0
# r<=t, hence r>=d/3.8; first half and second half yield .91*(.31*r-.62).
assert q('.91')*(q('.31')*(D/q('3.8'))-q('.62'))>q('.26')*(D/q('3.8'))
assert q('.26')*42>lu(q('3.8'))+q('1.02')*lu(42)+q('1.8')
assert q('.26')>q('1.02')/42
assert lu(q('1.9'))<q('.642')
# r>=t, use a=max(1,R/t); exact endpoint entropy margins.
def fg(t,a):
    f=(t-q('2.02'))*ll(a)-q('1.52')*lu(t)-q('3.442')-lu(1+1/a)+(t+1)/(a+1)-q('.007')*t
    g=(t-1)*ll(a)-q('1.5')*lu(t)-q('2.8')+(t+1)/(a+1)-q('.007')*t
    return f,g
for t in (Q(6),R):
    f,g=fg(t,R/t); assert f>0 and g>0
    print('near entropy endpoint',float(t),float(f),float(g))
assert 2*R*(R-1)/(R+R)**3*R<q('.3') # max t/(t+R)^3 at t=R/2; check next stronger bound
assert 2*R*(R-1)*(R/2)/(q('1.5')*R)**3<q('.3')
assert q('.5')-q('.007')-q('1.52')/R>0
assert ll(q('.446'))-q('.004')>-q('.82')
farF=(3-q('1.02'))*ll(D)-q('.82')*6-q('.52')*lu(6)-q('2.8')+q('.02')*ll(2)
farG=(3-1)*ll(D)-q('.82')*6-q('1.5')*lu(6)-q('2.8')+ll(2)
assert farF>0 and farG>0
assert ll(D)/2-q('.82')-q('1.5')/6>0
print('far entropy endpoint',float(farF),float(farG))

# Product and variance bounds.
for y,power,coef in [(q('.5'),2,50),(q('.8'),4,3)]:
    assert B6(y*(q('1.9')*W-q('3.6')))>coef*W**power
    assert 6*y*q('1.9')*W/(y*q('1.9')*W+6)>power
assert q('1.32')**6*D**2/720>50
assert q('2.112')**6*D/720>3
assert 6*(R/(R+6))**2>q('3.6')
assert 6/(1+q('.178'))**2>q('3.6')
assert 1/(1-q('.178'))<q('1.22')
assert 1/(1-q('.178'))**2<q('1.481')
assert q('.178')<q('.205')-q('.205')**3/6
assert q('.375')<W/4 and q('.58')<W/4
assert q('.64')**2 < q('.8')**2/q('1.5')
assert 6*(1/q('3.213')-q('.62')/W)**2>q('.64')**2
assert 6*q('.446')**2/q('1.481')>q('.64')**2
print('product/variance PASS')

# Gaussian curvature and tails.
assert 1-2*(q('.178')/q('.5'))**2>q('.74')
assert q('.917')/q('1.5')**2>q('.36')
assert (1-2*q('.178')**2)/(1+q('.5')*q('1.22'))**2>q('.36')
assert 1-2*(q('.178')/q('.4'))**2>0
assert lu(q('.578')/q('1.178'))+q('.6')*q('1.004')<-q('.109')
assert lu(q('.178')/q('.822'))+q('1.004')<-q('.109')
assert q('.109')/q('1.481')>q('.073')
assert q('1.22')/(3*(1-q('.2')*q('1.22')))<q('.54')
assert q('.917')/2-q('.54')*q('.2')>q('.35')
assert q('.54')/(lo_sqrt(2*PL*A)*q('.35')**2)<q('.074')
Z=q('.2')*lo_sqrt(A)
assert 2*en(q('.917')*Z*Z/2)/(q('.917')*Z*lo_sqrt(2*PL))<q('.001')
assert 1/lo_sqrt(q('.917'))+q('.074')<q('1.12')
assert ep_lo(2*PL*q('1.32')*q('.5'))>1+1/q('.03')
assert ep_lo(2*PL*q('1.32')*q('.8'))>501
assert ep_hi(Q(1,6))<q('1.182')
assert q('.182')+q('1.182')*q('.002')<q('.185')
left=q('1.03')*en((q('.37')*q('.04')-Q(1,360))*A)/(lo_sqrt(2*PL)*2*q('.37')*q('.2')*lo_sqrt(A))
right=q('1.03')*q('1.182')*en(q('.18')*q('.04')*A)/(lo_sqrt(2*PL)*2*q('.18')*q('.2')*lo_sqrt(A))
outer=q('1.03')*q('1.182')*en(q('.045')*A)/(q('.18')*lo_sqrt(2*PL*A))
assert left<q('.001') and right<q('.005') and outer<q('.001')
assert 1+lu(2*A)<lo_sqrt(A)/2
assert 1/4>1/lo_sqrt(A) # derivative of sqrt(A)/2-log(2A) positive
assert q('.073')-Q(1,36)>q('.045')
assert A*en(q('.045')*A)/q('4.8')<q('.001')
assert q('.045')*A>1
assert lu(q('5.5'))<q('1.71')
assert q('.02')*D>2 and 2*D*en(q('.09')*D)<q('.001')
assert q('.09')*D>1
assert 6/(q('.64')*lo_sqrt(2*PL))<4
assert ll(R)/2-q('.3')>q('1.2')
assert 4*en(q('1.2')*D)<q('.001') and 4*en(q('.09')*D)<q('.001')
err=q('.074')+q('.001')+q('.185')*q('1.12')+q('.006')+5*q('.001')
assert err<Q(1,3)
print('integral relative error bound',float(err))

# Seam phase, bootstrap exact radii and centered symmetry.
rho=q('1.4')*PU/q('1.37')
z=rho
for _ in range(3): z=PU/q('1.37')+z*z/(23-z)
assert z<q('2.66')
assert z*z/(23-z)<q('.36')
assert q('1.5')*z**3/(3*(23-z))<q('.464')
assert z/(22-z)<q('.138')
assert q('.464')+q('.75')*q('.36')**2+2*q('.138')<q('.9')
assert coslo(q('.9'))>q('.6')
assert PU**2/(8*D**2)<q('.01')
assert Q(7,12)*PU/(q('.99')*D)<q('.012')
assert q('.012')+q('.205')<q('.22')
assert coslo(q('.22'))>Q(1,3)
print('phase seam PASS')
print('UNIFORM d>=160: ALL EXACT SCALAR BOUNDS PASS')
