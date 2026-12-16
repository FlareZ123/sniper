#!/usr/bin/env python3
"""Exact local certificate for the second-r-order upper path model.

Requires SymPy. The manuscript proves that both normalized row polynomials
are of degree at most four in the row index, hence the five symbolic rows
u=0,...,4 certify the all-index identity. Further numeric rows are supplemental.
No floating point calculations are used.
"""
import argparse
import math
import sympy as s
from functools import lru_cache

B, Y = s.symbols('B Y')
C = 1+B
ZERO = (s.Integer(0),)*3
ONE = (s.Integer(1),s.Integer(0),s.Integer(0))

def add(a,b): return tuple(s.cancel(x+y) for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def mul(a,b): return tuple(s.cancel(sum(a[j]*b[i-j] for j in range(i+1))) for i in range(3))
def inv(a):
    a0,a1,a2 = a
    return tuple(s.cancel(x) for x in (1/a0,-a1/a0**2,a1**2/a0**3-a2/a0**2))
def sc(a,b): return tuple(s.cancel(x*b) for x in a)
def qp(n): return (s.Integer(1),s.Integer(n),s.Integer(math.comb(n,2)))

@lru_cache(None)
def gaussian(n,k):
    if k<0 or k>n: return ZERO
    if k==0 or k==n: return ONE
    return add(gaussian(n-1,k-1),mul(qp(k),gaussian(n-1,k)))

def weights(b):
    c=1+b
    p=2*b*(2*b**2+3*b+3)/c**2
    pp=b**2*(b+3)/c**2
    p2=b*(5*b**5+25*b**4+52*b**3+46*b**2+27*b+5)/c**5
    p3=2*b*(4*b**5+27*b**4+51*b**3+48*b**2+24*b+6)/c**5
    py=b*(b**5+6*b**4+2*b**3+18*b**2+3*b+2)/c**5
    l2=b**2*(b**5+2*b**4+12*b**3+6*b**2+9*b+2)/c**5
    l3=b*(9*b**6+6*b**5+107*b**4+4*b**3+63*b**2+2*b+1)/(2*c**5)
    return tuple(s.cancel(x) for x in (p,pp,p2,p3,py,l2,l3))

def kernel(n,b):
    g=[ONE]
    for h in range(1,n+1):
        g.append(mul(mul(g[-1],qp(h-1)),add(qp(h),neg(ONE))))
    out=[]
    for u in range(n+1):
        row=[ZERO]*(2*n+1)
        G=[ONE]*(u+1)
        for l in range(u-1,-1,-1):
            G[l]=mul(G[l+1],add(ONE,sc(add(qp(l),neg(ONE)),b)))
        for l in range(u+1):
            a=sc(mul(mul(gaussian(u,l),G[l]),qp(math.comb(l,2))),b**l)
            for h in range(min(l,u-l,2)+1):
                d=mul(mul(mul(a,g[h]),gaussian(l,h)),gaussian(u-l,h))
                for t in range(l+1):
                    v=u-h+t
                    w=mul(mul(d,gaussian(l,t)),qp((u-h)*(l-t)))
                    row[v]=add(row[v],w)
        out.append(row)
    return out

def upper(n,b):
    J=kernel(n,b)
    for u in range(n+1):
        for z in range(u):
            factor=mul(J[u][z],inv(J[z][z]))
            for v in range(z,2*z+1):
                J[u][v]=add(J[u][v],neg(mul(factor,J[z][v])))
        assert all(x==ZERO for x in J[u][:u]),u
    return J

def paths(u,b):
    c=1+b
    p,pp,p2,p3,py,l2,l3=weights(b)
    dp=[[ZERO]*(2*u+1) for _ in range(u+1)]
    dp[0][0]=ONE
    for m in range(u):
        h=u-m-1
        for y in range(2*m+1):
            if dp[m][y]==ZERO: continue
            for ds,dy,w in (
                (1,1,(c,b+h*p+y*pp,h*p2+math.comb(h,2)*p3+math.comb(y,2)*py)),
                (1,2,(b,h*b,h*y*b/2)),
                (2,3,(0,0,h*l2+math.comb(h,2)*l3))):
                if m+ds<=u:
                    dp[m+ds][y+dy]=add(dp[m+ds][y+dy],mul(dp[m][y],w))
    return dp[u]

def check(n,b):
    J=upper(n,b)
    count=0
    for u in range(n+1):
        for v,a in enumerate(paths(u,b)):
            assert all(s.cancel(x-y)==0 for x,y in zip(a,J[u][v])),(u,v,b,a,J[u][v])
            count+=3
        assert all(x==ZERO for x in J[u][2*u+1:])
    return count

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--numeric-n',type=int,default=10);a=ap.parse_args()
    count=check(4,B)
    print('PASS five symbolic rows,',count,'coefficient identities (certifies all u by polynomial degree bound)')
    num=sum(check(a.numeric_n,s.Rational(b)) for b in (0,1,2,5))
    print('PASS',num,'supplemental exact numeric coefficient identities')
    # all weights have nonnegative numerator after clearing the specified C powers
    for name,w,power in zip(('p','pprime','p2','p3','py','l2','l3'),weights(B),(2,2,5,5,5,5,5)):
        pol=s.Poly(s.cancel(w*C**power),B)
        assert all(x>=0 for x in pol.all_coeffs()),name
    z,h=s.symbols('z h')
    # coefficients at both endpoint values of h, affine in h
    N=s.expand(z*(B+s.Rational(3,2))*C**3-B*C**2-(z-1)*B**2*(B+3)-h*(B-1)**3)
    for ht in (0,z-1):
        pol=s.Poly(s.expand(N.subs(h,ht).subs(z,z+1)),B,z)
        assert all(x>=0 for x in pol.coeffs())
    print('PASS weight and pivot-loss numerator certificates')
if __name__=='__main__':main()
