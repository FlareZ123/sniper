"""Exact rational kernel upper bounds, and exact periodic Bernoulli witness."""
from fractions import Fraction as F
from itertools import product
from math import factorial
import sys

def atan_bounds(q,n=40):
    s=sum((F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(n)),F(0))
    u=s+F((-1)**n,(2*n+1)*q**(2*n+1))
    return min(s,u),max(s,u)
a,b=atan_bounds(5);c,d=atan_bounds(239)
P0,P1=16*a-4*d,16*b-4*c
assert 3<P0<P1<4 and P1-P0<F(1,10**40)

def cos_bounds(q,m):
    q=q%m;q=min(q,m-q)
    t=2*P0*q/m
    s=sum(((-1)**j*t**(2*j)/factorial(2*j) for j in range(21)),F(0))
    err=F(4**41,factorial(41))+2*(P1-P0)*q/m
    return s-err,s+err

def ceil(x):return -((-x.numerator)//x.denominator)

def kernel(m=33,C=10**8):
    vals=[8*C]
    for i in range(1,(m+1)//2):
        u=2*sum(cos_bounds(r*i,m)[1] for r in [1,2,4,8]);vals.append(ceil(C*u))
    return vals

def ratio(L,end):
    n=sum(end[i+1]-end[i] for i in range(0,len(end),2))
    s=0
    for a,b,c,d in product(range(len(end)),repeat=4):
        t=(end[a]-end[b]+2*(end[c]-end[d]))%L
        s+=(-1)**(a+b+c+d)*t*t*(L-t)*(L-t)
    return n,F(96*n**4-s,96*L*n**3)

if __name__=='__main__':
    if sys.argv[1:]==['kernel']:
        print(33,*kernel())
    else:
        assert ratio(48,[0,1,17,31])==(15,F(1421,3375))
        n,v=ratio(3000001,[0,438579,940714,1048310,1471556,1925381])
        assert 3*n<3000001 and v==F(5162566750243837579,12000000000000000000)
        assert v>F(33040343,76800000)
        print('strict witness',n,v,float(v))
