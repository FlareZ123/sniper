#!/usr/bin/env python3
"""Exact rational certificate for the quadratic first-zero coefficient.
No external libraries or floating-point decisions. Analytic input identities
and Euler--Maclaurin remainder are justified in the accompanying manuscript.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
from math import comb, factorial

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __post_init__(self):
        assert self.lo <= self.hi
    @staticmethod
    def point(x):
        x=Q(x); return I(x,x)
    def __add__(self, y):
        y = box(y); return I(self.lo+y.lo,self.hi+y.hi)
    __radd__=__add__
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,y): return self + (-box(y))
    def __rsub__(self,y): return box(y) + (-self)
    def __mul__(self,y):
        y=box(y); p=[a*b for a in (self.lo,self.hi) for b in (y.lo,y.hi)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(self,y):
        y=box(y); assert y.lo*y.hi>0
        return self*I(1/y.hi,1/y.lo)
    def powpos(self,n):
        assert self.lo>=0 and n>=0
        return I(self.lo**n,self.hi**n)
    def outward(self,d):
        D=10**d
        return I(Q(self.lo*D//1,D),Q(-((-self.hi*D)//1),D))
    def inside(self,lo,hi):
        assert Q(lo)<self.lo<=self.hi<Q(hi),(self.outward(18),lo,hi)
    def report(self,d=18):
        z=self.outward(d)
        def show(v):
            x=int(v*10**d); sign='-' if x<0 else '';x=abs(x)
            return f'{sign}{x//10**d}.{x%10**d:0{d}d}'
        return '['+show(z.lo)+', '+show(z.hi)+']'

def box(x): return x if isinstance(x,I) else I.point(x)

def atan_inv(n,m=24):
    # Alternating series at 1/n; first m terms and the next term.
    s=sum((Q((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(m)),Q(0))
    s1=s+Q((-1)**m,(2*m+1)*n**(2*m+1))
    return I(min(s,s1),max(s,s1))

def log_at(x,m=80):
    assert x>1
    y=(x-1)/(x+1)
    s=2*sum((y**(2*k+1)/Q(2*k+1) for k in range(m)),Q(0))
    return I(s,s+2*y**(2*m+1)/((2*m+1)*(1-y*y)))

def log_box(x): return I(log_at(x.lo).lo,log_at(x.hi).hi)

def bernoulli(n):
    b=[Q(1)]
    for i in range(1,n+1):
        b.append(-sum((comb(i+1,j)*b[j] for j in range(i)),Q(0))/(i+1))
    return b

def gamma_box(N=64,m=10):
    # H_N - log N - 1/(2N) + sum B_(2j)/(2j N^(2j)),
    # with absolute remainder <= sup|B_(2m)(x)|/(2m N^(2m)).
    assert N==64
    B=bernoulli(2*m)
    H=sum((Q(1,j) for j in range(1,N+1)),Q(0))
    s=box(H)-6*log_at(Q(2))-Q(1,2*N)
    s += sum((B[2*j]/(2*j*N**(2*j)) for j in range(1,m+1)),Q(0))
    bound=sum((comb(2*m,j)*abs(B[j]) for j in range(2*m+1)),Q(0))/(2*m*N**(2*m))
    return s+I(-bound,bound)

def harmonic(n,p=1):return sum((Q(1,j**p) for j in range(1,n+1)),Q(0))

def derivatives(P,L,G,N=20):
    A=I.point(0); AT=I.point(0); AA=I.point(0)
    for k in range(N):
        psi=harmonic(2*k+1)-G
        psi1=P.powpos(2)/6-harmonic(2*k+1,2)
        h=L-psi
        den=factorial(2*k+1); sign=(-1)**k
        v=sign*P.powpos(2*k+1)/den
        vt=sign*P.powpos(2*k)/den
        A+=v*k*h
        AT+=vt*k*((2*k+1)*h+1)
        AA+=v*k*k*(h*h-psi1)
    # For all k>=N each of the 3 absolute term values is at most
    # 30 k^4 P^(2k+1)/(2k+1)!; ratio <= the following decreasing bound.
    assert N>=20 and P.lo>1 and P.hi<Q(22,7) and L.hi<2
    ratio=Q((N+1)**4,N**4)*Q(22,7)**2/((2*N+2)*(2*N+3))
    assert ratio<Q(1,2)
    tail=60*N**4*Q(22,7)**(2*N+1)/factorial(2*N+1)
    assert tail<Q(1,10**21)
    R=I(-Q(1,10**21),Q(1,10**21))
    return A+R,AT+R,AA+R

def main():
    P=(16*atan_inv(5)-4*atan_inv(239)).outward(22)
    L=log_box(P).outward(22)
    G=gamma_box().outward(22)
    print('pi     ',P.report(22)); print('log pi ',L.report(22)); print('gamma  ',G.report(22))
    # Fixed decimal input boxes also used by the Lean certificate. Exact
    # transcendental enclosures are checked above, not assumed as floats.
    assert P==I(Q(31415926535897932384626,10**22),Q(31415926535897932384627,10**22))
    assert L==I(Q(11447298858494001741434,10**22),Q(11447298858494001741435,10**22))
    assert G==I(Q(5772156649015328606065,10**22),Q(5772156649015328606066,10**22))
    A,AT,AA=derivatives(P,L,G)
    c=-A; b=AA/2-c*AT
    for name,val in [('F_a',A),('F_at',AT),('F_aa',AA),('c',c),('b',b)]: print(f'{name:5}',val.report(18))
    c.inside('1.0416858116364','1.0416858116365')
    b.inside('2.2911221023693','2.2911221023694')
    print('PASS: exact rational interval for quadratic coefficient')
if __name__=='__main__':main()
