from fractions import Fraction as F
from math import factorial, prod
from itertools import product
import sympy as s

def partitions(n, top=None):
    if n==0:
        yield ()
        return
    for a in range(min(n,n if top is None else top),0,-1):
        for p in partitions(n-a,a):
            yield (a,)+p

def f(l):
    n=sum(l)
    H=prod(l[i]-j+sum(j<row for row in l[i+1:]) for i in range(len(l)) for j in range(l[i]))
    return factorial(n)//H

def content(l,power=1):
    return sum((j-i)**power for i,a in enumerate(l) for j in range(a))

def add(l):
    for i in range(len(l)+1):
        if i==0 or i==len(l) or l[i]<l[i-1]:
            if i==len(l):
                yield l+(1,),-i
            else:
                yield l[:i]+(l[i]+1,)+l[i+1:],l[i]-i

cnt=0
for n in range(17):
    for l in partitions(n):
        tr=[(F(f(mu),(n+1)*f(l)),c) for mu,c in add(l)]
        assert [sum(p*c**k for p,c in tr) for k in range(4)]==[1,0,n,2*content(l)],l
        cnt+=1
print('PASS transition moments',cnt)
ps=[p for n in range(9) for p in partitions(n)]
for l,m in product(ps,repeat=2):
    direct=sum(F(u*v)*(1-i-j+F(u+v,2)) for i,u in enumerate(l,1) for j,v in enumerate(m,1))
    assert direct==sum(m)*content(l)+sum(l)*content(m),(l,m,direct)
print('PASS cross energy',len(ps)**2)
z,c,a=s.symbols('z c a')
ser=s.series(2*s.log(1+c*z)-s.log(1+2*(c+a)*z),z,0,4).removeO().expand()
assert s.expand(ser-(-2*a*z+(c*c+4*a*c+2*a*a)*z*z+(s.Rational(2,3)*c**3-s.Rational(8,3)*(c+a)**3)*z**3))==0
print('PASS third cell expansion')
