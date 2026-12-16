#!/usr/bin/env python3
"""Exact scalar checks for mixed odd tail."""
from fractions import Fraction as R
from math import isqrt
from nearhalf11_structural import F,Q,spf
X=10000;m=14000
assert 2*X*X-2>(R(7,5)*X+1)**2
assert R(7,12)**2>R(1,3) and R(9,20)**2>R(1,5)
assert R(7,6)**2>R(4,3)
assert 3+R(7,12)*(m+2)<m-4
assert R(5,7)*m+R(1,100)*(m+2)<m-4
for h,a in [(3,1),(9,4)]:
    assert (m-a)**2+2*h*(m-a)-4*h>=m*m+2*m+5
    assert h-a-1>0
assert R(7,5)*(15-2)-R(3,4)*15-4-R(5,15)>0
for h,d in [(9,6),(15,8)]:
    assert 4*h+(m-d)**2+2*h*(m-d)>=m*m+2*m+5
    assert h-d-1>0
assert 2*R(459,100)+1<R(21,2) and R(459,100)**2>21
assert 2*isqrt(X)+4<R(2,100)*m
assert R(3,2)*R(98,100)**2>1+R(2,m)+R(5,m*m)
assert 5+R(9,20)*(m+2+R(7,6)*X)<m
assert R(5,7)*m+R(1,100)*(m+2+R(5,6)*m)<m
assert R(X*X,9)-5*X>0
assert R(16,5)*isqrt(X)+1<R(24,1000)*m
assert R(9,4)*R(976,1000)**2>1+R(2,m)+R(5,m*m)
assert R(29,10)*5+1<R(2,3)*25
assert R(m,6)>R(29,20)*isqrt(X)
assert R(4,5)*10-6-R(5,10)-R(4,100)>0
rows=0;min_gap=None
for h in range(5,100):
    if spf(h)!=h:continue
    b=isqrt(4*h-5)+1
    for a in range(b-1):
        for L in range(b,h+1):
            t=next(j for j in range(1,L//2+1) if j*(L-j)+F(a)>=h)
            d=a+2*t;assert d<=b<=h-1
            if (h,a,L)==(5,2,5):
                assert d==4 and t==1
                for mm in range(7,17):
                    assert 5*Q(mm-4,5)-F(mm)+(5 if (mm-4)%10==0 else 0)>=0
                    assert 5*Q(mm+6,5)-F(mm+10)==5*Q(mm-4,5)-F(mm)
                continue
            D=4*h*L+h*(m-d)**2+2*h*L*(m-d)-L*(m*m+2*m+4)
            assert D>0,(h,a,L,d,D)
            rows+=1;min_gap=D if min_gap is None else min(min_gap,D)
print('small prime cap',rows,'rows, min scaled margin',min_gap)
assert 3+R(7,12)*(m+2)<R(3,4)*m
assert R(5,7)*m+R(1,100)*(m+2)<R(3,4)*m
assert 2*isqrt(X)+1<R(15,1000)*m
assert R(5,3)*R(785,1000)**2>1+R(2,m)+R(5,m*m)
assert R(9,4)*R(735,1000)**2>1+R(2,m)+R(5,m*m)
assert R(13,6)*R(735,1000)**2>1+R(2,m)+R(5,m*m)
assert R(25,8)>=R(13,6) and R(49,12)>=R(13,6) and R(121,20)>=R(13,6)
assert 2*isqrt(X)+9<R(15,1000)*m
assert R(2,1)**2/R(19)<R(6,13)**2 and R(7,17)<R(6,13)
assert 40*55*50**3<2**50
assert 56*51**3<2*55*50**3
s=R(7,10)*X-2
assert R(7,100)*X-2>X/R(15)
assert 2*isqrt(X)+15<R(32,1000)*s
assert 8*isqrt(X)+15<R(12,100)*s
assert R(9,2)*R(968,1000)**2>4+R(4,s)+R(8,s*s)
assert R(59,10)*R(88,100)**2>4+R(4,s)+R(8,s*s)
assert R(19)*R(63,100)**2>4+R(4,s)+R(8,s*s)
assert R(7,40)**2*X>15 and R(7,40)*X>1600
assert X-2-2*isqrt(X)-15>R(978,1000)*X
assert X-2-8*isqrt(X)-15>R(918,1000)*X
assert R(3,4)*X-2-8*isqrt(X)>R(669,1000)*X
assert R(9,2)*R(978,1000)**2>4
assert R(59,10)*R(918,1000)**2>4
assert R(19)*R(669,1000)**2>4
assert 3*(X-4)**2>2*X*X+6
c=6997
assert 12*c<R(15,100)**2*c*c
assert 12*c<(R(2,3)*c-7)**2
assert R(1,4)*c>12
k=X
assert R(k*k,10)>R(k*k+k+1,13)
assert R(k*k+k+1,7)>2*(2*k+1)
print('PASS: all exact scalar margins')
