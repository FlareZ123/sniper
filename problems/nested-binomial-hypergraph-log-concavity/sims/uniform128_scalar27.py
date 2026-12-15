#!/usr/bin/env python3
"""Exact scalar margins for the uniform d>=128 proof. No floating decisions."""
from fractions import Fraction as Q
from math import prod, factorial

def q(x): return Q(str(x))
def exp_bounds(x):
    x=Q(x)
    if x<0:
        l,u=exp_bounds(-x);return 1/u,1/l
    m=max(1,(x.numerator+x.denominator-1)//x.denominator)
    y=x/m;s=sum(y**j/factorial(j) for j in range(41))
    u=s+2*y**41/factorial(41)
    return s**m,u**m
def log_unit(x):
    assert 1<=x<=2
    a=(x-1)/(x+1);s=2*sum(a**(2*j+1)/(2*j+1) for j in range(40))
    return s,s+2*a**81/(81*(1-a*a))
def log_bounds(x):
    x=Q(x);assert x>0
    if x<1:
        l,u=log_bounds(1/x);return -u,-l
    m=0
    while x>2:x/=2;m+=1
    l,u=log_unit(x);a,b=log_unit(Q(2))
    return l+m*a,u+m*b
def lo(x):return log_bounds(x)[0]
def hi(x):return log_bounds(x)[1]
def elo(x):return exp_bounds(x)[0]
def ehi(x):return exp_bounds(x)[1]
def B6(x):return prod(1+x/k for k in range(1,7))
def g6(x):return sum(lo(1+x/k)-x/(x+k) for k in range(1,7))

p=Q(22,7);pl=q('3.14');D=Q(128);W=q('11.31');r=q('18.4');A=q('435.2');delta=q('.201')
assert W*W<D and 2*W-Q(7,2)>19
assert Q(3,2)*Q(20,21)**2>q('1.36')
assert D/(Q(7,2)+Q(1,6))>q('34.9')
a=q('34.9')*20/21
assert (Q(3,2)*p)**2/(q('34.9')-Q(3,2)*p)<q('.74')<pl/2
assert (p+q('.74'))/(a-q('.74'))<q('.12')
assert 1+(p+q('.74'))/a<q('1.12')
assert 1-q('.74')/a>q('.92') and (pl-q('.74'))/Q(3,2)>q('1.59')
assert (q('.4')**2+(p/D)**2)*q('2.49')**2<1
L=1-1/(8*q('2.49')**2)
assert Q(2,3)/(L*L*(1-1/(2*q('2.49')*L)))<1
assert 4*D/(4*D+p*p)>q('.981')>q('.990')**2
assert (q('.019')*q('2.5')+q('.101'))/(q('2.5')-q('.634'))<q('.08')
assert q('.584')>Q(7,12) and 1/(8*q('2.49'))<q('.051')
assert (p*4/D+1/(8*q('2.49')**2))/(q('.990')-q('.584')/q('2.49')-1/(8*q('2.49')**2))<q('.18')
assert p/(2*W)<q('.139')
assert (q('.139')+Q(1,128))/(q('.990')-q('.584')/4-Q(1,128))<q('.18')
assert pl*q('.92')**2/Q(3,2)>q('1.59')
assert Q(3,2)*(Q(21,20)/q('.92'))**2<2
assert 4+p*p/D<q('2.02')**2
assert W/q('2.02')>q('5.59')
assert Q(7,12)+1/(8*q('5.59'))<q('.606')
assert 1/q('2.02')-q('.606')/W>q('.44')
assert q('.44')**2*D*delta**2>1
assert 1/pl+q('.606')/D<Q(1,3)
assert pl/q('2.02')**2-1/(8*q('5.59'))>q('.74')
assert 1/(1-q('.61')**2*delta**2)<q('1.01')**2
assert 1-q('.61')**2*delta**2>q('.99')**2
assert q('.93')*g6(r)>hi(2*r*(r+6)/6)+q('.03')*hi(r)+q('1.2')
assert q('.93')*g6(r)>hi(r)+q('1.8')
assert q('.93')*6*(r/(r+6))**2>q('2.03')
assert lo(q('.44')*q('.99'))-q('.01')>-q('.843')
assert (3-q('1.03'))*lo(D)-q('.843')*6-q('.53')*hi(6)-q('2.2')+q('.03')*lo(3)>0
assert 2*lo(D)-q('.843')*6-Q(3,2)*hi(6)-q('2.8')+lo(3)>0
assert lo(D)/2-q('.843')-Q(3,2)/6>0
for y,m,c in [(q('.5'),2,Q(35)),(q('.8'),4,q('2.4'))]:
    a=q('.92')*y
    assert B6(a*(2*W-Q(7,2)))>c*W**m
    assert 6*(2*a*W)/(2*a*W+6-a*Q(7,2))>m
    assert (q('.99')*y*q('.44')*6)**6*D**(3-m//2)/720>c
assert B6(2*W-Q(11,2))>6*W**4
assert 6*2*W/(2*W+Q(1,2))>4
assert 6*(r/(r+6))**2>q('3.4') and 6/(1+delta)**2>q('3.4')
assert q('.92')**2/Q(3,2)>q('.75')**2
assert q('.44')**2*6/q('1.01')**2>q('.75')**2
assert 1-2*delta**2>q('.919') and 1-2*(2*delta)**2>q('.676')
assert 1-(2*q('.18'))**2/2>q('.935')
assert q('.919')/(2*(1+q('1.01')/3))>q('.335')
assert q('.676')/2>q('.335')
assert q('.919')/2/(1+q('1.01')/2)>q('.30')
assert Q(1,8)-2*delta**2*(hi(2)-Q(1,2))>q('.109')
assert hi(delta*q('1.01'))+q('1.01')<-q('.109')*q('1.01')**2
assert q('.935')/8>q('.109')
assert q('1.01')/(3*(1-q('.2')*q('1.01')))<q('.423')
assert q('.919')/2-q('.423')*q('.2')>q('.374')
assert 2*pl*A>52**2
assert q('.423')/(52*q('.374')**2)<q('.059')
assert 1/(q('1.105')-q('.059'))**2<q('.919')
L0=q('4.17');assert L0**2<q('.04')*A
assert 2*ehi(-q('.4595')*L0**2)/(2*q('.4595')*L0*q('2.5'))<q('.001')
assert 2*pl>q('2.5')**2
assert ehi(Q(1,1)/q('4.8'))-1<q('.232')
assert 1/(1-ehi(-2*pl*q('1.59')*q('.5')))<q('1.007')
assert ehi(-2*pl*q('1.59')*q('.8'))/(1-ehi(-2*pl*q('1.59')*q('.8')))<q('.001')
assert q('.232')+q('.001')*q('1.232')<q('.234')
assert q('.335')-1/(238*q('.04'))>q('.229')
assert 2*q('1.007')*ehi(-q('.229')*L0**2)/(2*q('.229')*L0*q('2.5'))<q('.009')
assert q('1.007')*ehi(-(q('.335')/4-Q(1,238))*A)/(q('.30')*52)<q('.001')
assert (1+hi(2*A))**2<A/4 and A>16
assert q('.109')-Q(1,17)>q('.05')
assert A/5*ehi(-q('.05')*A)<q('.001')
assert hi(3)<q('1.10') and 2*D*ehi(-q('.1')*D)<q('.001')
assert q('.03')*D>2 and r>1
assert lo(r)/2-q('.2')-q('.2')>1
assert 4*ehi(-D)<q('.001') and 4*ehi(-q('.1')*D)<q('.001')
assert q('.059')+q('.001')+q('.234')*q('1.105')+q('.009')+4*q('.001')<q('.34')
assert (q('.697')-Q(2,3))**2>Q(2,3)/(6*D)
assert 1/(q('.697')+1/D)>q('1.41')>hi(4)
assert (Q(3,2)*p)**2/(q('1.36')*21-Q(3,2)*p)<pl/2
assert Q(3,2)*p/q('1.36')<q('3.47')
for x,y in [('3.47','3.00'),('3.00','2.812'),('2.812','2.75')]:
    assert p/q('1.36')+q(x)**2/(21-q(x))<q(y)
assert q('2.75')**2/(21-q('2.75'))<q('.415')
assert Q(3,2)*q('2.75')**3/(3*(21-q('2.75')))+Q(3,4)*q('.415')**2+2*q('2.75')/(20-q('2.75'))<q('1.03')
assert 1-q('1.03')**2/2>q('.34')
assert 1-p*p/(8*D*D)>q('.999')
assert q('.584')*p/(q('.999')*D)+q('.204')<q('.22')
assert 1-q('.22')**2/2>q('.34')
print('PASS: exact saddle, entropy, falling product, complex endpoint, Gaussian, Poisson error and seam margins for d>=128')
