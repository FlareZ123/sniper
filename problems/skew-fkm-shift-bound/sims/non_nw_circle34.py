#!/usr/bin/env python3
"""Independent exact diagnostics for A34's compact non-NW determinant.
Gaussian rationals throughout. This is diagnostic evidence, not the proof
of the uniform circle estimate or the eventual sharp-cap theorem.
"""
from fractions import Fraction as F
from dataclasses import dataclass
from math import comb, factorial, prod
import argparse

@dataclass(frozen=True)
class G:
    re: F = F(0)
    im: F = F(0)
    def __post_init__(self):
        object.__setattr__(self, "re", F(self.re))
        object.__setattr__(self, "im", F(self.im))
    @staticmethod
    def of(x):
        return x if isinstance(x,G) else G(x)
    def __add__(self, y):
        y=G.of(y); return G(self.re+y.re,self.im+y.im)
    __radd__=__add__
    def __neg__(self): return G(-self.re,-self.im)
    def __sub__(self,y): return self+-G.of(y)
    def __rsub__(self,y): return G.of(y)+-self
    def __mul__(self,y):
        y=G.of(y)
        return G(self.re*y.re-self.im*y.im,self.re*y.im+self.im*y.re)
    __rmul__=__mul__
    def abs2(self): return self.re*self.re+self.im*self.im
    def __truediv__(self,y):
        y=G.of(y); v=y.abs2(); assert v
        return G((self.re*y.re+self.im*y.im)/v,(self.im*y.re-self.re*y.im)/v)
    def __rtruediv__(self,y): return G.of(y)/self
    def __bool__(self): return bool(self.re or self.im)

ONE=G(1); ZERO=G()
CIRCLE=[G(F(1,2)),G(F(-1,2)),G(0,F(1,2)),G(F(3,10),F(4,10)),G(F(-3,10),F(4,10))]
assert all(z.abs2()==F(1,4) for z in CIRCLE)

def B(z,k):
    if k<0: return ZERO
    z=G.of(z)
    v=ONE
    for j in range(k):
        v=v*(z-j)/(j+1)
    return v

def fs(z,n):
    out=[ONE]
    for j in range(n):
        out.append(out[-1]*(z+j)/(j+1))
    return out

def det(mat):
    a=[list(row) for row in mat]
    n=len(a); v=ONE
    for j in range(n):
        p=next((i for i in range(j,n) if a[i][j]),None)
        if p is None: return ZERO
        if p!=j:
            a[p],a[j]=a[j],a[p]; v=-v
        x=a[j][j]; v=v*x
        for i in range(j+1,n):
            if a[i][j]:
                q=a[i][j]/x
                for k in range(j+1,n):
                    a[i][k]=a[i][k]-q*a[j][k]
                a[i][j]=ZERO
    return v

def omega(lam,mu,z):
    return det([[B(z-1+a-b,a-b-i+j) for j,b in enumerate(mu)]
                for i,a in enumerate(lam)])

def compositions(n):
    if not n:
        yield (); return
    for a in range(1,n+1):
        for rest in compositions(n-a):
            yield (a,)+rest

def cores(m):
    """Independently enumerate row lengths and allowed inner differences."""
    from itertools import product
    for lengths in compositions(m):
        l=len(lengths)
        ranges=[range(max(0,lengths[i+1]-lengths[i]),lengths[i+1])
                for i in range(l-1)]
        for ds in product(*ranges):
            beta=[0]*l
            for i in range(l-2,-1,-1): beta[i]=beta[i+1]+ds[i]
            alpha=[a+b for a,b in zip(lengths,beta)]
            for e in range(sum(x>0 for x in beta),l):
                inner=[b+1 if i<e else 0 for i,b in enumerate(beta)]
                for u in range(max(1,inner[0]),alpha[0]+1):
                    yield tuple(alpha),tuple(beta),e,u

