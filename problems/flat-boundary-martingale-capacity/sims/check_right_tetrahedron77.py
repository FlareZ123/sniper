#!/usr/bin/env python3
"""Exact rational certificate for the T_4 shell/slice capacity theorem.
No external packages; the square-root parameter is enclosed by rational squares.
"""
from fractions import Fraction as F

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo,I):
            self.lo,self.hi=lo.lo,lo.hi
        else:
            self.lo=F(lo); self.hi=F(lo if hi is None else hi)
        assert self.lo<=self.hi
    def __add__(self,y):
        y=I(y); return I(self.lo+y.lo,self.hi+y.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,y): return self+-I(y)
    def __rsub__(self,y): return I(y)+-self
    def __mul__(self,y):
        y=I(y); z=[x*w for x in (self.lo,self.hi) for w in (y.lo,y.hi)]
        return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,y):
        y=I(y); assert y.lo*y.hi>0
        return self*I(1/y.hi,1/y.lo)
    def __pow__(self,n):
        assert n>=0
        z=I(1)
        for _ in range(n): z=z*self
        return z
    def absmax(self): return max(abs(self.lo),abs(self.hi))

def equations(a,b,L,S):
    return [12*L*b-b+a-3*L*S*a,
        -36*L*a*b+12*L*a+24*L*b-3*L-5*a*a*b+3*a*a+9*a*b-3*a-3*b,
        12*L*a*b+3*L+2*a*a*b-a*a-3*a*b]

def jac(a,b,L,S):
    return [[1-3*L*S,12*L-1,12*b-3*S*a],
      [-36*L*b+12*L-10*a*b+6*a+9*b-3,
       -36*L*a+24*L-5*a*a+9*a-3,
       -36*a*b+12*a+24*b-3],
      [12*L*b+4*a*b-2*a-3*b,12*L*a+2*a*a-3*a,12*a*b+3]]

def inv(A):
    A=[list(map(F,row))+[F(i==j) for j in range(3)] for i,row in enumerate(A)]
    for i in range(3):
        j=next(j for j in range(i,3) if A[j][i]); A[i],A[j]=A[j],A[i]
        d=A[i][i]; A[i]=[x/d for x in A[i]]
        for j in range(3):
            if i!=j:
                c=A[j][i]; A[j]=[x-c*y for x,y in zip(A[j],A[i])]
    return [row[3:] for row in A]

slo=F('5.744562646'); shi=F('5.744562647'); assert slo*slo<33<shi*shi
S=I(slo,shi); sm=(slo+shi)/2
x0=list(map(F,['0.2925041','0.7944547','0.1117300'])); rad=F(1,10**6)
X=[I(x-rad,x+rad) for x in x0]
M=inv(jac(*x0,sm)); E=equations(*x0,S); J=jac(*X,S)
err=max(sum(M[i][k]*E[k] for k in range(3)).absmax() for i in range(3))
Lip=max(sum((I(i==j)-sum(M[i][k]*J[k][j] for k in range(3))).absmax() for j in range(3)) for i in range(3))
assert err<rad/2 and Lip<F(1,2)
# G(x)=x-M E(x) is a contraction of the box into itself.
# The exact inverse M is nonsingular, so its unique fixed point solves E=0.
a,b,L=X; r=1-a;t=1-b;D=b-a
assert a.lo>0 and b.hi<1 and r.lo>0 and t.lo>0 and D.lo>0
assert (L-b*a*a/3).lo>0  # high-side radial kernel
assert (4*L*b-D/3).lo>0  # high-side angular kernel
assert (20*L/3-r).lo>0   # low-side left hinge moment
assert (3*L*S-8*t).lo>0  # low-side atom covers negative mass
assert (L-I(F(1,9))).lo>0
print('PASS: exact rational contraction and all stress/slice positivity inequalities')
print('center displacement <',float(err),'Lipschitz bound <',float(Lip))
print('Lambda in [',float(L.lo),',',float(L.hi),']')
