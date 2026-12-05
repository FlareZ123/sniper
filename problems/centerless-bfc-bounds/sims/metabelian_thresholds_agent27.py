"""Exact rational finite exclusions for Agent27's improved thresholds.
No finite group enumeration or floating-point calculation is used.
"""
from fractions import Fraction as F


def maxquad(a, b, c, lo, hi):
    assert lo <= hi
    points = [lo, hi]
    if a < 0 and lo <= -b/(2*a) <= hi:
        points.append(-b/(2*a))
    return max(a*x*x+b*x+c for x in points)


def dispersed(n):
    Y, N = F(n+1), F(n//2)
    a3 = max(F(0), F(1,4)-1/N+F(2,3)/N**2)
    a4 = max(F(0), F(1,5)-2/Y+5/Y**2)
    alpha = max(a3,a4)
    def low(a,T):
        u=Y-T/2
        return max((4+2*a*T)*u,maxquad(-4*a,4+4*a*Y,F(0),u,Y))
    high=maxquad(-F(3,2)*alpha,3+2*alpha*Y,F(0),F(0),Y)
    return max(low(a3,N),low(a4,Y/2),high)


def heavy3_margin(n):
    Y=F(n+1)
    margins=[]
    for t in range(n//2+1,n):
        d=Y-t; N=n-t
        gain=max(F(0),F(N,4)-1+F(2,3)/N if N>=4 else F(0),
                 d/5-1+F(5,4)/d if d>=5 else F(0))
        margins.append(n+n*n//4-t-t*t//4-2*d*(2+gain))
    return min(margins)


def psi2(d):
    if d<1:
        return F(0)
    return max(4*d,2*d+d*d/2+F(4,3))


def heavy4(n):
    Y=F(n+1); bounds=[]
    for j in range(1,int(4*Y/5)+1):
        a=1+F(j*j//4+1,j)
        lo=max(Y/2,F(5*j,4))
        assert lo<=Y
        for t in (lo,Y-1,Y):
            if lo<=t<=Y:
                bounds.append(a*t+psi2(Y-t))
    return max(bounds)


assert 2**5>3**3 and 2**3<3**2 # 3/5 < log_3(2) < 2/3
assert 4**4>3**5 and 4**3<3**4 # 5/4 < log_3(4) < 4/3
assert 3**24>4**19 and F(19,24)**2>F(5,8)
for n in range(15,22):
    target=F(n+n*n//4)+F(3,5)
    margin=target-dispersed(n)
    assert margin>0
    print('order dispersed',n,'margin >=',margin)
for n in range(15,19):
    margin=heavy3_margin(n)
    assert margin>=0 # strict via actual X<n+1 and positive bound for remainder
    print('order dominant q=3 shorter',n,'margin >',margin)
for n in (15,16):
    target=F(n+n*n//4)+F(3,5)
    margin=target-heavy4(n)
    assert margin>0
    print('order dominant q>=4',n,'margin >=',margin)
X=F(22)
assert F(7,128)*X*X-F(7,16)*X-F(33,8)-8*X*X/(X-4)**2>0
X=F(17)
assert X*X/20-X/2-F(7,3)>0
assert F(3,40)*X*X-X-F(13,3)>0
X=F(19)
assert X*X/16-X-3>0
for j in range(1,12):
    d=min(F(9,2),9-F(19*j,24))
    upper=j*j//4+max(F(4,5)*d*d,2*d)
    assert upper<32
print('generator dominant q=3 (m=8):',11,'integer lengths excluded')
for m in range(8,12):
    Y=F(m+1); D=2*(m*m//4)
    assert max(F(48,19)*Y,F(3,8)*Y*Y)<D
    assert max(Y*Y/3,Y+Y*Y/4)<D
    assert 1+F(24,19)*Y<D
    assert 2*((m-1)**2//4)+5<D
    assert F((m-2)**2,2)+12<D
    print('generator low-interval bounds',m,'PASS')
assert F(5,16)*9**2<32
assert F(9,2)+F(1,5)*9**2<32
assert F(21,80)*9**2<32
assert F(2,5)*10**2==40 # strict since X<10
assert F(2,5)*11**2<50
print('PASS: all finite rational exclusions')
