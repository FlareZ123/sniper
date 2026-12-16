#!/usr/bin/env python3
"""Exact bare-site renewal kernels and growing-defect coefficient checks.
Requires subtree_transfer121.py, cap_one_ode121.py, and SymPy (constant only).
All finite rank integrals are rational; no fit or numerical integration.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import comb, factorial
import argparse
from subtree_transfer121 import shapes, profile, kernel, direct
from cap_one_ode121 import coefficients


def rank_words(dims):
    """All global interleavings of internally ordered rank tuples."""
    n=sum(dims)
    def rec(k,rem,word):
        if k==len(dims)-1:
            for i in rem:word[i]=k
            yield tuple(word);return
        for selected in combinations(rem,dims[k]):
            sel=set(selected)
            for i in selected:word[i]=k
            yield from rec(k+1,tuple(i for i in rem if i not in sel),word)
    yield from rec(0,tuple(range(n)),[0]*n)

@lru_cache(None)
def by_dim(d):
    return tuple(w for w in shapes(d-1) if len(w)==3*d)

@lru_cache(None)
def seam(d,e,order,t):
    W,V=by_dim(d),by_dim(e)
    return tuple(tuple(sum((c*t**r for r,c in kernel(w,v,order).items()),F(0)) for v in V) for w in W)

@lru_cache(None)
def internal(d,t):return tuple(t**profile(w)[-1] for w in by_dim(d))


def rank_weight(dims,order,t):
    """Sum over every valid site shape, multiplying exact seam weights."""
    f=internal(dims[0],t)
    for i,(d,e) in enumerate(zip(dims,dims[1:])):
        o=tuple(j-i for j in order if j in (i,i+1));M=seam(d,e,o,t)
        f=tuple(w*sum((f[a]*M[a][b] for a in range(len(f))),F(0)) for b,w in enumerate(internal(e,t)))
    return sum(f,F(0))

@lru_cache(None)
def gap_hist(extras,t,two_bares=True):
    dims=(1,)+tuple(j+1 for j in extras)+((1,) if two_bares else ())
    last=len(dims)-1;out=Counter();reverse=Counter();n=0
    for order in rank_words(dims):
        a=order.index(0)
        if two_bares:
            c=order.index(last)
            if a<c:g=(a,c-a-1,len(order)-1-c);target=out
            else:g=(c,a-c-1,len(order)-1-a);target=reverse
        else:g=(a,len(order)-1-a);target=out
        val=rank_weight(dims,order,t)
        if val:target[g]+=val
        n+=1
    if two_bares:
        # Reflection reverses site order. All allocations used here are palindromes.
        assert extras==extras[::-1] and out==reverse
    return out,n


def add(*ps):
    out=defaultdict(F)
    for p in ps:
        for k,v in p.items():out[k]+=v
    return {k:v for k,v in out.items() if v}

def poly_kernel(hist):
    """On a<c use powers a^l(c-a)^m(1-c)^r/(l!m!r!)."""
    out=defaultdict(F)
    for (l,m,r),v in hist.items():
        v/=factorial(l)*factorial(m)*factorial(r)
        for i in range(m+1):
            for j in range(r+1):out[l+i,m-i+j]+=v*(-1)**(i+j)*comb(m,i)*comb(r,j)
    return {k:v for k,v in out.items() if v}

def poly_end(hist):
    out=defaultdict(F)
    for (l,r),v in hist.items():
        v/=factorial(l)*factorial(r)
        for j in range(r+1):out[l+j]+=v*(-1)**j*comb(r,j)
    return {k:v for k,v in out.items() if v}

def apply(K,f):
    """K(a,c) for a<c, reflected K(c,a) for c<a; exact integral."""
    out=defaultdict(F)
    for (i,j),v in K.items():
        for k,w in f.items():
            out[i]+=v*w/F(j+k+1)
            out[i+j+k+1]+=v*w*(F(1,i+k+1)-F(1,j+k+1))
    return {k:v for k,v in out.items() if v}

def dot(f,g):return sum((a*b/F(i+j+1) for i,a in f.items() for j,b in g.items()),F(0))


@lru_cache(None)
def data(t,rich=True):
    B={};E={(0,0):{0:F(1)}};n=0
    for extras in [(1,),(1,1),(1,1,1)]+([(2,)] if rich else []):
        q=sum(extras);d=2*q-len(extras)-1
        h,k=gap_hist(extras,t);B[q,d]=poly_kernel(h);n+=k
    for extras in [(1,),(1,1)]:
        q=sum(extras);d=2*q-len(extras)
        h,k=gap_hist(extras,t,False);E[q,d]=poly_end(h);n+=k
    print('rank-order cells',n,'t',t,'rich',rich,flush=True)
    return B,E


def renewal(t,qmax,rich=True):
    B,E=data(t,rich);U={};T={}
    for q in range(qmax+1):
        for r in range(3):
            terms=[E.get((q,r),{})]
            for (j,d),K in B.items():
                if j<=q and d<=r:terms.append(apply(K,U[q-j,r-d]))
            U[q,r]=add(*terms)
            T[q,r]=sum((dot(v,U[q-j,r-d]) for (j,d),v in E.items() if j<=q and d<=r),F(0))
    return T


def check(t,qmax):
    B,E=data(t)
    # Closed A74 top-support kernel: a<c.
    expected={(0,0):t**4,(2,0):t**2*(2-F(3,2)*t),(0,2):t**2*(F(3,2)*t-t*t)}
    assert B[1,0]=={k:v for k,v in expected.items() if v}
    T=renewal(t,qmax,False);tested=0
    for p,Z in enumerate(coefficients(2*qmax+1,1,t,True),1):
        # symbolic mode intentionally ignores the passed u,t, evaluate t here
        vals=defaultdict(F)
        for (_,q,e),v in Z.items():vals[q]+=v*t**e
        for q in range(qmax+1):
            r=2*q+1-p
            if 0<=r<=min(2,q):
                assert T[q,r]==vals[q],(q,r,T[q,r],vals[q]);tested+=1
    print('cap-one exact renewal comparisons',tested,flush=True)
    Tfull=renewal(t,qmax)
    h=direct(5,2);tested=0
    for q in range(qmax+1):
        for r in range(min(2,q)+1):
            p=2*q+1-r;n=p+q
            if n>5:continue
            v=sum((F(c,factorial(n))*t**e for (a,b,e),c in h.items() if a==n and b==p),F(0))
            assert Tfull[q,r]==v,(q,r,Tfull[q,r],v);tested+=1
    print('unrestricted literal comparisons',tested,flush=True)
    if t==1:
        known=[F(4),F(2707,180),F(31471,945),F(590659,9450)]
        for q,v in enumerate(known[:qmax],1):assert Tfull[q,1]==v
        print('A74 one-defect coefficients agree',min(qmax,4),flush=True)
    return Tfull


def constant(t):
    import sympy as s
    assert t in (1,2)
    B,E=data(F(t));q=s.Rational
    lam=q(2,3)+s.sqrt(105)/15 if t==1 else q(20,3)+4*s.sqrt(645)/15
    mu=q(4,3)-lam if t==1 else q(40,3)-lam
    b=s.simplify((q(3,2)*t-t*t)/(lam/t**2-(q(3,2)*t-t*t)/3))
    e={0:s.S.One,2:b};norm=s.simplify(dot(e,e));w=s.simplify(dot(e,{0:1})**2/norm)
    h={k:s.simplify(v/lam**2) for k,v in apply(B[2,1],e).items()}
    kap=s.simplify(dot(e,h)/norm)
    rich=s.simplify(dot(e,apply(B[2,2],e))/norm/lam**2)
    triple=s.simplify(dot(e,apply(B[3,2],e))/norm/lam**3)
    jj=s.simplify(rich+triple)
    psi={2:s.S.One,0:-s.simplify(dot({2:1},e)/dot({0:1},e))}
    assert s.simplify(dot(e,psi))==0
    rr=s.simplify((dot(h,h)-kap**2*norm)/norm+(1/(1-mu/lam)-1)*dot(psi,h)**2/(dot(psi,psi)*norm))
    beta=s.simplify(jj+rr-q(3,2)*kap**2);delta=s.simplify(beta/kap**2)
    for k,v in [('lambda',lam),('w',w),('kappa',kap),('J',jj),('resolvent',rr),('beta',beta),('delta',delta),('rich',rich),('triple',triple),('rich mean/gamma^2',s.simplify(rich/kap**2)),('triple mean/gamma^2',s.simplify(triple/kap**2))]:
        print(k,'=',v,'~',s.N(v,20))
    return kap,delta


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--t',type=int,default=1);ap.add_argument('--qmax',type=int,default=5);ap.add_argument('--check',action='store_true');ap.add_argument('--constant',action='store_true');a=ap.parse_args()
    if a.check:check(F(a.t),a.qmax)
    if a.constant:constant(a.t)
    if not(a.check or a.constant):
        for k,v in sorted(renewal(F(a.t),a.qmax).items()):
            if k[1]<=k[0]:print(k,v)
if __name__=='__main__':main()
