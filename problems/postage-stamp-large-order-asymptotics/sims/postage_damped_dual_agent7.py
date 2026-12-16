#!/usr/bin/env python3
"""Exact directed fixed-point certificate: C_* > 400/349.
All interval endpoints are integers in units 10^-18; no floating point.
"""
from fractions import Fraction as Q
from math import factorial, isqrt
from functools import lru_cache

S=10**18

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)

class I:
    __slots__=('l','u')
    def __init__(self,l,u):
        assert l<=u
        self.l,self.u=l,u
    def __add__(a,b):
        b=iv(b);return I(a.l+b.l,a.u+b.u)
    __radd__=__add__
    def __neg__(a):return I(-a.u,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);p=[a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u]
        return I(min(p)//S,ceildiv(max(p),S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b);assert b.l>0
        p=[(x*S,y) for x in (a.l,a.u) for y in (b.l,b.u)]
        return I(min(x//y for x,y in p),max(ceildiv(x,y) for x,y in p))
    def sqrt(a):
        assert a.l>=0
        return I(isqrt(a.l*S),isqrt(a.u*S)+1)
    def inflate(a,r):
        r=iv(r);assert r.l>=0
        return I(a.l-r.u,a.u+r.u)
    def low(a):return Q(a.l,S)
    def high(a):return Q(a.u,S)

def iv(x):
    if isinstance(x,I):return x
    x=Q(x);n=x.numerator*S;d=x.denominator
    return I(n//d,ceildiv(n,d))

# Machin identity pi=16 atan(1/5)-4 atan(1/239).
def atan_bounds(n,m):
    t=sum(((-1)**j*Q(1,(2*j+1)*n**(2*j+1)) for j in range(m)),Q(0))
    s=t+(-1)**m*Q(1,(2*m+1)*n**(2*m+1))
    return min(t,s),max(t,s)
a,b=atan_bounds(5,20);c,d=atan_bounds(239,8)
PI=I(iv(16*a-4*d).l,iv(16*b-4*c).u)
assert PI.low()>Q(3141592653589793,10**15) and PI.high()<Q(22,7)

@lru_cache(maxsize=100000)
def sc(q):
    """sin(pi*q), cos(pi*q) with exact remainder; reduce rational q first."""
    q=Q(q);q-=2*((q+1)//2)
    assert -1<=q<=1
    x=PI*q;x2=x*x
    c=iv(Q(1,factorial(24)))
    for j in range(11,-1,-1):c=c*x2+Q((-1)**j,factorial(2*j))
    s=iv(Q(1,factorial(25)))
    for j in range(11,-1,-1):s=s*x2+Q((-1)**j,factorial(2*j+1))
    # Taylor theorem, all sine/cosine derivatives bounded by 1.
    return (s*x).inflate(Q(22,7)**26/factorial(26)),c.inflate(Q(22,7)**25/factorial(25))

@lru_cache(maxsize=100000)
def en(q):
    """exp(-q), 0<=q<=4, via positive exp series and geometric tail."""
    q=Q(q);assert 0<=q<=4
    x=iv(q);t=iv(1);s=t
    for n in range(1,37):t=t*x/n;s+=t
    # omitted terms <= first omitted / (1-4/38)
    tail=t*x/37*Q(38,34)
    return iv(1)/I(s.l,(s+tail).u)

def log_unit(x):
    """Log interval with input in [1/2, 3]."""
    assert x.l>=S//2 and x.u<=3*S
    u=(x-1)/(x+1);assert max(abs(u.l),abs(u.u))<=S//2
    u2=u*u;v=u;t=iv(0)
    for j in range(20):t+=v/(2*j+1);v*=u2
    return (2*t).inflate(Q(2,41*2**41)*Q(4,3))
LOG2=log_unit(iv(2))

def lg(x):
    x=iv(x);assert x.l>0
    k=0
    while x.u<S:x*=2;k-=1
    while x.l>=2*S:x/=2;k+=1
    assert x.l>=S//2 and x.u<=3*S
    return log_unit(x)+k*LOG2

p=Q(349,400);r=1-p
# a, k (frequency k*pi/6), coefficient
POS=((0,5,44063),(0,6,6132),(Q(1,4),16,564),(Q(1,4),20,3417),(Q(1,2),16,5122),(Q(1,2),17,7679))
NEG=((12,28615),(24,4160),(48,80),(60,67),(72,9),(84,36),(96,1),(108,16))

def kernel(x):
    v=iv(0)
    for a,k,w in POS:v+=w*(1-en(a*x)*sc(Q(k,6)*x)[1])
    for k,w in NEG:v-=w*(1-sc(Q(k,6)*x)[1])
    return v

# F(0)=0, F'(0)=D; |F''|<=M.  Near zero Taylor, elsewhere chord bound.
D=sum(a*w for a,k,w in POS)
M=sum(w*(a*a+(Q(22*k,42))**2) for a,k,w in POS)+sum(w*Q(22*k,42)**2 for k,w in NEG)
N=512
assert D-M*Q(1,2*N)>0
lo=min(kernel(Q(i,N)).low() for i in range(1,N+1))
assert lo>M/(8*N*N)
print('Levy kernel: all x in [0,1] PASS; grid lower>',lo-M/(8*N*N),flush=True)

# Precompute U(a-it) and p|U|.
rows=[]
for a,k,w in POS:
    t=PI*Q(k,6);s,c=sc(Q(k,6));e=en(a)
    den=iv(a)*a+t*t
    re=(a*(1-e*c)+t*e*s)/den
    im=(t*(1-e*c)-a*e*s)/den
    norm=(re*re+im*im).sqrt();A=p*norm
    assert A.low()>r
    rows.append((a,k,w,re/norm,im/norm,A))
# log |phi(negative even harmonic)| <= log r; all coefficients positive.
const=-sum(w for _,w in NEG)*lg(r)

def objective(x,tail=False):
    ans=const
    for a,k,w,co,si,A in rows:
        if a and tail:H=A-r*en(8*a)
        else:
            s,c=sc(Q(k,6)*x)
            H=A+r*en(a*x)*(co*c+si*s)
        ans+=w*lg(H)
    return ans

# G'' <= sum w*r*(a^2+t^2)/(A-r).  Drop the nonpositive square of H'/H.
M2=sum(w*r*(a*a+Q(22*k,42)**2)/(A.low()-r) for a,k,w,co,si,A in rows)
N=4096
h=Q(8,N)
lo=min(objective(i*h).low() for i in range(N+1))
assert lo>M2*h*h/8
print('Residual x in [0,8] PASS; lower>',lo-M2*h*h/8,flush=True)
# For x>=8, damped terms bounded by constants; the remaining two pure terms
# have common period 12.  Check one period, same chord inequality.
M3=sum(w*r*Q(22*k,42)**2/(A.low()-r) for a,k,w,co,si,A in rows if not a)
N=1024;h=Q(12,N)
lo=min(objective(i*h,tail=True).low() for i in range(N+1))
assert lo>M3*h*h/8
print('Residual x>=8 PASS; lower>',lo-M3*h*h/8,flush=True)
print('C_* > 400/349')
