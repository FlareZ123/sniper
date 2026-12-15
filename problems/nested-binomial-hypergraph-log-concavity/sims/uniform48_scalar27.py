#!/usr/bin/env python3
"""Exact scalar margins for t>=16, 48<=d<64. No floating decisions."""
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
def B16(x):return prod(1+x/k for k in range(1,17))
def g16(x):return sum(lo(1+x/k)-x/(x+k) for k in range(1,17))
p=Q(22,7);pl=q('3.14');D=Q(48);W=q('6.928');K=q('3.2659');r=q('14.3');A=Q(168);delta=q('.337')
assert W*W<D and K*K<Q(32,3) and K*W-Q(17,2)>14
assert Q(3,2)*Q(15,16)**2>q('1.318')
a=D/(Q(5,2)+Q(1,16));av=a*15/16;err=(q('1.7')*p)**2/(a-q('1.7')*p)
assert err<q('2.14')<q('.7')*pl
assert 1-err/av>q('.715') and (p+err)/(av-err)<q('.4')
assert 1+q('1.7')*p/av<q('1.31')
assert (Q(4,9)+(p/D)**2)*q('1.49')**2<1
L=1-1/(8*q('1.49')**2)
assert Q(2,3)/(L*L-1/(4*q('1.49')**2))<1
assert q('1.9')**2*D/(q('1.9')**2*D+p*p)>q('.946')>q('.972')**2
assert (q('.054')*q('1.5')+q('.168'))/(q('1.5')-q('.615'))<q('.285')
assert (p*q('2.5')/D+1/(8*q('1.49')**2))/(q('.972')-q('.532')/q('1.49')-1/(8*q('1.49')**2))<q('.4')
assert (p/(q('1.9')*W)+Q(1,50))/(q('.972')-q('.532')/q('2.5')-Q(1,50))<q('.4')
assert 1+q('.532')/q('1.49')+1/(8*q('1.49')**2)<q('1.42')
assert pl*q('.715')**2/Q(3,2)>q('1.06')
a=16*D*21/Q('28.5')**2
assert (Q(3,2)*p)**2/(a-Q(3,2)*p)<pl/2
assert p*Q('28.5')**2/(16*D*20)<q('.167')
assert Q(3,2)*q('.167')<q('.251')
assert q('.167')*(1+q('.251')**2)<q('.178')
assert q('.178')**2/(1+Q(1,25)-q('.251'))<q('.041')
assert q('.178')**2/(1+Q(1,25)-q('.041'))<q('.034')
assert q('.178')/q('.966')<q('.19')
assert q('.715')*(D/3+4)>q('.966')*(K*W-Q(17,2))
assert 2*q('.715')*W/3>q('.966')*K
for w in [W,Q(8)]:assert 16*w>q('1.9')*(w*w/3+20)
assert q('1.9')**2+p*p/D<q('1.954')**2 and W/q('1.954')>q('3.54')
assert Q(17,32)+1/(8*q('3.54'))<q('.567')
assert 1/q('1.954')-q('.567')/W>q('.429')
assert q('.429')**2*D*delta**2>1 and 1/pl+q('.567')/D<Q(1,3)
assert pl/q('1.954')**2-1/(8*q('3.54'))>q('.78')
assert 1/(1-q('.567')**2*delta**2)<q('1.02')**2
assert 1-q('.567')**2*delta**2>q('.98')**2
assert q('.35')-q('.35')**3/6>delta
r1=q('14.49')
assert q('.927')*g16(r1)>hi(3*(r1/q('.966')+Q(17,2))**2/32)+q('.05')*hi(r1)+q('1.85')
assert q('.927')*g16(r1)>hi(r1)+3
assert q('.927')*16*(r1/(r1+16))**2>q('2.05')
assert q('.69')*g16(r)>hi(3*(r/q('.715')-4))+q('.05')*hi(r)+q('1.85')
assert q('.69')*g16(r)>hi(r)+3
assert q('.69')*16*(r/(r+16))**2>r/(r-q('2.86'))+q('.05')
assert lo(q('.98'))-q('.02')>-q('.041')
lq=lo(q('.429'))+lo(D)/2
assert (16-q('.05'))*lq-hi(D)-q('.041')*16-q('.55')*hi(16)-q('2.85')>0
assert 15*lq-q('.041')*16-Q(3,2)*hi(16)-4>0
assert lq-q('.041')-Q(3,2)/16>0
for y,m,c in [(q('.5'),2,Q(4000)),(q('.8'),4,Q(5000))]:
    a=q('.966')*y
    assert B16(a*(K*W-Q(17,2)))>c*W**m
    assert 16*a*K*W/(a*K*W+16-a*Q(17,2))>m
    assert (q('.98')*y*q('.429')*16)**16*D**(8-m//2)/factorial(16)>c
assert B16(K*W-Q(21,2))>4*W**4
assert 16*K*W/(K*W+Q(11,2))>4
assert 16*(r/(r+16))**2>q('3.5') and 16/(1+delta)**2>q('8.9')
assert q('.715')**2/Q(3,2)>q('.58')**2
assert q('.429')**2*16/q('1.02')**2>q('.58')**2
assert 1-2*delta**2>q('.69') and 1-q('.8')**2/2+q('.8')**4/24-q('.8')**6/720>q('.69')
assert 1-q('.38')**2/2>q('.927') and 1-8*delta**2>0
assert q('.69')/(2*(1+q('1.02')/3))>q('.255')
assert Q(1,2)-8*delta**2*(hi(2)-Q(1,2))>q('.255')
assert q('.69')/2/(1+q('1.02')/2)>q('.228')
assert Q(1,8)-2*delta**2*(hi(2)-Q(1,2))>q('.045')
assert hi(delta*q('1.02'))+q('1.02')<-q('.045')*q('1.02')**2
assert q('1.02')/(3*(1-q('.2')*q('1.02')))<q('.428')
assert q('.69')/2-q('.428')*q('.2')>q('.259')
assert 2*pl*A>q('32.4')**2
assert q('.428')/(q('32.4')*q('.259')**2)<q('.198')
assert 1/(q('1.41')-q('.198'))**2<q('.69')
L0=q('2.59');assert L0**2<q('.04')*A
assert 2*ehi(-q('.345')*L0**2)/(2*q('.345')*L0*q('2.5'))<q('.045')
assert ehi(Q(1,10000))-1<q('.00011')
assert 1/(1-ehi(-2*pl*q('1.06')*q('.5')))<q('1.04')
assert ehi(-2*pl*q('1.06')*q('.8'))/(1-ehi(-2*pl*q('1.06')*q('.8')))<q('.005')
assert q('.00011')+q('.005')*q('1.00011')<q('.006')
c=q('.255');C=Q(28000);assert c*q('.04')-1/C>0
assert 2*q('1.04')*ehi(-(c*q('.04')-1/C)*A)/(2*c*L0*q('2.5'))<q('.115')
assert q('1.04')*ehi(-(c/4-1/C)*A)/(q('.228')*q('32.4'))<q('.001')
assert (1+hi(2*A))**2<q('.55')**2*A and A>16
assert q('.69')/8-1/q('31.5')>q('.054')
assert A/q('4.5')*ehi(-q('.054')*A)<q('.005')
Af=q('8.9')*D
assert q('.045')-1/(9*q('8.9'))>q('.032')
assert Af/q('4.5')*ehi(-q('.032')*Af)<q('.001')
assert hi(5)<q('1.61') and 2*D*ehi(-q('.24')*D)<q('.001')
assert q('.05')*D>2 and r>1
assert 1+lo(r)/2-Q(1,9)>1
assert 6/(q('.58')*q('2.5'))<5
assert 5*ehi(-D)<q('.001') and 5*ehi(-q('.24')*D)<q('.001')
assert q('.198')+q('.045')+q('.006')*q('1.41')+q('.115')+q('.001')+q('.005')+q('.001')+q('.001')+2*q('.001')<q('.38')
assert (q('.697')-Q(2,3))**2>Q(2,3)/(16*D)
assert 1/(q('.697')+1/D)>q('1.39')>hi(4)
assert (Q(3,2)*p)**2/(q('1.318')*16-Q(3,2)*p)<pl/2
assert Q(3,2)*p/q('1.318')<q('3.58')
assert p/q('1.318')*(1+(q('3.58')/16)**2)<q('2.51')
assert p/q('1.318')*(1+(q('2.51')/16)**2)<q('2.45')
assert q('2.45')**2/(16-q('3.58'))<q('.49')
assert q('2.45')**2/(16-q('.49'))<q('.39')
assert q('2.45')**2+q('.39')**2<q('2.49')**2
assert q('2.49')**2/(16-q('2.49'))<q('.46')
assert Q(3,2)*q('2.49')**3/(3*(16-q('2.49')))+Q(3,4)*q('.46')**2+q('2.49')/(15-q('2.49'))<q('.94')
assert 1-q('.94')**2/2>q('.38')
assert 1-p*p/(8*D*D)>q('.999')
assert q('.532')*p/(q('.999')*D)+q('.35')<q('.39')
assert 1-q('.39')**2/2>q('.38')
print('PASS: exact uniform48 scalar margins for t>=16, 48<=d<64')