def shape(c,r,s):
    alpha,beta,e,u=c
    l=len(alpha)
    tail=s-(l-e)
    assert tail>=0
    lam=(r+u,)+tuple(a+1 for a in alpha)+(1,)*tail
    mu=(u,)+tuple(b+1 if i<e else 0 for i,b in enumerate(beta))+(0,)*tail
    assert all(lam[i]>=lam[i+1] and mu[i]>=mu[i+1] and lam[i+1]>mu[i]
               for i in range(len(lam)-1))
    assert all(a>b for a,b in zip(lam,mu))
    return lam,mu

def params(lam,mu):
    r=lam[0]-mu[0]
    s=sum(x==0 for x in mu)
    m=sum(lam)-sum(mu)-r-s
    p=max(i+1 for i in range(1,len(lam)) if lam[i]>max(1,mu[i]))
    T=len(lam)-p
    assert p>=2 and mu[p-1]==0 and all(x==1 for x in lam[p:]) and all(x==0 for x in mu[p:])
    tau=(tuple(x-1 for x in lam[1:p]),tuple(max(0,x-1) for x in mu[1:p]))
    assert sum(tau[0])-sum(tau[1])==m
    return r,s,m,p,T,tau

def reduced(lam,mu,z,check_both=False):
    """Return exact Omega/(F_r F_s), core determinant and top cross entry."""
    r,s,m,p,T,tau=params(lam,mu)
    vals=fs(z,max(r,s,T+max(lam[i]-i+p-1 for i in range(1,p))))
    def entry(i,j): # 0-based
        a,b=lam[i],mu[j]
        return B(z-1+a-b,a-b-i+j)
    mat=[]; lim=[]
    for i in range(p):
        row=[entry(i,j) for j in range(p-1)]
        a=lam[i]; d=a-i+p-1
        if i==0:
            # Long top-right entry: use the original truncated sum.
            b=B(z-1+a,d); w=ZERO
            for j in range(T+1):
                w=w+((-1)**j)*b*vals[T-j]
                b=b*(z-1+a-d-j)/(d+j+1)
            row=[v/vals[r] for v in row]+[w/(vals[r]*vals[s])]
            lrow=[ONE]+[ZERO]*(p-1)
            cross=row[-1]
        else:
            # Exact Vandermonde complement, involving only bounded core indices.
            w=sum(((-1)**(h+1))*B(z-1+a,d-h)*vals[T+h] for h in range(1,d+1))
            if check_both:
                direct=sum(((-1)**j)*B(z-1+a,d+j)*vals[T-j] for j in range(T+1))
                assert w==direct
            row=row+[w/vals[s]]
            lrow=row[:-1]+[B(z-2+a,d-1)]
            assert sum(((-1)**(h+1))*B(z-1+a,d-h) for h in range(1,d+1))==lrow[-1]
        mat.append(row); lim.append(lrow)
    actual=det(mat)
    limit=det(lim)
    assert limit==omega(*tau,z)
    return actual,limit,cross

def radix(n,K,g):
    assert n>=0 and K>=1 and g>=1
    if K==1:
        if n: yield n,[1]*g
        return
    q,n=divmod(n,K**g)
    if q: yield q,[K]*g
    for j in range(g):
        n,d=divmod(n,K)
        if d: yield 1,[K]*j+[d]+[1]*(g-j-1)
    assert n==0

def residue_words(lam,mu):
    r,s,m,p,T,tau=params(lam,mu); S=min(r,s); R=max(r,s)
    u=mu[0]; e=len(lam)-1-s; b=u+e; d=m-b; N=r+s+m
    K=R-1+int(r==s and b%2==0)
    assert K>=1
    er_l=[x-1 for x in lam[1:]]; er_m=list(mu[:-1])
    while er_l and er_l[-1]==er_m[-1]==0:
        er_l.pop(); er_m.pop()
    assert sum(er_l)-sum(er_m)==d>=0
    P=factorial(N)//factorial(r+s+b)
    D=prod(r+i for i in range(1,u))*prod(s+i for i in range(1,e+1))
    out=[]
    for k in range(S):
        o=omega(er_l,er_m,G(1-k))
        assert not o.im and o.re.denominator==1
        H=P*D*r*s*comb(r-1,k)*comb(s-1,k)*int(o.re)
        if k==0:
            w=[(q,x) for q,x in radix(H,K,m+1)]
        elif b%2:
            w=[(q,[k-a for a in x]) for q,x in radix(abs(H),k,m+1)]
        else:
            w=[(q,[k-a for a in x]+[k+1]) for q,x in radix(abs(H),k,m)]
        assert all(len(xs)==m+1 and min(xs)>=0 and max(xs)<=K for _,xs in w)
        assert sum(q*prod(x-k for x in xs) for q,xs in w)==H
        out.extend((k,q,xs) for q,xs in w)
    return out

