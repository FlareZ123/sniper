"""Exact sublinear evaluation of the finite left-fringe second moment.

The low-k part uses the four parity triangles.  The high-k part groups
by d=m-n, cuts x at the Euclidean remainder, and sums a degree-d
polynomial in (rho/lambda)^k by geometric progressions.  All arithmetic
is exact over Q(sqrt((1-p)(1+3p))); rational square discriminants are
handled directly over Q.  Regression tests use literal subsets,
independent pair-graph DP, and the older single-sum implementation.
"""
from fractions import Fraction as F
from dataclasses import dataclass
from math import isqrt
from finite_moments import second as old_second, pair_graph, brute_second


@dataclass(frozen=True)
class Quad:
    x: F
    y: F
    D: F

    def coerce(self, v):
        if isinstance(v, Quad):
            assert v.D == self.D
            return v
        return Quad(F(v), F(0), self.D)

    def __add__(self, v):
        v = self.coerce(v)
        return Quad(self.x+v.x, self.y+v.y, self.D)

    __radd__ = __add__

    def __neg__(self):
        return Quad(-self.x, -self.y, self.D)

    def __sub__(self, v):
        return self + (-self.coerce(v))

    def __rsub__(self, v):
        return self.coerce(v) - self

    def __mul__(self, v):
        v = self.coerce(v)
        return Quad(self.x*v.x+self.D*self.y*v.y,
                    self.x*v.y+self.y*v.x, self.D)

    __rmul__ = __mul__

    def __truediv__(self, v):
        v = self.coerce(v)
        norm = v.x*v.x-self.D*v.y*v.y
        if not norm:
            raise ZeroDivisionError("quadratic field")
        return self*Quad(v.x/norm,-v.y/norm,self.D)

    def __rtruediv__(self, v):
        return self.coerce(v)/self

    def __pow__(self, n):
        assert isinstance(n,int)
        if n < 0:
            return (1/self)**(-n)
        out, b = self.coerce(1), self
        while n:
            if n&1:
                out = out*b
            n >>= 1
            if n:
                b = b*b
        return out

    def __eq__(self, v):
        if not isinstance(v,(int,F,Quad)):
            return NotImplemented
        v = self.coerce(v)
        return self.x == v.x and self.y == v.y


def roots(p):
    q = 1-p
    D = q*(1+3*p)
    a,b = isqrt(D.numerator),isqrt(D.denominator)
    s = F(a,b) if a*a==D.numerator and b*b==D.denominator else Quad(F(0),F(1),D)
    l,r = (q+s)/2,(q-s)/2
    u,v = (1-r)/(l-r),(l-1)/(l-r)
    assert l+r==q and l*r==-p*q and u+v==1 and u*l+v*r==1
    return l,r,u,v


def paths(p,n):
    q=1-p
    a=[F(1),F(1)]
    for j in range(2,n+1):
        a.append(q*a[-1]+p*q*a[-2])
    return a


def geom(b,n):
    assert n>=0
    return n if b==1 else (1-b**n)/(1-b)


def triangle(A,B,k,M):
    if M<0:
        return F(0)
    L,H=M//(k+1),M//k
    R=A/B
    out=geom(B,L+1)-R*geom(A,L+1)
    if H>L:
        T=B/R**k
        out+=B**(L+1)*geom(B,H-L)-R**(M+1)*T**(L+1)*geom(T,H-L)
    return out/(1-R)


