"""Exact integer witness and parametric second-order certificate."""
from fractions import Fraction as F
def add(a,b):
    return tuple(tuple(a[i][j]+b[i][j] for j in range(2)) for i in range(2))
def mul(a,b):
    return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(2)) for j in range(2)) for i in range(2))
I=((1,0),(0,1)); Z=((0,0),(0,0))
def power(a,k):
    b=I
    for _ in range(k):b=mul(b,a)
    return b
def tr(a):return a[0][0]+a[1][1]
def det(a):return a[0][0]*a[1][1]-a[0][1]*a[1][0]
def sum_mats(a):
    s=Z
    for x in a:s=add(s,x)
    return s
def deficit(a):
    m=len(a);p=I
    for x in a:p=mul(p,x)
    return (m-1)*sum(tr(power(x,m)) for x in a)+m*tr(p)-tr(mul(sum_mats(a),sum_mats(power(x,m-1) for x in a)))
P=((50,448),(448,4097));Q=((4097,448),(448,50));R=((4096,256),(256,4096))
for a in (P,Q,R):assert a[0][0]>0 and det(a)>0 and a[1][0]==a[0][1]
g=deficit([P,Q]+[R]*5)
assert g==-33662151330846745877466
print("Positive definite integer witness: G_7 =",g)
# Ring of truncated polynomials through degree 2, exact rational arithmetic.
class Jet:
    def __init__(self,a,b=0,c=0):self.v=(F(a),F(b),F(c))
    def __add__(self,other):
        if not isinstance(other,Jet):other=Jet(other)
        return Jet(*(a+b for a,b in zip(self.v,other.v)))
    __radd__=__add__
    def __neg__(self):return Jet(*(-x for x in self.v))
    def __sub__(self,other):return self+(-other)
    def __rsub__(self,other):return (-self)+other
    def __mul__(self,other):
        if not isinstance(other,Jet):other=Jet(other)
        return Jet(*(sum(self.v[i]*other.v[k-i] for i in range(k+1)) for k in range(3)))
    __rmul__=__mul__
for m in range(3,31):
    t=Jet(0,1);y=F(m,4)*t
    p=((y*y,y),(y,Jet(1)));q=((Jet(1),y),(y,y*y));r=((Jet(1),t),(t,Jet(1)))
    g=deficit([p,q]+[r]*(m-2))
    assert g.v==(0,0,F(m-2,4)*(-m*m+8*m-8)),(m,g.v)
print("Exact quadratic coefficients m=3..30 PASS")