def transported(words,z):
    return sum((q*prod((z+x for x in xs),start=ONE)/(z+k) for k,q,xs in words),ZERO)

def mulpoly(a,b):
    out=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def interpolate(vals):
    m=len(vals)-1; out=[F(0)]*(m+1)
    for i,v in enumerate(vals,1):
        p=[F(1)]; d=1
        for j in range(1,m+2):
            if i!=j:
                p=mulpoly(p,[-j,1]); d*=i-j
        for j,x in enumerate(p): out[j]+=x*v/d
    return out

def evalpoly(a,z):
    v=ZERO
    for x in reversed(a): v=v*z+x
    return v

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-core",type=int,default=4)
    args=parser.parse_args()
    small=long=polys=transport_checks=binom_checks=0
    for a in range(1,30):
        for k in range(0,40):
            for z in CIRCLE:
                assert B(z-1+a,k).abs2()<=2**(2*a)
                binom_checks+=1
    for m in range(1,args.max_core+1):
        cs=list(cores(m))
        print("core",m,"geometries",len(cs),flush=True)
        for c in cs:
            for r,s in [(m+2,m+2),(m+3,m+1),(2*m+4,m+2)]:
                lam,mu=shape(c,r,s)
                for z in CIRCLE:
                    q,core,cross=reduced(lam,mu,z,True)
                    f=fs(z,max(r,s))
                    assert q==omega(lam,mu,z)/(f[r]*f[s])
                    small+=1
            S=16*m+8
            Dm=(2**(14+5*m))*m*m
            Em=(2**(15+6*m))*m*m
            for r,s in [(S,S),(2*S+1,S)]:
                lam,mu=shape(c,r,s)
                C=factorial(r+s+m)//(factorial(r)*factorial(s))
                words=residue_words(lam,mu)
                for z in CIRCLE:
                    q,core,cross=reduced(lam,mu,z)
                    assert cross.abs2()<=F(8192,r)**2
                    assert (q-core).abs2()<=F(Dm,S)**2
                    assert (transported(words,z)/C).abs2()<=F(64*(m+2)*2**m,S)**2
                    long+=1
                if r==s:
                    vals=[]; corevals=[]
                    for t in range(1,m+2):
                        z=G(t); q,core,_=reduced(lam,mu,z)
                        f=C*q-transported(words,z)
                        assert not f.im and not core.im
                        vals.append(f.re); corevals.append(core.re)
                    coeff=interpolate(vals); corecoeff=interpolate(corevals)
                    assert all(x.denominator==1 for x in coeff)
                    assert all(abs(x/C-y)<=F(Em,S) for x,y in zip(coeff,corecoeff))
                    for z in CIRCLE:
                        q,core,_=reduced(lam,mu,z)
                        assert evalpoly(coeff,z)==C*q-transported(words,z)
                        transport_checks+=1
                    polys+=1
        # The sharpened Lagrange bound is strictly smaller for every m>=1.
        old=100*(m+1)**(m+3)*factorial(m+2)
        lag=100*(m+1)**(m+3)*(m+2)*2**(m-1)
        assert lag<old
    print("PASS",small,"literal full determinants;",long,"long-arm circle bounds;",
          polys,"integer residual polynomials;",transport_checks,"exact complex polynomial matches;",
          binom_checks,"binomial modulus diagnostics",flush=True)

if __name__=="__main__": main()
