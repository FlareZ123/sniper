#!/usr/bin/env python3
"""Exact rational certificate for uniform leaf bound and n>=2726 threshold."""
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
b=Q(996,1000); q=Q(993,1000); K=Q(5,2)
r=p**-2; s=p**-3; h=1/p; w=s/b
lt(Q(5,4),p*b);lt(p*b,Q(4,3));lt(q,b);lt(s,q)
lt(h,q);lt(r+s/p,q);lt(4/(p**5*b**3),q)
lt(3*r/(2*b),1);lt(s/b,1)
lt(q/p+2*r/b*(1-q),q);lt((2*r*r+h*s*s)/b,q)
lt(s*s+r*r+r/p,b);lt(s+r**3,b**2)
lt(s*s+r**3+2*r*r/p,b**2)
lt(s+(r+3/p)*(r/b)**3,1)

def rho(k,w0): return k*r*w0**(k-1)/(1-s**k)
for k in range(2,5):
    u=r*q**(k-1); a=rho(k,r);lt(a,1);lt(u+a*(1-u),b**(k-1))
lt(rho(5,r)/b**4,1-r)
lt(rho(2,w),1);lt(q*q+rho(2,w)*(1-q*q),b)
lt(rho(3,w),(b-q)/(1-q)*b**2);lt(3*w/(2*b),1)

# Joint bound for j children with nonzero D.
for k in range(2,13):
    for j in range(k+1):
        A=I(0) if j==0 else j*w**(j-1)*h**(k-j)/(p*b**(k-1))
        B=I(0)
        for a in range(3):
            if a<=j and 2-a<=k-j:
                B+=comb(j,a)*comb(k-j,2-a)*w**(j-a)*h**(k-j-2+a)/(p**3*b**(k-1))
        lt(K*A+B,K)
lt(K*13/(p**13*b**12)+comb(13,2)/(p**14*b**12),K)
lt(Q(14,12),p*b) # tails decrease, both k and k(k-1)
lt((K+h)*b**505,s)

J=((0,1,1),(0,0,1),(1,0,0))
M=tuple(tuple(int(i==j) for j in range(3)) for i in range(3))
def mul(M,J):return tuple(tuple(sum(M[i][k]*J[k][j] for k in range(3)) for j in range(3)) for i in range(3))
v=(p,h,I(1));u=(I(1),h,p);d=2*p+r;c=p*p/d
# Uniform lower bound on path, certified at ell=50 and propagated.
M50=M
for _ in range(50):M50=mul(M50,J)
cp=Q(545,1000)
for i in range(3):
    for j in range(3):lt(cp/c*p**50*v[i]*u[j]/d,M50[i][j])
# At n>=100 and ell<=30 one side has at least 35 vertices.
D=K*(h+1/(p*(p*b)**34))
# Upper crossing coefficients certified independently at each ell.
U=[]
for ell in range(31):
    alpha=max((I(M[i][j])*d/(p**ell*v[i]*u[j])).h for i in range(3) for j in range(3))
    U.append((alpha*c+D*p**(-ell)).h)
    M=mul(M,J)
worst=(0,0,0)
for L in range(3,507):
    ell=next(k for k in range(31) if b**(L-2)*U[k]<cp)
    # 2L-2 skeleton vertices and 2L-3 edges; to guarantee ell internal vertices.
    N=2*L-2+(ell-1)*(2*L-3)+1 if ell else 2
    worst=max(worst,(N,L,ell))
assert worst==(2726,342,4),worst
print('PASS: b=0.996, q=0.993, D<=2.5W, L<=506; threshold',worst)
