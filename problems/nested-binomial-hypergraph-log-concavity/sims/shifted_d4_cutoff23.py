#!/usr/bin/env python3
"""Exact d=4 edge certificate on 0 <= 1/N <= 1/2048.
Uses outward dyadic intervals, rational arithmetic, and a Bernstein cover.
Analytic reduction and transport bounds are in shifted-d4-cutoff-agent23.md.
"""
from fractions import Fraction as Q
from math import comb, factorial, isqrt
P=512; S=1<<P; K=24; L=300; N0=2048; TAIL=Q(1,10**8)
R=Q(63,2)
POINTS=[153,264,375,486,597,708,819,930,1041,1152,1263,1375,1486,1597,1708,1819,1929,2041,2152,2263,2374,2485,2596,2707,2818,2930,3041,3150]

def fl(q):return q.numerator//q.denominator
def ce(q):return -fl(-q)
class I:
    __slots__=('lo','hi')
    def __init__(self,x=0):
        q=Q(x)*S;self.lo,self.hi=fl(q),ce(q)
    @classmethod
    def raw(cls,lo,hi):
        assert lo<=hi
        z=object.__new__(cls);z.lo,z.hi=lo,hi;return z
    @classmethod
    def bounds(cls,l,h):return cls.raw(fl(Q(l)*S),ce(Q(h)*S))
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
    def sqrt(self):
        assert self.lo>=0
        return I.raw(isqrt(self.lo*S),isqrt(self.hi*S)+1)
def asI(x):return x if isinstance(x,I) else I(x)

def expq(x):
    x=Q(x);assert 0<=x<402
    v=s=Q(1)
    for j in range(1,401):v*=x/j;s+=v
    tail=v*x/401/(1-x/402)
    return I.bounds(s,s+tail)
def expi(x):
    assert 0<=x.lower() and x.upper()<402
    v=s=I(1)
    for j in range(1,401):v=v*x/j;s=s+v
    tail=v*x/401/(1-x/402)
    return I.bounds(s.lower(),s.upper()+tail.upper())
