#!/usr/bin/env python3
"""Exact finite certificate for d=3, all N=t+1>=64.
Only stdlib integers and rational outward intervals. No float, no root solver.
Read the accompanying proof for the analytic Cauchy and transport bounds.
"""
from fractions import Fraction as Q
from math import comb, factorial, isqrt

P=384
S=1<<P
K=40
L=220
TAIL=Q(1,100000)
N0=64

def fl(x): return x.numerator//x.denominator
def ce(x): return -fl(-x)
class I:
    __slots__=("lo","hi")
    def __init__(self,x=0):
        q=Q(x)*S
        self.lo,self.hi=fl(q),ce(q)
    @classmethod
    def raw(cls,lo,hi):
        assert lo<=hi
        z=object.__new__(cls);z.lo,z.hi=lo,hi;return z
    @classmethod
    def bounds(cls,lo,hi):
        return cls.raw(fl(Q(lo)*S),ce(Q(hi)*S))
    def lower(self):return Q(self.lo,S)
    def upper(self):return Q(self.hi,S)
    def ab(self):return Q(max(abs(self.lo),abs(self.hi)),S)
    def __neg__(self):return I.raw(-self.hi,-self.lo)
    def __add__(self,o):
        o=asI(o);return I.raw(self.lo+o.lo,self.hi+o.hi)
    __radd__=__add__
    def __sub__(self,o):return self+-asI(o)
    def __rsub__(self,o):return asI(o)+-self
    def __mul__(self,o):
        o=asI(o);v=[a*b for a in (self.lo,self.hi) for b in (o.lo,o.hi)]
        return I.raw(min(v)//S,-((-max(v))//S))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=asI(o);assert not o.lo<=0<=o.hi
        v=[Q(a*S,b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)]
        return I.raw(fl(min(v)),ce(max(v)))
    def __rtruediv__(self,o):return asI(o)/self
def asI(x):return x if isinstance(x,I) else I(x)

def expq(x):
    x=Q(x);assert 0<=x<202
    v=s=Q(1)
    for j in range(1,201):
        v*=x/j;s+=v
    tail=v*x/201/(1-x/202)
    return I.bounds(s,s+tail)

def atan_inv(q):
    s=sum((Q((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(120)),Q(0))
    return I.bounds(s,s+Q(1,241*q**241))
pi=16*atan_inv(5)-4*atan_inv(239)
sq=I.raw(isqrt(3*S*S),isqrt(3*S*S)+1)
def sc(x):
    assert x.ab()<2
    v=I(1);ss=I(0);cc=I(1)
    for j in range(1,81):
        v=v*x/j
        if j%2:ss=ss+((-1)**((j-1)//2))*v
        else:cc=cc+((-1)**(j//2))*v
    err=Q(2**81,factorial(81))
    e=I.bounds(-err,err)
    return cc+e,ss+e

def envelope(v):
    return expq(3*v/2)/(2*pi*sq*v)

# Exact rational finite Taylor coefficient enclosures.
# For k=3 n-sum has an infinite tail, explicitly bounded for each coefficient.
def high(v,derivs):
    a,b=v.numerator,v.denominator
    sums=[[0]*(K+1) for l in range(derivs+1)]
    sums[0][0]=1
    den=powv=1
    poly=[1]+[0]*K
    for n in range(1,L+1):
        for _ in range(3):
            for j in range(K,0,-1):poly[j]+=(n-1)*poly[j-1]
        fac=(b*n)**3;den*=fac;powv*=a**3
        for l in range(derivs+1):
            ff=1
            for z in range(l):ff*=3*n-z
            term=(-1)**n*(powv//a**l)*ff*b**l
            row=sums[l]
            for j in range(K+1):row[j]=row[j]*fac+term*poly[j]
    n=L+1
    out=[]
    for l,row in enumerate(sums):
        r=[]
        for j,z in enumerate(row):
            assert (v/(n+1))**3*Q(n+1,n)**(2*j+l)<Q(1,2)
            tail=2*v**(3*n-l)*Q(n**l,factorial(n)**3)*Q(3*n*n,2)**j/factorial(j)
            mid=Q(z,den*3**l)
            r.append(I.bounds(mid-tail,mid+tail))
        out.append(r)
    return out

def low(v,k):
    assert k in (1,2)
    res=[Q(0)]*(K+1);res[0]=1
    p=[1]+[0]*K
    for n in range(1,K//(3-k)+1):
        for _ in range(k):
            for j in range(K,0,-1):p[j]+=(n-1)*p[j-1]
        start=(3-k)*n;f=(-v**3)**n/factorial(n)**k
        for j in range(K-start+1):res[start+j]+=f*p[j]
    return [I(z) for z in res]

# Complex interval arithmetic and truncated polynomial arithmetic.
def c(x=0,y=0):return asI(x),asI(y)
def ca(a,b):return a[0]+b[0],a[1]+b[1]
def cm(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def cs(a,x):return a[0]*x,a[1]*x
def zeros():return [c() for _ in range(K+1)]
def pa(a,b):return [ca(x,y) for x,y in zip(a,b)]
def ps(a,x):return [cs(z,x) for z in a]
def pm(a,b):
    res=zeros()
    for i in range(K+1):
        for j in range(K+1-i):
            res[i+j]=ca(res[i+j],cm(a[i],b[j]))
    return res

def targets():
    R=12;w=c(Q(1,2),sq/2);b=cs(w,R)
    pw=[c(1)]
    for j in range(1,K+2):pw.append(cm(pw[-1],b))
    delta=zeros()
    for j in range(1,K+1):
        delta[j]=ca(cs(pw[j+1],Q(3,j+1)),cs(pw[j],Q(-2,j)))
    ex=zeros();ex[0]=c(1)
    for j in range(1,K+1):
        for q in range(1,j+1):
            ex[j]=ca(ex[j],cs(cm(delta[q],ex[j-q]),Q(q,j)))
    mu=[cm(w,z) for z in pw[:K+1]]
    C=zeros();C[0]=c(1);C[1]=c(Q(-2,3))
    D=zeros();D[0]=c(1);D[1]=c(Q(-1,3))
    A=pm(C,D);tau=Q(1,36)
    V0=zeros();V0[0]=c(1)
    V1=pm(C,mu);V1[0]=ca(V1[0],c(-tau))
    V2=pa(pm(A,pm(mu,mu)),ps(pm(C,mu),-2*tau));V2[0]=ca(V2[0],c(2*tau*tau))
    phase=sc(18*sq-Q(31,3)*pi)
    return [[2*cm(phase,z)[0] for z in pm(ex,V)] for V in (V0,V1,V2)]

def bern(p):
    return [sum((p[j]*Q(comb(k,j),comb(K,j)) for j in range(k+1)),I()) for k in range(K+1)]
def split(B):
    left=[B[0]];right=[B[-1]]
    while len(B)>1:
        B=[(a+b)/2 for a,b in zip(B,B[1:])]
        left.append(B[0]);right.append(B[-1])
    return left,right[::-1]

def positive(B,dep=0):
    if min(z.lower() for z in B)>TAIL:return 1
    assert dep<7,"edge sign certificate failed"
    l,r=split(B);return positive(l,dep+1)+positive(r,dep+1)

def relative(B,a,b,dep=0):
    e=b/N0
    Mlo=1/expq(120*e+2592*e*e).upper()
    if max(z.ab() for z in B)+TAIL<Mlo/20:return 1
    assert dep<7,"initial relative residual certificate failed"
    l,r=split(B);m=(a+b)/2
    return relative(l,a,m,dep+1)+relative(r,m,b,dep+1)

def arithmetic():
    assert pi.lower()>Q(314,100) and pi.upper()<Q(22,7)
    assert sq.upper()<Q(1733,1000)
    assert (2*pi*sq).upper()<11
    assert (pi/2).upper()<Q(63,50)**2
    assert (2*pi).lower()>Q(5,2)**2
    assert expq(Q(1,2)).lower()>Q(50,33)
    assert expq(Q(54,5)).upper()<50000
    assert expq(12).upper()<200000
    assert expq(2).upper()<8
    assert expq(8).lower()>2664
    assert expq(Q(2,3)).upper()<2
    assert expq(Q(1,6)).upper()<Q(591,500)
    assert 3*(Q(89,80)*Q(591,500)-1)<1
    assert Q(6000000,2**K)<TAIL
    r=Q(3,16)
    assert (1+r)*(1+r**3)/3*(1+1/(1-r))**2*Q(19,18)*Q(64,63)<Q(9,4)
    assert Q(4,3)*Q(64,63)*Q(13,12)<2
    assert (18*sq/(1-r/2)-pi/3).upper()<(11*pi).lower()
    print("PASS exact analytic constants",flush=True)

def main():
    arithmetic()
    R=Q(12);M=envelope(R);Y=high(R,2);T=targets()
    for l in range(3):
        p=[(Y[l][j]/M-T[l][j])/N0**j for j in range(K+1)]
        cells=relative(bern(p),Q(0),Q(1))
        print("PASS relative initial derivative",l,"Bernstein cells",cells,flush=True)
    for j,a in enumerate((160,279,397,513,629,743,856,968,1079,1200),1):
        v=Q(a,100);M=envelope(v);H=high(v,0)[0];B=low(v,2);A=low(v,1)
        p=[((-1)**j)*(H[q]-3*B[q]+2*A[q])/M/N0**q for q in range(K+1)]
        cells=positive(bern(p))
        print("PASS edge sign",j,str(v),"Bernstein cells",cells,flush=True)
    print("PASS continuous N>=64 d=3 cutoff certificate",flush=True)
if __name__=="__main__":main()
