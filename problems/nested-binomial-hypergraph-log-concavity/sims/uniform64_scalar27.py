#!/usr/bin/env python3
"""Exact scalar margins for t>=8, 64<=d<96. No floating decisions."""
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
def B8(x):return prod(1+x/k for k in range(1,9))
def g8(x):return sum(lo(1+x/k)-x/(x+k) for k in range(1,9))
p=Q(22,7);pl=q('3.14');D=Q(64);W=Q(8);K=q('2.3094');r=q('13.51');A=q('198.4');delta=q('.302')
assert K*K<Q(16,3) and K*W-Q(9,2)>13
assert Q(3,2)*Q(14,15)**2>q('1.306')
a=D/(3+Q(1,8));av=a*14/15;err=(Q(3,2)*p)**2/(a-Q(3,2)*p)
assert err<q('1.41')<pl/2
assert 1-err/av>q('.85') and (p+err)/(av-err)<q('.28')
assert 1+Q(3,2)*p/av<q('1.25')
assert (Q(1,4)+(p/D)**2)*q('1.99')**2<1
L=1-1/(8*q('1.99')**2)
assert Q(2,3)/(L*L*(1-1/(2*q('1.99')*L)))<1
assert 4*D/(4*D+p*p)>q('.9628')>q('.981')**2
assert (q('.0372')*2+q('.126'))/(2-q('.626'))<q('.15')
assert (p*3/D+1/(8*q('1.99')**2))/(q('.981')-q('.563')/q('1.99')-1/(8*q('1.99')**2))<q('.28')
assert (p/(2*W)+Q(1,72))/(q('.981')-q('.563')/3-Q(1,72))<q('.28')
assert 1+q('.563')/q('1.99')+1/(8*q('1.99')**2)<q('1.32')
assert pl*q('.85')**2/Q(3,2)>q('1.5')
a=8*D*19/Q('22.5')**2
assert (Q(3,2)*p)**2/(a-Q(3,2)*p)<pl/2
assert p*Q('22.5')**2/(8*D*18)<q('.173')
assert Q(3,2)*q('.173')<q('.26')
assert q('.173')*(1+q('.26')**2)<q('.185')
assert q('.185')**2/(1+Q(1,26)-q('.26'))<q('.044')
assert q('.185')**2/(1+Q(1,26)-q('.044'))<q('.035')
assert q('.185')/q('.965')<q('.2')
assert q('.85')*(D/4+2)>q('.965')*(K*W-Q(9,2))
assert q('.425')*W>q('.965')*K
for w in [W,q('9.8')]:assert 4*w>w*w/4+10
assert 4+p*p/D<q('2.04')**2 and W/q('2.04')>q('3.92')
assert Q(9,16)+1/(8*q('3.92'))<q('.595')
assert 1/q('2.04')-q('.595')/W>q('.415')
assert q('.415')**2*D*delta**2>1 and 1/pl+q('.595')/D<Q(1,3)
assert pl/q('2.04')**2-1/(8*q('3.92'))>q('.72')
assert 1/(1-q('.595')**2*delta**2)<q('1.018')**2
assert 1-q('.595')**2*delta**2>q('.983')**2
assert q('.31')-q('.31')**3/6>delta
assert q('.92')*g8(r)>hi(3*(r/q('.965')+Q(9,2))**2/16)+q('.04')*hi(r)+q('1.55')
assert q('.92')*g8(r)>hi(r)+3
assert q('.92')*8*(r/(r+8))**2>q('2.04')
r2=q('15.3')
assert q('.84')*g8(r2)>hi(4*(r2/q('.85')-2))+q('.04')*hi(r2)+q('1.55')
assert q('.84')*g8(r2)>hi(r2)+3
assert q('.84')*8*(r2/(r2+8))**2>r2/(r2-q('1.7'))+q('.04')
assert lo(q('.983'))-q('.018')>-q('.036')
lq=lo(q('.415'))+lo(D)/2
assert (8-q('.04'))*lq-hi(D)-q('.036')*8-q('.54')*hi(8)-q('2.55')>0
assert 7*lq-q('.036')*8-Q(3,2)*hi(8)-4>0
assert lq-q('.036')-Q(3,2)/8>0
for y,m,c in [(q('.5'),2,Q(80)),(q('.8'),4,Q(16))]:
    a=q('.965')*y
    assert B8(a*(K*W-Q(9,2)))>c*W**m
    assert 8*a*K*W/(a*K*W+8-a*Q(9,2))>m
    assert (q('.983')*y*q('.415')*8)**8*D**(4-m//2)/factorial(8)>c
assert B8(K*W-Q(13,2))>4*W**4
assert 8*K*W/(K*W+Q(3,2))>4
assert 8*(r/(r+8))**2>q('3.1') and 8/(1+delta)**2>q('3.1')
assert q('.85')**2/Q(3,2)>q('.69')**2
assert q('.415')**2*8/q('1.018')**2>q('.69')**2
assert 1-2*delta**2>q('.817') and 1-(2*q('.28'))**2/2>q('.84')
assert 1-(2*q('.2'))**2/2>=q('.92')
assert q('.817')/(2*(1+q('1.018')/3))>q('.30')
assert Q(1,2)-8*delta**2*(hi(2)-Q(1,2))>q('.30')
assert q('.817')/2/(1+q('1.018')/2)>q('.27')
assert Q(1,8)-2*delta**2*(hi(2)-Q(1,2))>q('.089')
assert hi(delta*q('1.018'))+q('1.018')<-q('.089')*q('1.018')**2
assert q('.84')/8>q('.089')
assert q('1.018')/(3*(1-q('.2')*q('1.018')))<q('.427')
assert q('.817')/2-q('.427')*q('.2')>q('.323')
assert 2*pl*A>q('35.2')**2
assert q('.427')/(q('35.2')*q('.323')**2)<q('.117')
assert 1/(q('1.23')-q('.117'))**2<q('.817')
L0=q('2.81');assert L0**2<q('.04')*A
assert 2*ehi(-q('.4085')*L0**2)/(2*q('.4085')*L0*q('2.5'))<q('.015')
assert ehi(Q(1,32))-1<q('.032')
assert 1/(1-ehi(-2*pl*q('1.5')*q('.5')))<q('1.01')
assert ehi(-2*pl*q('1.5')*q('.8'))/(1-ehi(-2*pl*q('1.5')*q('.8')))<q('.001')
assert q('.032')+q('.001')*q('1.032')<q('.034')
c=q('.30');C=Q(496);assert c*q('.04')-1/C>0
assert 2*q('1.01')*ehi(-(c*q('.04')-1/C)*A)/(2*c*L0*q('2.5'))<q('.068')
assert q('1.01')*ehi(-(c/4-1/C)*A)/(q('.27')*q('35.2'))<q('.001')
assert (1+hi(2*A))**2<A/4 and A>16
assert q('.089')-1/q('21.7')>q('.042')
assert A/5*ehi(-q('.042')*A)<q('.01')
assert hi(4)<q('1.39') and 2*D*ehi(-q('.16')*D)/3<q('.002')
assert q('.04')*D-2>Q(1,2) and r>9
assert 1+lo(r)/2-Q(1,7)>1
assert 6/(q('.69')*q('2.5'))<4
assert 4*ehi(-D)<q('.001') and 4*ehi(-q('.16')*D)<q('.001')
assert q('.117')+q('.015')+q('.034')*q('1.23')+q('.068')+q('.001')+q('.01')+q('.002')+2*q('.001')<q('.26')
assert (q('.703')-Q(2,3))**2>Q(2,3)/(8*D)
assert 1/(q('.703')+1/D)>q('1.39')>hi(4)
assert (Q(3,2)*p)**2/(q('1.306')*15-Q(3,2)*p)<pl/2
assert Q(3,2)*p/q('1.306')<q('3.61')
assert p/q('1.306')*(1+(q('3.61')/15)**2)<q('2.55')
assert p/q('1.306')*(1+(q('2.55')/15)**2)<q('2.48')
assert q('2.48')**2/(15-q('3.61'))<q('.55')
assert q('2.48')**2/(15-q('.55'))<q('.43')
assert q('2.48')**2+q('.43')**2<q('2.52')**2
assert q('2.52')**2/(15-q('2.52'))<q('.51')
assert Q(3,2)*q('2.52')**3/(3*(15-q('2.52')))+Q(3,4)*q('.51')**2+q('2.52')/(14-q('2.52'))<q('1.06')
assert 1-q('1.06')**2/2>q('.26')
assert 1-p*p/(8*D*D)>q('.999')
assert q('.563')*p/(q('.999')*D)+q('.31')<q('.34')
assert 1-q('.34')**2/2>q('.26')
print('PASS: exact uniform64 scalar margins for t>=8, 64<=d<96')
