#!/usr/bin/env python3
"""Independent exact rational margins for X>=100 structural, X>=400 near-half tails."""
from fractions import Fraction as R
from math import isqrt
def F(m):return 1+(m+1)**2//4
def spf(n):return next((i for i in range(2,isqrt(n)+1) if n%i==0),n)
def depth(l,a,L):return next(t for t in range(1,L//2+1) if t*(L-t)+F(a)>=l)
m=140;X=100
assert 2*X*X-2>(R(7,5)*X+1)**2
assert R(7,12)**2>R(1,3) and R(9,20)**2>R(1,5) and R(7,6)**2>R(4,3)
assert 3+R(7,12)*(m+2)<m-4
assert R(5,7)*m+R(1,10)*(m+2)<m-4
for h,a in ((3,1),(9,4)):
    assert (m-a)**2+2*h*(m-a)-4*h>=m*m+2*m+5
    assert h-a-1>0
assert R(65,100)*15**2-R(68,10)*15-5>0
for h,d in ((9,6),(15,8)):
    assert 4*h+(m-d)**2+2*h*(m-d)>=m*m+2*m+5
    assert h-d-1>0
assert R(2,1)*isqrt(X)+4<R(172,1000)*m
assert R(3,2)*R(828,1000)**2>1+R(2,m)+R(5,m*m)
assert 5+R(9,20)*(m+2+R(7,6)*X)<m
assert R(5,7)*m+R(1,10)*(R(11,6)*m+2)<m
assert X*X>45*X
assert R(16,5)*isqrt(X)+1<R(236,1000)*m
assert R(9,4)*R(764,1000)**2>1+R(2,m)+R(5,m*m)
assert R(29,10)*5+1<R(2,3)*25
assert R(m,6)>R(29,20)*isqrt(X)
assert R(4,5)*10-6-R(5,10)-R(4,100)>0
rows=0;gap=None
for l in range(5,100):
    if spf(l)!=l:continue
    b=isqrt(4*l-5)+1
    for a in range(b-1):
        for L in range(b,l+1):
            t=depth(l,a,L);d=a+2*t
            assert d<=b<=l-1 and m>=d
            if (l,a,L)==(5,2,5):continue # all m handled by the saturation-credit lemma
            D=4*l*L+l*(m-d)**2+2*l*L*(m-d)-L*(m*m+2*m+4)
            assert D>0
            rows+=1;gap=D if gap is None else min(gap,D)
print('small prime polynomial',rows,'margin',gap)
assert 3+R(7,12)*(m+2)<R(3,4)*m
assert R(5,14)*m+R(1,7)*(m+2)<R(3,4)*m
assert R(1,7)**2>R(2,X)
for beta,R0 in ((R(4,5),R(5,3)),(R(3,4),R(13,6))):
    A=R0*beta**2-1;B=2*beta-R(2,5)*R0*beta-R(1,50)
    assert A>0 and B>0 and R(7,10)*B>R(2,5)
    rows=0;gap=None
    for h in range(3,100,2):
        l=spf(h);a=isqrt(4*h-5)-1;e=0
        if h==3:L=1;e=1
        elif h%3==0:L=h//3+1
        elif beta==R(3,4) and l<=11:
            if h==l:L=1;e=l-2
            else:L=h//l+l-2
        else:L=h//l*isqrt(4*l-5)
        d=a+e;ratio=R(h,L)
        A=ratio*beta**2-1;B=2*h*beta-2*ratio*beta*d-2;C=4*h+ratio*d*d-2*h*d-5
        D=A*m*m+B*m+C
        assert min(A,2*A*m+B,D)>0
        rows+=1;gap=D if gap is None else min(gap,D)
    print('budget',beta,rows,'margin',gap)
assert 40*29*24**3<2**24
assert 30*25**3<2*29*24**3
X=400;s=R(7,10)*X-2
assert R(7,100)*X-R(2,5)>R(X,15)
assert R(91,200)*X*X-8*X*isqrt(X)-R(19,20)*X-2>0
assert R(1,2)*X*X-8*X*isqrt(X)-R(1,2)*X-1>0
assert 2*(X-2-8*isqrt(X))>X
rows=0;g1=g2=None
for h in range(5,101,2):
    l=spf(h)
    if l>=19:continue
    a=isqrt(4*h-5)-1;e=1 if l==3 else l-2;b=(h//l+1)//2;d=a+e;ratio=R(h,b)
    A=ratio-4;B=2*h-2*ratio*d-4;C=ratio*d*d-2*h*d+4*h-8
    D=A*s*s+B*s+C;assert min(A,D,2*A*s+B)>0
    g1=D if g1 is None else min(g1,D)
    d+=2;B=2*h-2*ratio*d;C=ratio*d*d-2*h*d+4*h
    D=A*X*X+B*X+C;assert min(D,2*A*X+B)>0
    g2=D if g2 is None else min(g2,D);rows+=1
print('nearhalf small',rows,'margins',g1,g2)
for ratio,d,cs,ce in ((R(29,5),41,R(852,1000),R(892,1000)),(R(17,2),55,R(802,1000),R(857,1000))):
    assert s-d>cs*s and X-2-d>ce*X
    assert ratio*cs**2>4+R(4,s)+R(8,s*s) and ratio*ce**2>4
    a=R(d,400);t=R(69,200)
    assert ratio*(t-a)**2+2*(t-a)-4*t*t>0
    assert 2*(ratio-4)*t+2-2*ratio*a>R(1,100)
    a+=R(1,200);t=R(1,2)
    assert ratio*(t-a)**2+2*(t-a)-4*t*t>0
    assert 2*(ratio-4)*t+2-2*ratio*a>0
assert 57**2>8*X
for ratio,cs,ce,lefts,lefte in ((R(19),R(544,1000),R(602,1000),R(3,4)*s-57,R(3,4)*X-2-57),(R(15,2),R(794,1000),R(852,1000),s-57,X-2-57)):
    assert lefts>cs*s and lefte>ce*X
    assert ratio*cs**2>4+R(4,s)+R(8,s*s) and ratio*ce**2>4
assert R(7,40)**2*X>2 and R(7,40)*X>64
assert R(64,1)/R(17,2)>R(15,2)
c=277
assert (R(2,5)*c-15)**2>12*c
assert (R(2,3)*c-7)**2>12*c
assert (1-R(3,19)-R(1,4))**2*c*c>12*c
assert R(c,4)**2>12*c
assert 3*(X-4)**2>2*X*X+6
# The new word-ball inequality gives alpha>=c-14 for c>=68.
assert R(68,4)-R(57,4)>0
print('PASS all rational tail margins')