def mean(p,N):
    t=1-p*p
    return (1-p)*geom(t,N//2+1)+t*geom(t,(N+1)//2)


def low_pairs(p,N,K):
    q=1-p
    a=paths(p,2*min(K,N+2))
    ans=F(0)
    for k in range(1,min(K,N+2)):
        A,B=a[2*k+2],a[2*k]
        for e in (0,1):
            for f in (0,1):
                i=int(k==1 and e==0)
                j=1-f
                h=(k+1)*(2*i+e)+k*(2*j+f)
                ans+=(q*a[k])**e*(q*a[k-1])**f*A**i*B**j*triangle(A,B,k,(N+1-h)//2)
    return ans


def power_product(A,B,e,f):
    """Coefficients of (a0+a1*T)^e (b0+b1*T)^f in O(e+f) field ops."""
    assert e>=0 and f>=0
    a0,a1=A
    b0,b1=B
    c0,c1,c2=a0*b0,a0*b1+a1*b0,a1*b1
    d0=e*a1*b0+f*b1*a0
    d1=(e+f)*a1*b1
    out=[a0**e*b0**f]
    prev=0
    for j in range(e+f):
        cur=out[-1]
        out.append(((d0-c1*j)*cur+(d1-c2*(j-1))*prev)/(c0*(j+1)))
        prev=cur
    return out


def multiply_linear(P,a,b):
    out=[0]*(len(P)+1)
    for j,c in enumerate(P):
        out[j]+=a*c
        out[j+1]+=b*c
    return out


def high_polynomial(p,l,r,u,v,d,xlo,xhi,e):
    """Sum the x-interval's parity-e weights after removing lambda^(dk)."""
    f=(d-e)%2
    lo=(xlo+((e-xlo)%2)-e)//2
    hi=(xhi-((xhi-e)%2)-e)//2
    if lo>hi:
        return []
    m=(d-e-f)//2
    assert 0<=lo<=hi<=m and 0<=xlo<=xhi<d
    A=(u*l*l,v*r*r)
    B=(u,v)
    # (B-A) * sum_i A^i B^(m-i) = A^lo B^(m-lo+1)-A^(hi+1) B^(m-hi).
    X=power_product(A,B,lo,m-lo+1)
    Y=power_product(A,B,hi+1,m-hi)
    den0,den1=B[0]-A[0],B[1]-A[1]
    even=[]
    prev=0
    for j in range(m+1):
        cur=(X[j]-Y[j]-den1*prev)/den0
        even.append(cur)
        prev=cur
    assert X[m+1]-Y[m+1]==den1*even[-1]
    P=[0]*(2*m+1)
    P[::2]=even
    if e:
        P=multiply_linear(P,u,v)
    if f:
        P=multiply_linear(P,u/l,v/r)
    q=1-p
    return [c*q**(e+f) for c in P]


def high_pairs(p,N,K):
    l,r,u,v=roots(p)
    ratio=r/l
    total=0
    M=N+1
    ratioK=ratio**K
    for d in range(1,M//K+1):
        h,s=divmod(M,d)
        for xlo,xhi,H in ((0,s,h),(s+1,d-1,h-1)):
            if xlo>xhi or H<K:
                continue
            ratioH=ratio**(H+1)
            base=l**d
            low,high=base**K,base**(H+1)
            for e in (0,1):
                P=high_polynomial(p,l,r,u,v,d,xlo,xhi,e)
                b,bk,bh=base,low,high
                for c in P:
                    total+=c*(bk-bh)/(1-b)
                    b,bk,bh=b*ratio,bk*ratioK,bh*ratioH
    if isinstance(total,Quad):
        assert total.y==0,("non-rational final result",total)
        total=total.x
    return total


def choose_split(M):
    lo,hi=0,max(2,M)
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**3>=M*M:
            hi=mid
        else:
            lo=mid
    return max(2,hi)


def second(p,N,K=None):
    if N<0:
        return F(0)
    assert 0<p<1
    K=choose_split(N+1) if K is None else K
    assert K>=2
    return mean(p,N)+2*(low_pairs(p,N,K)+high_pairs(p,N,K))


def literal_pair(p,n,m,a):
    d=m-n
    k,x=divmod(m+1,d)
    y=d-x
    return a[2*k+2]**(x//2)*a[2*k]**(y//2)*((1-p)*a[k])**(x%2)*((1-p)*a[k-1])**(y%2)


def eval_poly(P,t):
    v=0
    for c in reversed(P):
        v=v*t+c
    return v


def regression():
    densities=(F(1,2),F(1,3),F(2,5),F(4,5),F(2,3),F(4,13))
    pairs=graphs=brutes=split_checks=poly_checks=inequalities=0
    for p in densities:
        q=1-p
        l,r,u,v=roots(p)
        a=paths(p,244)
        for k in range(1,51):
            assert a[2*k]**2>a[2*k-2]*a[2*k+2]
            assert a[2*k]**(k+1)>a[2*k+2]**k
            assert q*q*a[k-1]**2<a[2*k]
            inequalities+=3
            if k>=2:
                R=a[k]/a[k-2]
                R1,R2=a[2*k]/a[2*k-2],a[2*k+2]/a[2*k]
                assert (R-R1)*(R-R2)>0
                inequalities+=1
        for d in range(1,11):
            for lo,hi in ((0,d-1),(0,d//2),(d//2,d-1)):
                for e in (0,1):
                    P=high_polynomial(p,l,r,u,v,d,lo,hi,e)
                    for k in (2,3,7):
                        direct=sum((a[2*k+2]**(x//2)*a[2*k]**((d-x)//2)*
                                    (q*a[k])**(x%2)*(q*a[k-1])**((d-x)%2)
                                    for x in range(lo,hi+1) if x%2==e),F(0))
                        assert eval_poly(P,(r/l)**k)*l**(d*k)==direct
                        poly_checks+=1
        S=F(0)
        for N in range(42):
            for n in range(N):
                z=literal_pair(p,n,N,a)
                assert z==pair_graph(p,n,N)
                S+=z
                pairs+=1
            expected=mean(p,N)+2*S
            assert second(p,N)==expected
            graphs+=1
            if N<10:
                assert expected==brute_second(p,N)
                brutes+=1
            if N in (0,1,2,3,8,15,23,41):
                for K in (2,3,5,N+2):
                    assert second(p,N,K)==expected
                    split_checks+=1
        for N in (59,83,120):
            assert second(p,N)==old_second(p,N)
            split_checks+=1
    print("PASS:",pairs,"literal pair graphs;",graphs,"finite moments;",
          brutes,"subset enumerations;",split_checks,"split/old-sum replays;",
          poly_checks,"high-block polynomial checks;",inequalities,"strict scalar inequalities")


if __name__=="__main__":
    regression()
