#!/usr/bin/env python3
# Exact finite arithmetic supporting adjacent-slice extraction and 1/5 budget.
from math import isqrt
from fractions import Fraction as R

def F(m):
    assert m>=0
    return 1+(m+1)**2//4

def Q(c,b):
    assert c>=0 and b>=1
    t,r=divmod(c,b)
    return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)

def mmin(h,q,a):
    m=0
    while 2*F(m)<=q*h+1 or F(m)<=q*F(a):m+=1
    return m

# Pure p-primary solved by the previous manuscripts. In a mixed group h=49
# and q=7, or h=7 and q=7, are excluded. All mixed small density rows.
ps=[7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]
for M in range(77,196):
    factors=[p for p in ps if M%p==0]
    if len(factors)<2 or M%2==0 or M%3==0 or M%5==0:continue
    m=0
    while 2*F(m)<=M+1:m+=1
    assert 9*m*m>=16*M

# Rational rectangles D,E; first verify the numerical inequalities by squares.
# 2(1+1/sqrt(7)) < 2.757, since sqrt(7)> 2645/1000.
assert R(2645,1000)**2<7
K=R(2757,1000)
assert 2*(1+1/R(2645,1000))<K
for h,q,D,E in [(49,11,R(394,1000),R(624,1000)),(77,7,R(315,1000),R(782,1000))]:
    assert D*D*h>K*K and E*E*(R(4,3)**2)*q>K*K
    assert 1-D-E+D*E/2-R(1,h)>0
D,E=R(282,1000),R(802,1000)
assert D*D*101>8 and E*E*(R(4,3)**2)*7>8
assert 1-D-E+D*E/2-R(1,101)>0

# h=7: d=6 is the only nontrivial case. Difference is 14-periodic
# by F(m+14)-F(m)=7m+56, Q(c+14,7)-Q(c,7)=c+14.
gaps=[7*Q(m-6,7)-F(m) for m in range(6,20)]
assert min(gaps)==-6
assert 2*mmin(7,11,0)-21>0
print('h7 adjacent-slice periodic gaps',gaps)

n=0;exact=0;mingap=10**9
for h in ps[1:]:
    for a in range(h):
        if F(a)>=h:break
        d=a+isqrt(4*(h-F(a))-1)+1;m=mmin(h,7,a)
        n+=1;assert m>d and h>d+1
        while 2*(h-d-1)*m+d*d-2*h*d+4*h-4<0:
            gap=h*Q(m-d,h)-F(m);assert gap>=0
            exact+=1;mingap=min(mingap,gap);m+=1
print('prime cap rows',n,'exact Q',exact,'min gap',mingap)
assert (n,exact,mingap)==(268,46,12)

n=0;mingap=10**9
for h in (7,11,13,17,19):
    for a in range(h):
        if F(a)>=h:break
        b=isqrt(4*(h-F(a))-1);m=mmin(h,11 if h==7 else 7,a)
        A=16*h-25*b;L=40*h*(b-a)-50*b;C=25*(h*a*a-2*h*b*a+4*h*b-4*b)
        assert 4*m>5*a and A>0
        v=-L//(2*A)
        gap=min(A*x*x+L*x+C for x in (m,max(m,v),max(m,v+1)))
        assert gap>0;n+=1;mingap=min(mingap,gap)
print('one-fifth budget rows',n,'min scaled gap',mingap)
assert (n,mingap)==(31,7288)
print('PASS')
