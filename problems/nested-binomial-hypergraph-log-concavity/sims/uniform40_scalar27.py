#!/usr/bin/env python3
"""Exact scalar margins for t>=24, 40<=d<48."""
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
def ehi(x):return exp_bounds(x)[1]
def B24(x):return prod(1+x/k for k in range(1,25))
def g24(x):return sum(lo(1+x/k)-x/(x+k) for k in range(1,25))
p=Q(22,7);pl=q('3.14');D=Q(40);W=q('6.324');r=q('12.545');A=Q(312);delta=q('.333')
assert W*W<D and 4*W-Q(25,2)>12
assert Q(3,2)*Q(13,14)**2>q('1.293')
assert D>4*p and q('1.7')*W>2*p*p*Q(25,24)/D
assert q('1.293')*14>q('1.7')*q('6.929') and q('6.929')**2>48
assert p/(D/(q('2.3')+Q(1,24))*Q(13,14))<q('.20')
assert q('.20')*(1+q('.21')**2)<q('.21') and q('.047')*(1-q('.047'))>q('.21')**2
assert q('.21')/q('.953')<q('.22') and 1+q('.21')**2<q('1.1')**2
assert (1/q('1.3')**2+(p/D)**2)*q('1.29')**2<1
L=1-1/(8*q('1.29')**2)
assert Q(2,3)/(L*L-1/(4*q('1.29')**2))<1
assert Q(25,48)+1/(8*q('1.3'))<q('.618') and 1/(8*q('1.3'))+1/(8*q('1.29'))<q('.194')
k=(p/D)**2
assert k*4*(4-3*q('.618'))<q('.194')
assert (k*q('1.3')**3+q('.194'))/(q('1.3')-q('.618'))<q('.31')
assert q('1.7')**2*D/(q('1.7')**2*D+p*p)>q('.921')>q('.959')**2
assert (q('.079')*2+q('.194'))/(2-q('.618'))<q('.31')
for a,b,c in [(q('1.29'),q('1.5'),q('.993')),(q('1.5'),Q(2),q('.987')),(Q(2),q('2.5'),q('.98'))]:
    assert 1-(p*b/D)**2>c*c
    assert (p*b/D+1/(8*a*a))/(c-q('.521')/a-1/(8*a*a))<q('.43')
