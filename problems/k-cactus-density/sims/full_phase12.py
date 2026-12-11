#!/usr/bin/env python3
"""Exact scalar checks for A12 effective complete submatching theorem.
All inequalities use Fraction; the graph/analytic proofs are in the manuscript.
The V=2 anchored fourth-order tail certificate is in series_check12.py --full.
"""
from fractions import Fraction as F
from math import factorial
H=10**50
N0=10**99
K=40
C1=10**14
C2=10**25*K**8
C0=1000*C1
M=10**7
delta=F(1,10**20)
Kh=10**30
J=99
L=100
Ch=1000*(Kh+J+L+2)**2
rho=F(4,5)
assert 300*3**8*(8**4+10*8**3+25*8**2+15*8+1)+1 < 3*10**10
assert 81*(10+24*rho+8*rho*rho)<3000
assert 81*2**44<10**17
assert 9*3*10**10+27000 <10**12
assert 4*C1*delta<F(1,100)
assert F(3,1)/F(19,100)<20
assert 4+4*C1+2*21**2*C1<C0
assert N0>10**14*K*K
assert 2*C2<H/1000
assert F(1000*M**3+28*M**2+2*C2,H)<F(1,100)
assert F((1000*C0+1)**3+4*(1000*C0)**2,N0)+F(2*C2,H)<F(1,100)
assert F(C0+2,H)<F(1,8000)
assert F(15,2)*K*K<10**5
assert F(1,1)+2*F(8,5)*F(1,100)+F(2,100)<2
assert F(98,100)/(2*F(8,5))-F(1,100)>F(29,100)
err=(F(30*(Ch+5)+9+4*Kh**2,N0)+F(3000,Kh)
     +F(3**100,factorial(100))+F(2,factorial(101)))
assert err<delta/10**6
assert F(1,360)-F(1,10**6)>F(1,500)
assert F(4,H)+F(5+4*C1,N0)<delta/1000
assert N0>4*J*(L+J)
assert N0>2*(L+3*Kh+2*J+10)
assert F(1,90)-F(1,100)-err>F(1,1000)
assert F(1,3**9)-err>F(1,20000)>F(3,N0)
assert F(200,49)*(1+F(1,N0))<F(41,10)
assert 8*(1+F(1,N0))<9
assert F(3**4,1)/(1-F(1,10))==90
assert F(1,20000)-err>F(1,30000)
def exp_lo(a,j=12): return sum((a**i/factorial(i) for i in range(j+1)),F(0))
def exp_hi(a,j=12): return exp_lo(a,j)+a**(j+1)/factorial(j+1)/(1-a/(j+2))
assert exp_hi(F(8,5))<F(1000,201)
assert exp_lo(F(8,5),4)*F(49,100)*F(71,100)**2>F(11,10)
assert exp_lo(F(1),3)*F(49,100)>F(11,10)
assert exp_lo(F(7,5),5)>4
assert exp_lo(F(79,50),6)>F(100,21)
assert exp_hi(F(799,500))<F(1000,201)
assert 2*F(4,5)-F(51,100)-1>0
assert F(3,4)-F(3,5)==F(3,20)
assert F(1,11)>F(51,100)/40
bad=2*3**8*(100+7*1000*2+2*10000*rho*2)
good=2*40*100*3**8*((8+3)**2+8)
assert bad<10**9
assert good<10**10
assert F(10**9,10**10)+F(10**10,10**20)<F(2,9)
Aphase=10**40
assert 1000*M**3+28*M*M+2*C2+100<Aphase
assert F(3*H+40,H*H//2)+F(2*Aphase,H)<F(1,10)
assert F(2*Aphase,H)<F(1,10**9)
assert F(1,4)/(F(3,4)*F(1,2))*(F(8,5)+2)<3
assert 3*F(81,100)**2/F(19,100)**2+2*F(81,100)**3/F(19,100)**3<400
assert F(2,H)<F(1,1000)
assert 4*(F(1,2)-F(3,1000))>F(19,10)
assert 2*(1-F(8,1000))>F(19,10)
# Effective tail constants, algebra monotonic in h>=1000.
h=1000
A=h*h//2
B=A-h
assert B>=400*(h+2)
assert F(768*(h+2),B)<2
assert A>=324*h
assert A>=72*h
assert F(1,factorial(h))+F(6,A)<F(1,12)
assert F((h//2)**8,18*h**4)>3
assert h*h//2-4*h-10>=h*h//3
assert h*h//3>=11*h
assert 6*(h+2)**2<=h**3
assert 100*(h+2)**2<=h**3
print('PASS: full effective star/clique cutoff; exact macro, sieve, phase, endpoint and tail scalar ledger')
