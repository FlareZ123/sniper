"""Exact rational check of the only small finite table in the hybrid proof.
For fixed m all four functions are maxima of affine functions on intervals
between consecutive integer L. It suffices to check their endpoints.
The large-k part of the proof uses the displayed symbolic formulas instead.
"""
from fractions import Fraction as F

def f(L): return sum(max(F(0),L-j) for j in range(2,int(L)+2))
def S(n,L): return sum(max(F(0),j-L) for j in range(1,n+1))
def M(j,m): return max((j+1)*i-F(i*(i-1),2) for i in range(m+1))
def exps(B,L,m):
    a=2-B-L/2+f(L)/2
    e1=max([a+F(j,4)*(j+9-2*L) for j in range(1,m)]+[a])
    e2=-B-L+1+f(L)-L*m-F(m*(m-1),2)+2*M(m,m)
    r2=max(-2*B-2*L+2+f(L)+2*(i+j)-F(i*(i-1)+j*(j-1),2)+S(i+j,L) for i in range(m+1) for j in range(m+1))
    return 2*m+1-B-L,e1,e2,r2

expected=[(-F(19,4),-F(39,8),-F(9,2),-F(37,4)),(-F(15,4),-F(31,8),-F(7,2),-F(29,4)),(-F(11,4),-F(23,8),-F(5,2),-F(21,4)),(-F(7,4),-F(15,8),-F(3,2),-F(13,4)),(-F(3,4),F(0),-F(1,2),-F(5,4))]
for m in range(1,6):
    lo=F(m)+F(3,4);hi=F(7) if m==5 else F(m)+F(7,4)
    pts=sorted({lo,hi}|{F(x) for x in range(8) if lo<=x<=hi})
    actual=tuple(max(exps(F(6),L,m)[j] for L in pts) for j in range(4))
    assert actual==expected[m-1], (m,actual,expected[m-1])
    print(m,lo,hi,*actual)
# m=6, L=7-epsilon in [27/4,7], at B=6. Convexity yields
# bounds eps, eps/2, 2 eps, 3 eps respectively; B-6 subtracts
# R,R,R,2R. Choose eps<=R/4.
for L in (F(27,4),F(7)):
    eps=7-L
    assert all(a<=b for a,b in zip(exps(F(6),L,6),(eps,eps/2,2*eps,3*eps)))
print('all small-head exponent bounds verified')
