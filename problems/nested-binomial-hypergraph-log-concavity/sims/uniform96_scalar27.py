#!/usr/bin/env python3
"""Exact scalar margins for the uniform 96<=d<128 proof. No floating decisions."""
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
p=Q(22,7);pl=q('3.14');D=Q(96);W=q('9.79');r=q('16.49');A=q('307.2');delta=q('.238')
assert W*W<D and 2*W-Q(7,2)>16
assert Q(3,2)*Q(17,18)**2>q('1.337')
a=D/(Q(7,2)+Q(1,6));av=a*17/18
err=(Q(3,2)*p)**2/(a-Q(3,2)*p)
assert err<q('1.04')<pl/2
assert 1-err/av>q('.91') and (p+err)/(av-err)<q('.18')
assert (pl-err)/Q(3,2)>q('1.4') and 1+(p+err)/av<q('1.17')
assert (q('.4')**2+(p/D)**2)*q('2.49')**2<1
L=1-1/(8*q('2.49')**2)
assert Q(2,3)/(L*L*(1-1/(2*q('2.49')*L)))<1
assert 4*D/(4*D+p*p)>q('.9749')>q('.987')**2
assert (q('.0251')*q('2.5')+q('.101'))/(q('2.5')-q('.634'))<q('.09')
assert (p*4/D+1/(8*q('2.49')**2))/(q('.987')-q('.584')/q('2.49')-1/(8*q('2.49')**2))<q('.21')
assert (p/(2*W)+Q(1,128))/(q('.987')-q('.584')/4-Q(1,128))<q('.21')
assert pl*q('.91')**2/Q(3,2)>q('1.4')
a=6*D*23/Q('25.5')**2
assert (Q(3,2)*p)**2/(a-Q(3,2)*p)<pl/2
assert p*Q('25.5')**2/(6*D*22)<q('.162')
assert Q(3,2)*q('.162')==q('.243')
assert q('.162')*(1+q('.243')**2)<q('.172')
assert q('.172')**2/(1+Q(1,22)-q('.243'))<q('.037')
assert q('.172')**2/(1+Q(1,22)-q('.037'))<q('.03')
assert q('.172')/q('.97')<q('.18')
assert (6*W/28)>2
assert q('.91')*22>q('.97')*(2*q('11.314')-Q(7,2)) and q('11.314')**2>128
assert 4+p*p/D<q('2.027')**2
assert W/q('2.027')>q('4.82')
assert Q(7,12)+1/(8*q('4.82'))<q('.61')
assert 1/q('2.027')-q('.61')/W>q('.43')
assert q('.43')**2*D*delta**2>1
assert 1/pl+q('.61')/D<Q(1,3)
assert pl/q('2.027')**2-1/(8*q('4.82'))>q('.73')
assert 1/(1-q('.61')**2*delta**2)<q('1.012')**2
assert 1-q('.61')**2*delta**2>q('.989')**2
for rr,rho,c in [(r,q('.97'),q('.935')),(q('20.02'),q('.91'),q('.91'))]:
    assert c*g6(rr)>hi((rr/rho+Q(7,2))**2/4)+q('.03')*hi(rr)+q('1.2')
    assert c*g6(rr)>hi(rr)+q('1.8')
    assert c*6*(rr/(rr+6))**2>q('2.03')
