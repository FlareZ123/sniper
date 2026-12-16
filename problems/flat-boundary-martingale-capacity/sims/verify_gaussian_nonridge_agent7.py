#!/usr/bin/env python3
"""Exact directed-rounding certificate: two-plane convex Gaussian density beats every ridge.
Only standard-library integer/rational operations. No floating-point decision.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

S=10**60

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)

def rat(x):
    x=F(x)
    return (x.numerator*S//x.denominator,ceildiv(x.numerator*S,x.denominator))

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    v=[x*y for x in a for y in b]
    return min(v)//S,ceildiv(max(v),S)
def scale(a,q):
    q=F(q); n,d=q.numerator,q.denominator
    if n<0:return neg(scale(a,-q))
    return a[0]*n//d,ceildiv(a[1]*n,d)
def div(a,b):
    assert b[0]>0
    z=[F(x*S,y) for x in a for y in b]
    l,u=min(z),max(z)
    return l.numerator//l.denominator,ceildiv(u.numerator,u.denominator)

def atan_recip(n):
    out=(0,0)
    for i in range(80):
        t=rat(F(1,(2*i+1)*n**(2*i+1)))
        out=add(out,t if i%2==0 else neg(t))
    # First omitted term bounds the alternating remainder.
    rem=rat(F(1,161*n**161))[1]
    return out[0]-rem,out[1]+rem

pi=sub(scale(atan_recip(5),16),scale(atan_recip(239),4))
assert pi[0]>3*S and pi[1]<4*S
# floor/ceil of S / sqrt(2*pi), for exact rational pi endpoints.
phi0=(isqrt(S**3//(2*pi[1])),isqrt(S**3//(2*pi[0]))+1)

@lru_cache(maxsize=50000)
def normal(x):
    """Return outward enclosures of phi(x), Phi(x), for rational |x|<=8."""
    x=F(x); assert abs(x)<=8
    q=x*x/2; qn,qd=q.numerator,q.denominator
    t=(S,S); es=(S,S); integ=(S,S)
    for n in range(1,251):
        t=(t[0]*qn//(qd*n),ceildiv(t[1]*qn,qd*n))
        # Lagrange remainder of exp(-z) is <= z^n/n! on z>=0;
        # integrated remainder is <= |x| times this / (2n+1).
        if n>q and t[1]<=10**23:
            es=(es[0]-t[1],es[1]+t[1])
            v=ceildiv(t[1],2*n+1)
            integ=(integ[0]-v,integ[1]+v)
            break
        u=(t[0]//(2*n+1),ceildiv(t[1],2*n+1))
        es=add(es,t if n%2==0 else neg(t))
        integ=add(integ,u if n%2==0 else neg(u))
    else: raise AssertionError('Taylor loop did not terminate')
    pdf=mul(phi0,es)
    cdf=add(rat(F(1,2)),mul(phi0,scale(integ,x)))
    return (max(0,pdf[0]),pdf[1]),(max(0,cdf[0]),min(S,cdf[1]))

@lru_cache(maxsize=None)
def mills(x):
    p,P=normal(x)
    mu=div(p,sub((S,S),P))
    return mu,sub(mu,rat(x))

B=F(4,5); C=F(101,125); b1=F(212378,10**6); b2=F(66169,10**6)
A=F(-9,5); E=F(3,20); U=F(18229,100000); L=F(18237,100000)
assert B-C*C>0
assert 4*(b1*b1+b2*b2)<F(45,100)**2
assert 6*(B-C*C)/(1+B)>F(45,100)
assert F(45,100)/3<U<L

@lru_cache(maxsize=None)
def trust(mu):
    """Any SPD mu*K+lambda*I gives an upper bound via completing the square.
    Bisection merely finds a convenient exact rational lambda.
    """
    assert mu>=0
    off=mu*C
    low=-2*mu-1; high=F(1)
    def terms(lam):
        aa=mu+lam; dd=mu*B+lam; det=aa*dd-off*off
        if aa<=0 or det<=0:return None
        v1=dd*b1-off*b2; v2=aa*b2-off*b1
        return det,v1,v2
    for _ in range(44):
        mid=(low+high)/2; v=terms(mid)
        if v is not None and v[1]**2+v[2]**2<=v[0]**2:high=mid
        else:low=mid
    det,v1,v2=terms(high)
    assert det>0
    return high+(b1*v1+b2*v2)/det

def prove_ridges():
    stack=[(F(-3),F(6),0)]; n=0; leaves=0; maxdepth=0
    while stack:
        l,r,depth=stack.pop(); n+=1
        mu=F(mills(l)[0][0],S); d=F(mills(r)[1][0],S)
        assert d>0
        # mu increasing, D decreasing, K positive definite.
        if trust(mu)<=U*d:
            leaves+=1; maxdepth=max(maxdepth,depth)
        else:
            assert depth<22,('unresolved ridge interval',l,r)
            m=(l+r)/2; stack.extend([(l,m,depth+1),(m,r,depth+1)])
    assert n==2*leaves-1
    print('ridge certificate:',n,'nodes,',leaves,'leaves, depth',maxdepth,flush=True)

# Witness h=max(0,z,3*z/4+3*w/20+1/20), z=y-A.
# For y>=A use g(y)=1/3-5*z/3; for y<A use g(y)=1/3+5*z.
# E[h|y]=z_+ + E*psi(g); E[w*h|y]=E*Phi(g);
# E[(w*w-1)*h|y]=E*phi(g).
def integrand(y,side):
    z=y-A; g=F(1,3)+(-F(5,3) if side==1 else F(5))*z
    p,P=normal(g); py,_=normal(y)
    psi=add(p,scale(P,g))
    # This integrates (gain numerator - L*denominator) of the extra hinge.
    pp=2*b1*y-y*y+1-L; qq=2*b2-2*C*y
    return mul(py,sub(add(scale(psi,pp),scale(P,qq)),scale(p,B)))

def midpoint(l,r,side,n):
    h=(r-l)/n; s=(0,0)
    for i in range(n):s=add(s,integrand(l+(F(i)+F(1,2))*h,side))
    out=scale(s,h)
    # Bound |f''|<=1500 throughout both intervals (proof in manuscript).
    err=rat(F(1500)*(r-l)**3/(24*n*n))[1]
    return out[0]-err,out[1]+err

def prove_witness():
    p,P=normal(A); q=sub((S,S),P)
    # Exact baseline E[(gain polynomial-L)*(y-A)_+].
    base=sub(scale(q,2*b1+L*A),scale(p,1+L))
    # A2=-8 at y=A-5/3; A1=-8 at y=A+5.
    left=midpoint(A-F(5,3),A,-1,4096)
    right=midpoint(A,A+5,1,8192)
    # Both discarded tails together have absolute integral <= 10 phi(8).
    p8=normal(F(8))[0]; tail=10*p8[1]
    extra=add(left,right); extra=(extra[0]-tail,extra[1]+tail)
    cert=add(base,scale(extra,E))
    assert cert[0]>0,cert
    print('witness signed excess lower bound >',cert[0]*10**9//S,'/ 10^9',flush=True)
    print('PASS: every ridge gain <= 18229/100000 < 18237/100000 < witness gain',flush=True)

if __name__=='__main__':
    prove_ridges(); prove_witness()
