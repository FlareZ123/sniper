#!/usr/bin/env python3
# Independent exact reconstruction of A104's finite extraction certificate.
from math import isqrt
from fractions import Fraction as R

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def F(m):
    return 1+(m+1)**2//4
def Q(c,b):
    assert c>=0 and b>=1
    t,r=divmod(c,b)
    return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)
def mmin(h,q,a):
    m=0
    while 2*F(m)<=h*q+1 or F(m)<=q*F(a):m+=1
    return m

def deficit(h,d,m):return 2*(h-d-1)*m+d*d-2*h*d+4*h-4
# Rational rectangles used in the unbounded cap proof.
for h,D,E in [(49,R(394,1000),R(624,1000)),(77,R(315,1000),R(782,1000)),(101,R(282,1000),R(802,1000))]:
    assert 1-D-E+D*E/2-R(1,h)>0
# Exact square proofs of the conservative decimal endpoints.
assert R(378,1000)**2>R(1,7)
assert R(2,7)*(1+R(378,1000))<R(394,1000)
assert (R(3,2)*(1+R(378,1000)))**2<11*R(624,1000)**2
assert (2*(1+R(378,1000)))**2<77*R(315,1000)**2
assert (R(3,2)*(1+R(378,1000)))**2<7*R(782,1000)**2
assert R(8,101)<R(282,1000)**2
assert R(9,2*7)<R(802,1000)**2
# m >= 4X/3 for X>=14 from (4X/3+1)^2<=2X^2-2.
# Difference 2X^2/9-8X/3-3 is increasing beyond 14 and positive there.
assert R(2,9)*14**2-R(8,3)*14-3>0 and R(4,9)*14-R(8,3)>0
for M in range(77,196):
    if M%7==0 and all(M%p for p in (2,3,5)) and M not in (7,49):
        m=next(m for m in range(1,100) if 2*F(m)>M+1)
        assert 9*m*m>=16*M and m>=12
# Exact prime caps.
rows=checks=0; mingap=10**100
for h in range(11,101):
    if not prime(h):continue
    for a in range(h):
        if F(a)>=h:break
        rows+=1
        d=a+isqrt(4*(h-F(a))-1)+1
        m=mmin(h,7,a)
        assert d<m and h>d+1
        while deficit(h,d,m)<0:
            gap=h*Q(m-d,h)-F(m)
            assert gap>=0
            checks+=1;mingap=min(mingap,gap);m+=1
assert (rows,checks,mingap)==(268,46,12)
print('prime cap',rows,checks,mingap)
# Adjacent-slice exact checks, with universal periodicity kernel-checked separately.
gaps=[7*Q(c,7)-F(c+6) for c in range(14)]
assert gaps==[-6,-3,0,2,4,5,6,6,6,5,4,2,0,-3]
print('adjacent slice gaps',gaps)
# Prime h >=23: m>=ceil(4 sqrt(161)/3)=17;
# sqrt(23)/2*(.64-1/7) > 1+2/17 (strictly positive after squaring).
assert R(23,4)*(R(16,25)-R(1,7))**2>(1+R(2,17))**2
# Composite h >=49: concavity on v in [0,.378].
for v in [R(0),R(378,1000)]:
    assert R(28,25)+R(14,5)*v-R(21,4)*v*v-1-R(3,14)*v>0
# Small-prime budget: exact integer quadratic minima.
rows=0;mingap=10**100
for h in (7,11,13,17,19):
    for a in range(h):
        if F(a)>=h:break
        rows+=1;b=isqrt(4*(h-F(a))-1);m=mmin(h,11 if h==7 else 7,a)
        A=16*h-25*b;L=40*h*(b-a)-50*b;C=25*(h*a*a-2*h*b*a+4*h*b-4*b)
        assert A>0 and 4*m>5*a
        vertex=(-L)//(2*A)
        gap=min(A*n*n+L*n+C for n in {m,max(m,vertex),max(m,vertex+1)})
        assert gap>0;mingap=min(mingap,gap)
assert (rows,mingap)==(31,7288)
print('one-fifth',rows,mingap)
# Tail X>=1500: exact constants at their worst endpoints.
X=1500
assert R(7,5)*(R(1,2)-R(378,1000))*X-R(3,2)>R(X,6)
assert 4*6<=R(127,1000)**2*X
s=R(699,1000)*X
assert (R(4,5)-R(61,100))*s>R(127,1000)*X+R(3,10)
assert (1-R(80,100))*s>R(127,1000)*X+11
assert (R(1)-R(81,100))*s>R(127,1000)*X
for coefficient in (17*R(61,100)**2/8,7*R(80,100)**2/8,R(144,10)*R(81,100)**2/16):
    assert coefficient>R(1,2)+R(1,2)/s+1/s**2
assert 17*R(67,100)**2/4>1 and 7*R(86,100)**2/4>1 and R(144,10)*R(87,100)**2/8>1
assert R(1)-R(2,X)-R(127,1000)-R(1,5)>R(67,100)
assert R(1)-R(2,X)-R(127,1000)-R(11,X)>R(86,100)
assert R(1)-R(2,X)-R(127,1000)>R(87,100)
assert R(14,100)*X>R(144,10)**2
assert R(14,100)**2*X>6
print('analytic endpoint constants PASS')
