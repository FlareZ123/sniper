"""Exact rational finite self-fringe second moment in one composite modulus.

Adapt the polynomial blocks of finite_moment_fast93.py. New: division-free
low triangles and geometric sums, unit-safe quadratic algebra, single-modulus
integer reconstruction. No CRT, prime search, or real numerical roots.
"""
from dataclasses import dataclass
from fractions import Fraction
from math import factorial, gcd
import random

@dataclass(frozen=True)
class Q:
    x: int
    y: int
    D: int
    m: int

    def coerce(self, v):
        if isinstance(v,Q):
            assert (v.D,v.m)==(self.D,self.m)
            return v
        assert isinstance(v,int)
        return Q(v%self.m,0,self.D,self.m)

    def __add__(self,v):
        v=self.coerce(v)
        return Q((self.x+v.x)%self.m,(self.y+v.y)%self.m,self.D,self.m)
    __radd__=__add__

    def __neg__(self):
        return Q(-self.x%self.m,-self.y%self.m,self.D,self.m)

    def __sub__(self,v): return self+(-self.coerce(v))
    def __rsub__(self,v): return self.coerce(v)-self

    def __mul__(self,v):
        v=self.coerce(v)
        return Q((self.x*v.x+self.D*self.y*v.y)%self.m,
                 (self.x*v.y+self.y*v.x)%self.m,self.D,self.m)
    __rmul__=__mul__

    def inv(self):
        z=pow((self.x*self.x-self.D*self.y*self.y)%self.m,-1,self.m)
        return Q(self.x*z%self.m,-self.y*z%self.m,self.D,self.m)

    def __truediv__(self,v): return self*self.coerce(v).inv()
    def __rtruediv__(self,v): return self.coerce(v)*self.inv()

    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        a=self.coerce(1); b=self
        while n:
            if n&1: a=a*b
            n>>=1
            if n: b=b*b
        return a

    def __eq__(self,v):
        if not isinstance(v,(int,Q)): return NotImplemented
        v=self.coerce(v)
        return (self.x,self.y)==(v.x,v.y)

def mulmat(A,B):
    n=len(A)
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(n))
                       for j in range(n)) for i in range(n))

def matvec(A,v):
    return tuple(sum(a*b for a,b in zip(row,v)) for row in A)

def matpow(A,n):
    t=len(A)
    B=tuple(tuple(int(i==j) for j in range(t)) for i in range(t))
    while n:
        if n&1: B=mulmat(A,B)
        n>>=1
        if n: A=mulmat(A,A)
    return B

def applypow(A,n,v):
    while n:
        if n&1: v=matvec(A,v)
        n>>=1
        if n: A=mulmat(A,A)
    return v