def atan_inv(q):
    s=sum((Q((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(160)),Q(0))
    return I.bounds(s,s+Q(1,321*q**321))
pi=16*atan_inv(5)-4*atan_inv(239);sq=I(2).sqrt()
def sc(x):
    assert x.ab()<2
    v=I(1);ss=I(0);cc=I(1)
    for j in range(1,121):
        v=v*x/j
        if j%2:ss=ss+((-1)**((j-1)//2))*v
        else:cc=cc+((-1)**(j//2))*v
    err=Q(2**121,factorial(121));e=I.bounds(-err,err)
    return cc+e,ss+e

def envelope(v):
    u=2*pi*v
    return expi(2*sq*v)/(2*u*u.sqrt())

def high(v,derivs):
    a,b=v.numerator,v.denominator
    sums=[[0]*(K+1) for _ in range(derivs+1)];sums[0][0]=1
    den=powv=1;poly=[1]+[0]*K
    for n in range(1,L+1):
        for _ in range(4):
            for j in range(K,0,-1):poly[j]+=(n-1)*poly[j-1]
        fac=(b*n)**4;den*=fac;powv*=a**4
        for l in range(derivs+1):
            ff=1
            for z in range(l):ff*=4*n-z
            term=(-1)**n*(powv//a**l)*ff*b**l
            row=sums[l]
            for j in range(K+1):row[j]=row[j]*fac+term*poly[j]
    n=L+1;out=[]
    for l,row in enumerate(sums):
        rr=[]
        for j,z in enumerate(row):
            assert (v/(n+1))**4*Q(n+1,n)**(2*j+l)<Q(1,2)
            tail=2*v**(4*n-l)*Q(n**l,factorial(n)**4)*Q(2*n*n)**j/factorial(j)
            mid=Q(z,den*4**l);rr.append(I.bounds(mid-tail,mid+tail))
        out.append(rr)
    return out

def low(v,k):
    assert k in (1,2,3)
    res=[Q(0)]*(K+1);res[0]=1;p=[1]+[0]*K
    for n in range(1,K//(4-k)+1):
        for _ in range(k):
            for j in range(K,0,-1):p[j]+=(n-1)*p[j-1]
        start=(4-k)*n;f=(-v**4)**n/factorial(n)**k
        for j in range(K-start+1):res[start+j]+=f*p[j]
    return [I(z) for z in res]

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
        for j in range(K+1-i):res[i+j]=ca(res[i+j],cm(a[i],b[j]))
    return res
def const(z):
    r=zeros();r[0]=z;return r

def targets():
    w=c(sq/2,sq/2);b=cs(w,R);pw=[c(1)]
    for j in range(1,K+2):pw.append(cm(pw[-1],b))
    delta=zeros()
    for j in range(1,K+1):delta[j]=ca(cs(pw[j+1],Q(4,j+1)),cs(pw[j],Q(-3,j)))
    ex=zeros();ex[0]=c(1)
    for j in range(1,K+1):
        for q in range(1,j+1):ex[j]=ca(ex[j],cs(cm(delta[q],ex[j-q]),Q(q,j)))
    mu=[cm(w,z) for z in pw[:K+1]];tau=1/(4*R)
    A=[const(c(1))];M=[const(c(1))]
    for j in range(1,4):
        factor=const(c(1));factor[1]=c(Q(j-4,4))
        A.append(pm(A[-1],factor));M.append(pm(M[-1],mu))
    phase=sc(2*sq*R-Q(227,8)*pi) # phase_inf minus 28 pi
    out=[]
    for l in range(4):
        V=zeros()
        for j in range(l+1):
            rising=Q(1)
            for z in range(l-j):rising*=Q(3,2)+z
            V=pa(V,ps(pm(A[j],M[j]),comb(l,j)*(-1)**(l-j)*rising*tau**(l-j)))
        out.append([2*cm(phase,z)[0] for z in pm(ex,V)])
    return out

def bern(p):return [sum((p[j]*Q(comb(k,j),comb(K,j)) for j in range(k+1)),I()) for k in range(K+1)]
def split(B):
    left=[B[0]];right=[B[-1]]
    while len(B)>1:
        B=[(a+b)/2 for a,b in zip(B,B[1:])];left.append(B[0]);right.append(B[-1])
    return left,right[::-1]
def cover(B,kind,dep=0):
    if kind=='sign' and min(z.lower() for z in B)>TAIL:return 1
    if kind=='mismatch' and max(z.ab() for z in B)+TAIL<Q(9,400):return 1
    assert dep<12,(kind,'subdivision failed')
    l,r=split(B);return cover(l,kind,dep+1)+cover(r,kind,dep+1)

def constants():
    assert sq.lower()>Q(7,5) and sq.upper()<Q(3,2)
    assert pi.lower()>Q(314,100) and pi.upper()<Q(22,7)
    assert (Q(7,2)/64)*Q(128,125)*(100+175/R+75/R**2)<6
    # V^-1 at r0 <= 1/64, xi=63/2: bound by 4, ample slack.
    r=Q(1,64);tau=1/(4*R)
    L0=1+3*Q(3,2)*tau+3*Q(3,4)*tau**2+Q(3,8)*tau**3
    assert (1+r)**2*(1+r**4)/4*(1+1/(1-r))**3*Q(128,125)*L0<4
    assert (1+Q(1,10))*expq(6/R).upper()-1<Q(3,8)
    assert expq(Q(3,50)).upper()<Q(10,9)
    assert 3*R/N0+(4*R/3+Q(3,2))*(R/N0)**2/(1-R/N0)<Q(3,50)
    # bulk lower powers: use xi>=R, xi^1.5 <= xi^2 and decreasing tails.
    assert 768*R**2/expq(R/2).lower()+17*512*R**2/expq(Q(4,5)*R).lower()<Q(1,4)
    assert 3072*R**2/expq(2*R-40).lower()+17*512*R**2/expq(Q(4,5)*R).lower()<Q(1,4)
    # gap for r >=1/2: exp(1/2) < ((3/4)^1.5)/(3/5)^2.
    assert expq(1).upper()<Q(3,4)**3/Q(3,5)**4
    # phase at r0: arctan <= argument; bound with r0 <= R/N0.
    assert (2*sq*R/(1-sq*R/(2*N0))-3*pi/8).upper()<(29*pi).lower()
    # Cauchy norms and tail.
    assert 3*65536*expq(22).upper()+8*expq(23).upper()+23*65536<10**16
    assert Q(10**16,16**(K+1))*Q(16,15)<TAIL
    print('PASS exact transport, phase, Cauchy and lower-power constants',flush=True)

def main():
    constants();Y=high(R,3);T=targets();M=envelope(R)
    for l in range(4):
        p=[(Y[l][j]/M-T[l][j])/N0**j for j in range(K+1)]
        print('PASS initial mismatch',l,'cells',cover(bern(p),'mismatch'),flush=True)
    assert len(POINTS)==28 and POINTS[-1]==100*R and POINTS==sorted(set(POINTS))
    for j,num in enumerate(POINTS,1):
        v=Q(num,100);H=high(v,0)[0];A=low(v,1);B=low(v,2);C=low(v,3);M=envelope(v)
        p=[(-1)**j*(H[i]-6*C[i]+11*B[i]-6*A[i])/M/N0**i for i in range(K+1)]
        print('PASS edge sign',j,v,'cells',cover(bern(p),'sign'),flush=True)
    print('PASS continuous d=4 N>=2048 edge certificate',flush=True)
if __name__=='__main__':main()
