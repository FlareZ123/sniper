#!/usr/bin/env python3
"""Exact minimal packed-support coefficient and all-m integer-root certificate."""
from math import comb, gcd, isqrt
from functools import lru_cache
from collections import Counter
from itertools import combinations
import sys


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0


@lru_cache(None)
def prefix(a,r,E):
    # Fixed non-A projection length r, E equal interior gaps; ends in A.
    p=[0]*(a+r)
    for t in range(1,min(a,r+1)+1):
        c=C(a-1,t-1)
        for f in range(max(0,t-1-(r-E)),min(E,t-1)+1):
            p[a-t+E-f]+=c*C(E,f)*C(r-E,t-1-f)
    return tuple(p)


def J(a,b,h):
    s=a+b; u=[0]*a+[1]*h+[0]*b; n=len(u); L=2*s+h
    Cpre=[0];Epre=[0]
    for i,c in enumerate(u):
        Cpre.append(Cpre[-1]+c)
        Epre.append(Epre[-1]+(i>0 and u[i-1]==c))
    def eq(l,r):return Epre[r]-Epre[l+1] if r>l else 0
    out=[0]*L
    for l in range(n):
        p=prefix(a,l,eq(0,l))
        for r in range(l+1,n+1):
            cc=Cpre[r]-Cpre[l];bb=r-l-cc
            if max(cc,bb)<h:continue
            q=prefix(b,n-r,eq(r,n));mid=eq(l,r)
            for i,x in enumerate(p):
                if x:
                    for j,y in enumerate(q):
                        if y:out[mid+i+j]+=x*y
    return out


def literal_J(a,b,h):
    s=a+b;u=[1]*a+[2]*h+[1]*b;L=2*s+h;out=[0]*L
    for pos in combinations(range(L),s):
        w=[0]*L;it=iter(u);p=set(pos)
        for i in range(L):
            if i not in p:w[i]=next(it)
        mid=w[pos[a-1]+1:pos[a]]
        if max(mid.count(1),mid.count(2))>=h:
            out[sum(x==y for x,y in zip(w,w[1:]))]+=1
    return out


def H(a,b,h):
    s=a+b
    return C(2*s,s)-sum(C(2*a-i-1,a-1)*(C(2*b+i,b)-C(2*b,b))+
                          C(2*b-i-1,b-1)*(C(2*a+i,a)-C(2*a,a))
                          for i in range(1,h))


def coeff(ds,m):
    L=len(ds)
    return sum(c*C(L+m-r,L) for r,c in enumerate(ds) if c and r<=m)


def first_sign(ds):
    return next((1 if x>0 else -1 for x in ds if x),0)


def roots_one_change(ds,m0):
    sign=first_sign(ds);assert sign
    d=[x*sign for x in ds]
    nonzero=[x for x in d if x]
    changes=sum((x>0)!=(y>0) for x,y in zip(nonzero,nonzero[1:]))
    if changes>1:return None,None
    if changes==0 or sum(d)>=0:return [],0
    assert coeff(d,m0)>0
    lo,hi=m0,2*m0
    while coeff(d,hi)>0:lo,hi=hi,2*hi
    while hi-lo>1:
        m=(lo+hi)//2
        if coeff(d,m)>0:lo=m
        else:hi=m
    return ([hi] if coeff(d,hi)==0 else []),hi


def mul_linear(p,c):
    out=[0]*(len(p)+1)
    for i,a in enumerate(p):out[i]+=c*a;out[i+1]+=a
    return out


def residual(ds,h,s,primitive=False):
    D=2*s-6;L=2*s+h;R=[0]*(D+1)
    for j in range(D+1):
        c=ds[h+1+j]
        if not c:continue
        p=[c]
        for t in range(j):p=mul_linear(p,-t)
        for t in range(h+7,L-j+1):p=mul_linear(p,t)
        assert len(p)==D+1
        R=[x+y for x,y in zip(R,p)]
    assert R[0]
    if primitive:
        g=0
        for a in R:g=gcd(g,a)
        assert g>0
        R=[a//g for a in R]
    while len(R)>1 and R[-1]==0:R.pop()
    return R


def eval_poly(R,x,p=None):
    v=0
    for a in reversed(R):
        v=v*x+a
        if p:v%=p
    return v


def primes(limit):
    for p in range(2,limit):
        if all(p%d for d in range(2,isqrt(p)+1)):yield p


def fallback(ds,h,s):
    R=residual(ds,h,s,primitive=True)
    # A single prime with no residue root is an exact integer certificate.
    for p in primes(500):
        if all(eval_poly(R,x,p)!=0 for x in range(p)):
            return [],p
    # Always terminates by the integer root theorem. SymPy is optional
    # for efficiency; it gives all rational roots exactly over QQ.
    try:
        from sympy import Poly,Symbol
        P=Poly.from_list(R[::-1],Symbol('x'))
        roots=P.ground_roots()
        return sorted(int(r)+h+1 for r in roots if r.q==1 and r>=0),None
    except ImportError:
        C0=abs(R[0]);out=[]
        for d in range(1,isqrt(C0)+1):
            if C0%d==0:
                for x in set((d,C0//d)):
                    if eval_poly(R,x)==0:out.append(x+h+1)
        return sorted(out),None


def certificate(s0=4,smax=35):
    c=Counter();largest=0;worst=None;collisions=[];certs=[]
    for s in range(s0,smax+1):
        for h in range(2,s+1):
            js=[J(a,s-a,h) for a in range(1,s//2+1)]
            for i,j in enumerate(js,1):
                assert sum(j)==H(i,s-i,h)
                if s<=5:
                    assert j==literal_J(i,s-i,h);c['literal_core_polynomials']+=1
            for i,u in enumerate(js,1):
                for j,v in enumerate(js[i:],i+1):
                    ds=[x-y for x,y in zip(u,v)]
                    D=(j-i)*(s-i-j)
                    assert all(x==0 for x in ds[:h+1])
                    assert ds[h+1]==(4*D if h>=3 else -D)
                    assert all(x==0 for x in ds[-4:])
                    roots,bound=roots_one_change(ds,h+1)
                    c['comparisons']+=1
                    if roots is None:
                        roots,p=fallback(ds,h,s);certs.append((s,h,i,j,p));c['polynomial_cases']+=1
                        # Audit the residual factorization on three exact inputs.
                        R=residual(ds,h,s)
                        from math import prod,factorial
                        for x in (0,1,7):
                            m=h+1+x
                            assert eval_poly(R,x)*prod(m-u for u in range(-5,h+1))==factorial(2*s+h)*coeff(ds,m)
                    elif bound:
                        c['crossings']+=1
                        if bound>largest:largest=bound;worst=(s,h,i,j)
                    if roots:collisions.append((s,h,i,j,roots))
        print('s',s,'comparisons',c['comparisons'],'crossings',c['crossings'],'maxbound',largest,flush=True)
    print('CERTIFICATE',dict(c),'collisions',collisions,'polynomial_cases',certs,'maxbound',largest,worst)
    return collisions


if __name__=='__main__':
    s0=int(sys.argv[1]) if len(sys.argv)>1 else 4
    smax=int(sys.argv[2]) if len(sys.argv)>2 else 35
    assert not certificate(s0,smax)
