#!/usr/bin/env python3
"""Exact rational certificate for uniform Hermite-band signs.

No numerical evaluation of Hermite roots enters the certificate. Floating logs
only select an event from a rational grid. All accepted inequalities and all
Bernstein subdivisions are checked with integers/Fraction.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial, isqrt, log, prod

R0, R1, K = 15, 63, 128

@lru_cache(None)
def C(r,d):
    n=r+d
    return Q(sum((-1)**i*comb(r,i)*(r-i)**n for i in range(r+1)),factorial(n))

@lru_cache(None)
def D(s,k):
    a=1
    for j in range(k): a*=2*s-2*j-1
    return a

@lru_cache(None)
def partitions(n,m=None):
    if n==0: return ((),)
    if m is None: m=n
    return tuple((l,)+p for l in range(min(m,n),0,-1) for p in partitions(n-l,l))

@lru_cache(None)
def small_shapes(k):
    out=[]
    for lam in partitions(k):
        cells=tuple((i,j) for i,l in enumerate(lam) for j in range(l))
        hook=prod(lam[i]-j+sum(j<lam[h] for h in range(i+1,len(lam))) for i,j in cells)
        f=Q(factorial(k),hook)
        assert f.denominator==1
        out.append((len(lam),cells,hook,f))
    return out

@lru_cache(None)
def inv(r,s,k):
    basic=Q(r**k,D(s,k))
    if r>=22: return basic
    if k<=12:
        val=Q(0)
        for l,cells,hook,f in small_shapes(k):
            if l<=r:
                schur=Q(prod(r+j-i for i,j in cells),hook)
                assert schur.denominator==1
                val+=f*schur/prod(2*s+2*i-2*j-1 for i,j in cells)
        assert val<=basic
        return val
    # RSK union bound on words with longest weakly increasing subsequence l.
    val=sum(Q(min(r**k,comb(k,l)*comb(r+l-1,l)*r**(k-l)),
              D(s,l)*(2*s+3-2*min(l,k-l))**(k-l)) for l in range(1,k+1))
    return min(basic,val)

def direct(r,k,e):
    d=2*k+e; s=k+e
    return sum(inv(r,s,j)*C(r,d-2*j)/(2**j*factorial(j))
               for j in range(1,k+1,2)) < C(r,d)

@lru_cache(None)
def prob(r,a):
    y=(1-a)*r
    return sum((-1)**j*comb(r,j)*(y-j)**r for j in range(int(y)+1))/factorial(r)

@lru_cache(None)
def opts(r):
    o=[]
    for i in range(50,99):
        a=Q(i,100); p=prob(r,a)
        assert p>0
        for j in range(11,51):
            b=Q(j,10); eta=4*b/(a*a*r)
            if eta>=1: continue
            q=p*(1-1/b)
            # These scores choose candidates only. Their accuracy is irrelevant
            # to soundness of the subsequent exact inequality.
            lq=log(q.numerator)-log(q.denominator)
            lm=log(a.numerator*r)-log(a.denominator)+(log((1-eta).numerator)-log((1-eta).denominator))/8
            o.append((lq,lm,a,b,q,eta))
    return o

def allowed(r,k,e):
    d=2*k+e; s=k+e
    _,_,a,b,p,eta=max(opts(r),key=lambda q:q[0]+d*q[1])
    # Let B bound the negative part of the polynomial P_{k,e} on [0,4(d-1)].
    # The strict condition is (r^(k+e) B/D)^8 < p^8 (a*r)^(8d)(1-eta)^d.
    power=(p*(a*r)**d/(r**e*inv(r,s,k)))**8*(1-eta)**d
    # Largest nonnegative integer strictly below the eighth root.
    bmax=isqrt(isqrt(isqrt((power.numerator-1)//power.denominator)))
    assert Q(bmax**8)<power
    return bmax,(a,b)

def poly(k,e):
    d=2*k+e
    return [(-1)**(k-j)*factorial(d)//(2**(k-j)*factorial(k-j)*factorial(2*j+e)) for j in range(k+1)]

def bernstein(k,e,B):
    d=2*k+e; L=4*(d-1); scale=factorial(k); p=poly(k,e)
    t=[p[j]*L**j*(scale//comb(k,j)) for j in range(k+1)]
    coeff=[sum(t[j]*comb(i,j) for j in range(i+1)) for i in range(k+1)]
    stack=[(coeff,scale,0)]; n=0; depth=0
    while stack:
        v,sc,lev=stack.pop(); n+=1; depth=max(depth,lev)
        if min(v)>=-B*sc: continue
        assert min(v[0],v[-1])>=-B*sc,(k,e,B,'endpoint fails')
        assert lev<30,(k,e,B,'subdivision limit')
        a=[0]*(k+1); b=[0]*(k+1); tmp=v[:]
        a[0]=tmp[0]<<k; b[k]=tmp[-1]<<k
        for i in range(1,k+1):
            tmp=[tmp[j]+tmp[j+1] for j in range(len(tmp)-1)]
            a[i]=tmp[0]<<(k-i); b[k-i]=tmp[-1]<<(k-i)
        stack.append((a,sc<<k,lev+1)); stack.append((b,sc<<k,lev+1))
    return n,depth

def tail(r):
    a=Q(9,10) if r<22 else Q(4,5); b=Q(6,5) if r<22 else Q(3,2); eta=4*b/(a*a*r); p=prob(r,a)*(1-1/b)
    base=(Q(33,4)/(a*a*r))**8/(1-eta)**2
    assert 0<base<1
    assert base**K < (p*a)**8*(1-eta)

def highrank():
    # For r>=64, a=1/2,b=2: p>=1/4, eta<=1/2.
    # For k>=4 the negative/positive ratio is <=4*(27/40)^k,
    # even after the odd-degree factor 2*2^(1/8)/(2k+1)<=1.
    assert 4*Q(27,40)**4<1
    assert 16*Q(27,40)**8<1
    for k in range(1,8):
        for e in range(2):
            d=2*k+e; s=k+e
            assert sum(Q(factorial(d),128**j*factorial(d-2*j)*factorial(j)*D(s,j)) for j in range(1,k+1,2))<1
    # For k=1,2,3 direct Jensen estimate, monotone in r,s.
    for k in range(1,4):
        for e in range(2):
            d=2*k+e; s=k+e
            ans=sum(Q(2**j*factorial(d),64**j*factorial(d-2*j)*factorial(j)*D(s,j))
                    for j in range(1,k+1,2))
            assert ans<1,(k,e,ans)

def main():
    highrank()
    count=[0,0,0]; targets={}; selected={}
    for r in range(R0,R1+1):
        tail(r)
        for k in range(1,K):
            for e in range(2):
                if direct(r,k,e): count[0]+=1; continue
                B,ab=allowed(r,k,e)
                if B >= (3*(2*k+e-1))**k:
                    count[1]+=1; continue
                count[2]+=1
                if (k,e) not in targets or B<targets[k,e]:
                    targets[k,e]=B; selected[k,e]=(r,ab)
    nodes=0;depth=0
    for (k,e),B in sorted(targets.items()):
        n,l=bernstein(k,e,B);nodes+=n;depth=max(depth,l)
        print('BERNSTEIN',k,e,selected[k,e],n,l,flush=True)
    print('PASS: ranks',R0,'through',R1,'k<K',K,'direct/chord/Bernstein cases',count,
          'distinct Bernstein polynomials',len(targets),'interval nodes',nodes,'max depth',depth)

if __name__=='__main__':main()