assert lo(q('.989'))-q('.012')>-q('.024')
lq=lo(q('.43'))+lo(D)/2
assert (6-q('.03'))*lq-hi(D)-q('.024')*6-q('.53')*hi(6)-q('2.2')>0
assert 5*lq-q('.024')*6-Q(3,2)*hi(6)-q('2.8')>0
assert lq-q('.024')-Q(3,2)/6>0
for y,m,c in [(q('.5'),2,Q(28)),(q('.8'),4,q('2.4'))]:
    a=q('.97')*y
    assert B6(a*(2*W-Q(7,2)))>c*W**m
    assert 6*(2*a*W)/(2*a*W+6-a*Q(7,2))>m
    assert (q('.989')*y*q('.43')*6)**6*D**(3-m//2)/720>c
assert B6(2*W-Q(11,2))>4*W**4
assert 6*2*W/(2*W+Q(1,2))>4
assert 6*(r/(r+6))**2>q('3.2') and 6/(1+delta)**2>q('3.2')
assert q('.91')**2/Q(3,2)>q('.74')**2
assert q('.43')**2*6/q('1.012')**2>q('.74')**2
assert 1-2*delta**2>q('.886') and 1-(2*q('.21'))**2/2>q('.91')
assert 1-(2*q('.18'))**2/2>q('.935')
assert q('.886')/(2*(1+q('1.012')/3))>q('.33')
assert Q(1,2)-8*delta**2*(hi(2)-Q(1,2))>q('.33')
assert q('.886')/2/(1+q('1.012')/2)>q('.29')
assert Q(1,8)-2*delta**2*(hi(2)-Q(1,2))>q('.103')
assert hi(delta*q('1.012'))+q('1.012')<-q('.103')*q('1.012')**2
assert q('.91')/8>q('.103')
assert q('1.012')/(3*(1-q('.2')*q('1.012')))<q('.424')
assert q('.886')/2-q('.424')*q('.2')>q('.358')
assert 2*pl*A>q('43.9')**2
assert q('.424')/(q('43.9')*q('.358')**2)<q('.076')
assert 1/(q('1.14')-q('.076'))**2<q('.886')
L0=q('3.5');assert L0**2<q('.04')*A
assert 2*ehi(-q('.443')*L0**2)/(2*q('.443')*L0*q('2.5'))<q('.002')
assert ehi(Q(1,1)/q('4.8'))-1<q('.232')
assert 1/(1-ehi(-2*pl*q('1.4')*q('.5')))<q('1.013')
assert ehi(-2*pl*q('1.4')*q('.8'))/(1-ehi(-2*pl*q('1.4')*q('.8')))<q('.001')
assert q('.232')+q('.001')*q('1.232')<q('.234')
c=q('.33');C=q('179.2');assert c*q('.04')-1/C>0
assert 2*q('1.013')*ehi(-(c*q('.04')-1/C)*A)/(2*c*L0*q('2.5'))<q('.035')
assert q('1.013')*ehi(-(c/4-1/C)*A)/(q('.29')*q('43.9'))<q('.001')
assert (1+hi(2*A))**2<A/4 and A>16
assert q('.103')-Q(1,16)>q('.04')
assert A/5*ehi(-q('.04')*A)<q('.001')
assert hi(3)<q('1.10') and 2*D*ehi(-q('.1')*D)/8<q('.002')
assert q('.03')*D-2>Q(3,4) and r>16
assert lo(r)/2-q('.4')>1
assert 4*ehi(-D)<q('.001') and 4*ehi(-q('.1')*D)<q('.001')
assert q('.076')+q('.002')+q('.234')*q('1.14')+q('.035')+4*q('.001')+q('.002')<q('.39')
assert (q('.701')-Q(2,3))**2>Q(2,3)/(6*D)
assert 1/(q('.701')+1/D)>q('1.4')>hi(4)
assert (Q(3,2)*p)**2/(q('1.337')*18-Q(3,2)*p)<pl/2
assert Q(3,2)*p/q('1.337')<q('3.53')
assert p/q('1.337')*(1+(q('3.53')/18)**2)<q('2.45')
assert p/q('1.337')*(1+(q('2.45')/18)**2)<q('2.4')
assert q('2.4')**2/(18-q('3.53'))<q('.4')
assert q('2.4')**2/(18-q('.4'))<q('.33')
assert q('2.4')**2+q('.33')**2<q('2.43')**2
assert q('2.43')**2/(18-q('2.43'))<q('.38')
assert Q(3,2)*q('2.43')**3/(3*(18-q('2.43')))+Q(3,4)*q('.38')**2+2*q('2.43')/(17-q('2.43'))<q('.91')
assert 1-q('.91')**2/2>q('.39')
assert 1-p*p/(8*D*D)>q('.999')
assert q('.584')*p/(q('.999')*D)+q('.241')<q('.27')
assert 1-q('.27')**2/2>q('.39')
print('PASS: exact improved uniform cutoff 96 margins (96<=d<128)')
