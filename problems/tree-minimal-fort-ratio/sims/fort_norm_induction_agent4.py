#!/usr/bin/env python3
"""Exact rational certificate for weighted-norm all-order induction for the exact path threshold."""
from fractions import Fraction as Q
from math import comb

class I:
    def __init__(self,l,h=None):
        if isinstance(l,I): self.l,self.h=l.l,l.h
        else: self.l,self.h=Q(l),Q(l if h is None else h)
        assert self.l<=self.h
    def __add__(a,b):
        b=I(b); return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a): return I(-a.h,-a.l)
    def __sub__(a,b): return a+-I(b)
    def __rsub__(a,b): return I(b)+-a
    def __mul__(a,b):
        b=I(b); v=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]; return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b); assert b.l*b.h>0; return a*I(1/b.h,1/b.l)
    def __rtruediv__(a,b): return I(b)/a
    def __pow__(a,k):
        if k<0: return (1/a)**(-k)
        if k==0: return I(1)
        if a.l>=0: return I(a.l**k,a.h**k)
        if a.h<=0: return ((-a)**k)*((-1)**k)
        return I(0 if k%2==0 else a.l**k,max(a.l**k,a.h**k))

def lt(a,b):
    assert I(a).h<I(b).l,(float(I(a).h),float(I(b).l))

p=I(Q(132471795724474,10**14),Q(132471795724475,10**14))
assert p.l**3-p.l-1<0<p.h**3-p.h-1
r=p**-2; s=p**-3; h=1/p; d=2*p+r
pi=p/d; pi2=r/d; cp=p*p/d
q=Q(993,1000); beta=Q(9961,10000); K=Q(5,2)
all_sq=Q(100001,100000); branch_sq=Q(999,1000)
# Markov norm contractions: strict branch bound, even with one large child.
lt(Q(1,4),pi);lt(r*r/pi+s*s/pi2,Q(49,25))
lt(q*all_sq+2*r*p**-77/(1-h)**2,Q(999,1000))
lt(Q(999,1000)**2,branch_sq)
lt(Q(7,5)*beta**159+2*r*159*p**-83,Q(999,1000))
lt(Q(160,159),p)
# If a balanced edge exists, at least one endpoint-rooted component branches.
edge_multiplier=Q(9996,10000)
lt(all_sq*branch_sq,edge_multiplier**2)
lt(cp*edge_multiplier+2*K*p**-77,Q(545,1000))
# Otherwise a centroid has all child subtrees of order <=76.
S=159*(1+(p**76-1)/76)
lt(h*beta**159+(K*S+h*h*S*S/2)*p**-160,Q(545,1000))
lt(Q(160,159)**2,p)
# Exact path lower bound from n=52, propagated by nonnegative J.
J=((0,1,1),(0,0,1),(1,0,0))
M=tuple(tuple(int(i==j) for j in range(3)) for i in range(3))
for _ in range(50):
    M=tuple(tuple(sum(M[i][k]*J[k][j] for k in range(3)) for j in range(3)) for i in range(3))
v=(p,h,I(1));u=(I(1),h,p)
for i in range(3):
    for j in range(3):lt(Q(545,1000)/cp*p**50*v[i]*u[j]/d,M[i][j])
print("PASS: all-order weighted norm induction, balanced edge and small-branch centroid at n>=160")
print("small-branch centroid upper",float((h*beta**159+(K*S+h*h*S*S/2)*p**-160).h))
print("balanced edge upper",float((cp*edge_multiplier+2*K*p**-77).h))