assert (p/(q('1.7')*W)+Q(1,50))/(q('.959')-q('.521')/q('2.5')-Q(1,50))<q('.43')
assert 1+q('.521')/q('1.29')+1/(8*q('1.29')**2)<q('1.48')
assert pl*q('.69')**2/Q(3,2)>q('.99')
v=D/3+q('5.5')
assert p*(v+Q(25,2))**2/(24*D*v)<q('.172')
assert q('.172')*(1+q('.178')**2)<q('.178') and q('.035')*(1-q('.035'))>q('.178')**2
assert q('.178')/q('.965')<q('.19')
assert q('.69')*(48/Q(3)+q('5.5'))>q('.965')*(4*q('6.929')-Q(25,2))
assert 2*q('.69')*q('6.929')/3<4*q('.965')
assert q('1.7')**2+p*p/D<q('1.772')**2 and W/q('1.772')>q('3.56')
assert Q(25,48)+1/(8*q('3.56'))<q('.556')
assert 1/q('1.772')-q('.556')/W>q('.476')
assert q('.476')**2*D*delta**2>1 and 1/pl+q('.556')/D<Q(1,3)
assert pl/q('1.772')**2-1/(8*q('3.56'))>q('.96')
assert 1/(1-q('.556')**2*delta**2)<q('1.018')**2
assert 1-q('.556')**2*delta**2>q('.982')**2
assert q('.34')-q('.34')**3/6>delta
assert q('1.7')*W/q('1.772')**2>q('.556')
S24=lambda z:sum((z/(z+k))**2 for k in range(1,25))
r2=q('.69')*v
assert q('.927')*g24(r)>hi((r/q('.965')+Q(25,2))**2/16)+q('.06')*hi(r)+q('1.8')
assert q('.927')*g24(r)>hi(r)+3 and q('.927')*S24(r)>q('2.06')
assert q('.65')*g24(r2)>hi(3*(r2/q('.69')-q('5.5')))+q('.06')*hi(r2)+q('1.8')
assert q('.65')*g24(r2)>hi(r2)+3 and q('.65')*S24(r2)>r2/(r2-q('.69')*q('5.5'))+q('.06')
assert lo(q('.982'))-q('.018')>-q('.037')
lq=lo(q('.476'))+lo(D)/2
assert (24-q('.06'))*lq-hi(D)-q('.037')*24-q('.56')*hi(24)-q('2.8')>0
assert 23*lq-q('.037')*24-Q(3,2)*hi(24)-4>0
assert lq-q('.037')-Q(3,2)/24>0
for y,m,c in [(q('.5'),2,Q(18000)),(q('.8'),4,Q(65000))]:
    a=q('.965')*y
    assert B24(a*(4*W-Q(25,2)))>c*W**m
    assert 24*a*4*W/(a*4*W+24-a*Q(25,2))>m
    assert (q('.982')*y*q('.476')*24)**24*D**(12-m//2)/factorial(24)>c
assert B24(4*W-Q(29,2))>4*W**4
assert 24*4*W/(4*W+Q(19,2))>4
assert S24(r)>q('7.8') and 24/(1+delta)**2>q('13.5')
assert q('.69')**2/Q(3,2)>q('.56')**2
assert q('.476')**2*24/q('1.018')**2>q('.56')**2
assert 1-2*delta**2>q('.65') and 1-q('.86')**2/2+q('.86')**4/24-q('.86')**6/720>q('.65')
assert 1-q('.38')**2/2>q('.927') and 1-8*delta**2>0
assert q('.65')/(2*(1+q('1.018')/3))>q('.242')
assert Q(1,2)-8*delta**2*(hi(2)-Q(1,2))>q('.242')
assert q('.65')/2/(1+q('1.018')/2)>q('.215')
assert Q(1,8)-2*delta**2*(hi(2)-Q(1,2))>q('.06')
assert hi(delta*q('1.018'))+q('1.018')<-q('.06')*q('1.018')**2
assert q('1.018')/(3*(1-q('.2')*q('1.018')))<q('.427')
assert q('.65')/2-q('.427')*q('.2')>q('.239')
assert 2*pl*A>q('44.2')**2
assert q('.427')/(q('44.2')*q('.239')**2)<q('.17')
assert 1/(q('1.42')-q('.17'))**2<q('.65')
L0=q('3.53');assert L0**2<q('.04')*A
assert 2*ehi(-q('.325')*L0**2)/(2*q('.325')*L0*q('2.5'))<q('.007')
assert ehi(Q(1,130000))-1<q('.000008')
assert 1/(1-ehi(-2*pl*q('.99')*q('.5')))<q('1.05')
assert ehi(-2*pl*q('.99')*q('.8'))/(1-ehi(-2*pl*q('.99')*q('.8')))<q('.007')
assert q('.000008')+q('.007')*q('1.000008')<q('.008')
c=q('.242');C=Q(280800);assert c*q('.04')-1/C>0
assert 2*q('1.05')*ehi(-(c*q('.04')-1/C)*A)/(2*c*L0*q('2.5'))<q('.025')
assert q('1.05')*ehi(-(c/4-1/C)*A)/(q('.215')*q('44.2'))<q('.001')
assert (1+hi(2*A))**2<A/4 and A>16
assert q('.65')/8-1/(8*q('7.8'))>q('.065')
assert q('.06')-1/(8*q('13.5'))>q('.05')
assert A/5*ehi(-q('.05')*A)<q('.001')
assert hi(q('4.5'))<q('1.51') and 2*D*ehi(-q('.29')*D)<q('.001')
assert q('.06')*D>2 and r>1
assert 1+lo(r)/2-Q(1,8)>1 and 6/(q('.56')*q('2.5'))<5
assert 5*ehi(-D)<q('.001') and 5*ehi(-q('.29')*D)<q('.001')
assert q('.17')+q('.007')+q('.008')*q('1.42')+q('.025')+q('.001')+q('.001')+q('.001')+2*q('.001')<q('.22')
assert (q('.694')-Q(2,3))**2>Q(2,3)/(24*D)
assert 1/(q('.694')+1/D)>q('1.39')>hi(4)
assert p/(q('1.293')*14)<q('.174') and q('.174')*(1+q('.18')**2)<q('.18')
assert p/q('1.293')*(1+q('.18')**2)<q('2.51')
assert q('.034')*(1-q('.034'))>q('.18')**2
assert q('2.51')**2/(14*(1-q('.034')))<q('.47')
assert q('2.51')**2+q('.47')**2<q('2.56')**2
assert q('2.56')**2/(14-q('2.56'))<q('.574')
assert Q(3,2)*q('2.56')**3/(3*(14-q('2.56')))+Q(3,4)*q('.574')**2+q('2.51')/(13-q('.47'))<q('1.19')
assert 1-q('1.19')**2/2>q('.22')
assert 1-p*p/(8*D*D)>q('.999')
assert q('.521')*p/(q('.999')*D)+q('.34')<q('.39')
assert 1-q('.39')**2/2>q('.22')
print('PASS: exact uniform40 scalar margins for t>=24, 40<=d<48')