def power_geom(b,n):
    """Return (b^n, 1+...+b^(n-1)); valid over any commutative ring."""
    assert n>=0
    if n==0: return b.coerce(1),b.coerce(0)
    p,s=power_geom(b,n//2)
    s=s+p*s
    p=p*p
    if n&1: s,p=s+p,p*b
    return p,s

def geom(b,n): return power_geom(b,n)[1]

def triangle(U,V,k,M):
    """Sum U^i V^j for (k+1)i+kj<=M, division-free O(log(M+2))."""
    if M<0: return U.coerce(0)
    L,H=M//(k+1),M//k
    # F_s=U^s+V F_(s-1); sum F_0..F_L.
    P=((U,0,0),(U,V,0),(U,V,1))
    out=applypow(P,L,(1,1,1))[2]
    D=H-L
    if D:
        # Reverse s=H-r, t=M-ks=t0+kr.
        # s-t=e0+(k+1)(D-1-r). Weighted convolution, no V^-1.
        t0=M-k*H
        e0=(k+1)*(L+1)-M
        assert t0>=0 and e0>0
        C=((U,0),(U,V))
        u0,f0=applypow(C,t0,(1,1))
        J=matpow(C,k)
        W=V**(k+1)
        P=((J[0][0],J[0][1],0),(J[1][0],J[1][1],0),(0,1,W))
        acc=applypow(P,D,(u0,f0,0))[2]
        out+=V**e0*acc
    return U.coerce(out)

def choose_split(M):
    lo,hi=0,max(2,M)
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**3>=M*M: hi=mid
        else: lo=mid
    return max(2,hi)

def low_pairs(p,N,K):
    q=1-p; M=N+1
    maxk=min(K-1,M)
    a=[p.coerce(1),p.coerce(1)]
    for j in range(2,2*maxk+3):
        a.append(q*a[-1]+p*q*a[-2])
    out=p.coerce(0)
    for k in range(1,maxk+1):
        U,V=a[2*k+2],a[2*k]
        for e in (0,1):
            for f in (0,1):
                i=int(k==1 and e==0); j=1-f
                h=(k+1)*(2*i+e)+k*(2*j+f)
                out+=(q*a[k])**e*(q*a[k-1])**f*U**i*V**j*triangle(U,V,k,(M-h)//2)
    return out

def inverse_table(n,m):
    """All scalar indices are units; batch inversion over a composite ring."""
    pref=[1]
    for j in range(1,n+1): pref.append(pref[-1]*j%m)
    z=pow(pref[-1],-1,m)
    out=[0]*(n+1)
    for j in range(n,0,-1):
        out[j]=z*pref[j-1]%m
        z=z*j%m
    return out

def power_product(A,B,e,f,invs):
    a0,a1=A; b0,b1=B
    c0,c1,c2=a0*b0,a0*b1+a1*b0,a1*b1
    d0=e*a1*b0+f*b1*a0
    d1=(e+f)*a1*b1
    ic0=c0.inv()
    out=[a0**e*b0**f]
    prev=0
    for j in range(e+f):
        cur=out[-1]
        out.append(((d0-c1*j)*cur+(d1-c2*(j-1))*prev)*ic0*invs[j+1])
        prev=cur
    return out

def multiply_linear(P,a,b):
    out=[0]*(len(P)+1)
    for j,c in enumerate(P):
        out[j]+=a*c; out[j+1]+=b*c
    return out

def high_polynomial(p,l,r,u,v,d,xlo,xhi,e,invs):
    f=(d-e)%2
    lo=(xlo+((e-xlo)%2)-e)//2
    hi=(xhi-((xhi-e)%2)-e)//2
    if lo>hi: return []
    m=(d-e-f)//2
    assert 0<=lo<=hi<=m and 0<=xlo<=xhi<d
    A=(u*l*l,v*r*r); B=(u,v)
    X=power_product(A,B,lo,m-lo+1,invs)
    Y=power_product(A,B,hi+1,m-hi,invs)
    den0,den1=B[0]-A[0],B[1]-A[1]
    iden0=den0.inv()
    even=[]; prev=0
    for j in range(m+1):
        cur=(X[j]-Y[j]-den1*prev)*iden0
        even.append(cur); prev=cur
    assert X[m+1]-Y[m+1]==den1*even[-1]
    P=[0]*(2*m+1); P[::2]=even
    if e: P=multiply_linear(P,u,v)
    if f: P=multiply_linear(P,u/l,v/r)
    return [c*(1-p)**(e+f) for c in P]

def high_pairs(p,N,K):
    q=1-p; M=N+1
    s=Q(0,1,p.D,p.m)
    l,r=(q+s)/2,(q-s)/2
    u,v=(1-r)/(l-r),(l-1)/(l-r)
    assert l+r==q and l*r==-p*q and u+v==1 and u*l+v*r==1
    ratio=r/l; ratioK=ratio**K
    total=p.coerce(0)
    invs=inverse_table(M//K+2,p.m)
    for d in range(1,M//K+1):
        h,s0=divmod(M,d)
        base=l**d; start=base**K
        for xlo,xhi,H in ((0,s0,h),(s0+1,d-1,h-1)):
            if xlo>xhi or H<K: continue
            for e in (0,1):
                P=high_polynomial(p,l,r,u,v,d,xlo,xhi,e,invs)
                b,bk=base,start
                for c in P:
                    total+=c*bk*geom(b,H-K+1)
                    b,bk=b*ratio,bk*ratioK
    assert total.y==0,("non-scalar high sum",total)
    return total

def forbidden(A,B):
    S=A+B
    return 2*A*B*S*(B+4*A)*(S*S+B*B)

def scaled_mod_moment(N,A,B,m,K=None):
    """Return S^(N+1)*E[Y_N^2] modulo m.

    Precondition gcd(m, forbidden(A,B)*(N+3)!)=1.
    All divisions below are by proved units; triangular and geometric sums
    do not divide by U,V,U-V, or 1 minus a geometric base.
    """
    assert N>=0 and A>0 and B>0 and gcd(A,B)==1 and m>1
    S=A+B; M=N+1
    assert gcd(m,forbidden(A,B))==1
    p0=A*pow(S,-1,m)%m; q0=(1-p0)%m
    p=Q(p0,0,(q0*q0+4*p0*q0)%m,m)
    K=choose_split(M) if K is None else K
    assert K>=2
    t=1-p*p
    mean=(1-p)*geom(t,N//2+1)+t*geom(t,(N+1)//2)
    z=mean+2*(low_pairs(p,N,K)+high_pairs(p,N,K))
    assert z.y==0
    return z.x*pow(S,M,m)%m

def safe_modulus(N,A,B):
    M=N+1; S=A+B
    bound=M*M*S**M
    base=1+forbidden(A,B)*factorial(M+2)
    d=base.bit_length()-1
    m=base**((bound.bit_length()+d-1)//d)
    assert m>bound
    return m

def exact(N,A,B,K=None):
    """Exact Fraction for rational p=A/(A+B), gcd(A,B)=1."""
    m=safe_modulus(N,A,B)
    x=scaled_mod_moment(N,A,B,m,K)
    return Fraction(x,(A+B)**(N+1))

def integer_reference(N,A,B):
    """Independent literal pair sum with integer path weights."""
    M=N+1; S=A+B
    V=[1,S]
    for j in range(2,2*M+3):
        V.append(B*V[-1]+A*B*V[-2])
    sp=[1]
    for _ in range(M): sp.append(sp[-1]*S)
    t=S*S-A*A
    out=0
    for m in range(M):
        single=B*t**(m//2) if m%2==0 else t**((m+1)//2)
        out+=single*sp[M-m-1]
        for n in range(m):
            d=m-n; k,x=divmod(m+1,d); y=d-x
            pair=V[2*k+2]**(x//2)*(B*V[k])**(x%2)*V[2*k]**(y//2)*(B*V[k-1])**(y%2)
            out+=2*pair*sp[M-m-1]
    return out

def brute(N,A,B):
    M=N+1; out=0
    for mask in range(1<<M):
        xs=[i for i in range(M) if mask>>i&1]
        sums={x+y for x in xs for y in xs if x+y<M}
        out+=(M-len(sums))**2*A**len(xs)*B**(M-len(xs))
    return out

def regression():
    tri=geom_count=exact_count=brutes=split=custom=0
    rng=random.Random(43)
    for modulus in (4,6,8,9,10,12):
        def el(x): return Q(x%modulus,0,0,modulus)
        # Includes zero weights, equal weights and nonunits.
        for U in range(modulus):
            for V in range(modulus):
                for k in (1,2,4):
                    for M in (-1,0,1,3,7,13):
                        ref=sum(U**i*V**j for i in range(M//(k+1)+1)
                                for j in range((M-(k+1)*i)//k+1))%modulus if M>=0 else 0
                        assert triangle(el(U),el(V),k,M)==ref
                        tri+=1
        for b in range(modulus):
            for n in range(25):
                p,g=power_geom(el(b),n)
                assert p==pow(b,n,modulus) and g==sum(b**j for j in range(n))%modulus
                geom_count+=1
    for A,B in ((1,1),(1,2),(2,3),(4,1),(2,1),(4,9),(3,7)):
        S=A+B
        for N in list(range(20))+[31,47,83]:
            ref=integer_reference(N,A,B)
            assert exact(N,A,B)==Fraction(ref,S**(N+1))
            exact_count+=1
            if N<=8:
                assert ref==brute(N,A,B); brutes+=1
            if N in (0,1,3,7,15,19):
                for K in (2,3,N+2):
                    assert exact(N,A,B,K)==Fraction(ref,S**(N+1))
                    split+=1
            if N<20:
                # A non-field modulus with all denominator constants units.
                m=101**2*103
                assert gcd(m,forbidden(A,B)*factorial(N+3))==1
                assert scaled_mod_moment(N,A,B,m,2)==ref%m
                custom+=1
    # p=1/3, lambda*rho=-2/9 == 1 mod 11: 1-w is a nonunit.
    # The high geometric sum must not divide by it.
    assert scaled_mod_moment(7,1,2,11**2,2)==integer_reference(7,1,2)%121
    custom+=1
    for _ in range(20):
        A=rng.randrange(1,40); B=rng.randrange(1,40)
        g=gcd(A,B); A//=g; B//=g
        N=rng.randrange(1,35)
        assert exact(N,A,B)==Fraction(integer_reference(N,A,B),(A+B)**(N+1))
        exact_count+=1
    print(f"PASS: {tri} composite-ring triangles, {geom_count} geometric sums, "
          f"{exact_count} exact moments, {brutes} literal subset checks, "
          f"{split} split checks, {custom} custom composite-modulus checks")

if __name__=="__main__": regression()
