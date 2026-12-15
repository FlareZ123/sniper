#!/usr/bin/env python3
"""Exact certificate for the width-31 raw-pivot obstruction and flat series."""
from fractions import Fraction as F
from math import isqrt

D=10**9
def lo(x):
    assert x>=0
    return isqrt(x.numerator*D*D//x.denominator)
def hi(x):
    return lo(x)+1

m,n=15,16
sizes=(11,4,12,4)
w=(12,11,11,12)
A=(33883,30694,30731,33932)
g,h,j=20985,3094,2553
B=(g+4*h,12*j,g+4*j,11*h)
SA=sum(s*x for s,x in zip(sizes,A))
SB=sum(s*x for s,x in zip(sizes,B))
assert B==(33361,30636,31197,34034)
assert (SA,SB)==(999989,1000015)
assert sum(s*x*b*sign for s,x,b,sign in zip(sizes,w,B,(1,1,-1,-1)))==0
rad=lambda i,v: (F(A[i])+F(w[i]*A[v],w[v]))*F(B[i],SA*SB)
lower=[sum((sizes[i]-(i==v))*lo(rad(i,v)) for i in range(4)) for v in range(4)]
assert lower==[1368483576,1368482023,1368484394,1368484856]
threshold=1368450000
assert min(lower)>threshold
z=F(100446291,10**8)
den=m*z+n
fl=(m-1)*hi(z/(m*den))+hi(n*(z+1)/(2*den))
fr=hi(m*(z+1)/(2*den))+(n-1)*hi(F(1,n)/den)
assert (fl,fr)==(1368427165,1368427171)
assert max(fl,fr)<threshold
flat_lo=(m-1)*lo(F(1,m*(m+n)))+lo(F(n,m+n))
assert flat_lo==1367655654
pair_upper=sum((sizes[i]-(i==0))*hi(rad(i,0)) for i in range(4))-lo(F(2*A[0]*B[0],SA*SB))+hi(F(2*A[0]*(B[0]-g),SA*SB))
assert pair_upper==1349896223 and pair_upper<flat_lo
assert 2*F(15,16)**2+F(1,23)<F(flat_lo,D)**2

# Polynomial factorization in m, verified coefficientwise without CAS.
def poly_mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i+j]+=x*y
    return out
def poly_add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def poly_neg(a): return [-x for x in a]
a1=poly_mul([1,-3,4],poly_mul([1,2,1],[2,1]))
a2=poly_mul([0,0,0,2],poly_mul([2,1],[1,2]))
a3=poly_mul([0,1],poly_mul([1,2,1],[1,2]))
num=poly_add(poly_add(a1,poly_neg(a2)),poly_neg(a3))
assert num==poly_mul([-2,-2,1],[-1,2,1])+[0]
# positivity for m>=3: m²-2m-2=(m-3)^2+4(m-3)+1;
# m²+2m-1=(m-3)^2+8(m-3)+14.

# Truncated formal series of degree 5 over Q.
N=6
def c(x):return [F(x)]+[F(0)]*(N-1)
def add(a,b):return [x+y for x,y in zip(a,b)]
def neg(a):return [-x for x in a]
def sub(a,b):return add(a,neg(b))
def mul(a,b):return [sum(a[i]*b[k-i] for i in range(k+1)) for k in range(N)]
def scale(a,x):return [v*x for v in a]
def div(a,b):
    assert b[0]!=0
    z=[F(0)]*N
    for k in range(N):
        z[k]=(a[k]-sum(b[i]*z[k-i] for i in range(1,k+1)))/b[0]
    return z
def sqrt_unit(a):
    assert a[0]==1
    z=c(1)
    for k in range(1,N):
        z[k]=(a[k]-sum(z[i]*z[k-i] for i in range(1,k)))/2
    assert mul(z,z)==a
    return z
one=c(1);t=c(0);t[1]=F(1)
R=div(add(one,t),sub(one,t))
a=list(map(F,[1,0,4,8,27,73]))
AA=sqrt_unit(mul(a,R))
L=sqrt_unit(scale(mul(add(a,one),R),F(1,2)))
Q=sqrt_unit(scale(add(a,one),F(1,2)))
eq=sub(sub(mul(sub(one,t),add(L,one)),mul(sub(one,scale(t,3)),AA)),mul(add(one,t),Q))
assert eq==c(0)
num=mul(mul(sub(one,t),sub(one,t)),mul(add(L,one),add(L,one)))
den=mul(add(one,t),add(mul(sub(one,t),a),add(one,t)))
flat=div(num,den)
assert flat==list(map(F,[2,-4,F(3,2),2,F(-21,8),F(-1,2)]))
kap=div(scale(mul(mul(sub(one,t),sub(one,t)),mul(add(L,one),add(L,one))),2),mul(add(mul(sub(one,t),AA),add(one,t)),add(mul(sub(one,t),AA),add(one,t))))
assert kap==list(map(F,[2,-4,2,-1,0,F(1,2)]))
assert sub(kap,flat)==list(map(F,[0,0,F(1,2),-3,F(21,8),1]))
print("PASS: exact width-31 pivot obstruction, bridge bound, polynomial identity, and flat Taylor coefficients")
