#!/usr/bin/env python3
"""Exact diagnostics for A70 subcubic rooted-tree spine theorem.
Standard library only. Integer/rational arithmetic; interval root counts
use the Descartes rule in Bernstein coordinates and exact dyadic subdivision.
"""
from fractions import Fraction as F
from math import comb, factorial, gcd, lcm, prod
from functools import reduce, lru_cache

def trim(p):
    p=list(p)
    while len(p)>1 and not p[-1]: p.pop()
    return p

def add(p,q):
    r=[F(0)]*max(len(p),len(q))
    for i,x in enumerate(p):r[i]+=x
    for i,x in enumerate(q):r[i]+=x
    return trim(r)

def scale(p,c):
    return [c*x for x in p]

def mul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):r[i+j]+=x*y
    return trim(r)

def ev(p,x):
    r=0
    for c in reversed(p): r=r*x+c
    return r

def shift(p,h):
    return [sum(c*comb(j,i)*h**(j-i) for j,c in enumerate(p) if j>=i)
            for i in range(len(p))]

def forward(vals):
    ds=[]
    while vals:
        ds.append(vals[0]);vals=[b-a for a,b in zip(vals,vals[1:])]
    return ds

def from_newton(ds,start=0):
    p=[F(0)];b=[F(1)]
    for j,d in enumerate(ds):
        if j: b=scale(mul(b,[-(start+j-1),1]),F(1,j))
        p=add(p,scale(b,d))
    return p

def transform(p,L):
    ds=forward([ev(p,i+1) for i in range(len(p))])
    out=from_newton([F(L,L+j)*d for j,d in enumerate(ds)],1)
    assert len(out)==len(p)
    # Independent backward-difference identity.
    assert add(mul([L-1,1],out),scale(mul([-1,1],shift(out,-1)),-1))==scale(p,L)
    return out

def primitive(xs):
    g=reduce(gcd,xs,0)
    return [x//g for x in xs] if g else xs

def bernstein(p):
    # p(t)=sum b_j binom(N,j)t^j(1-t)^(N-j).
    n=len(p)-1
    bs=[sum(p[i]*F(comb(j,i),comb(n,i)) for i in range(j+1))
        for j in range(n+1)]
    D=reduce(lcm,(b.denominator for b in bs),1)
    return primitive([int(D*b) for b in bs])

def variations(xs):
    signs=[1 if x>0 else -1 for x in xs if x]
    return sum(a!=b for a,b in zip(signs,signs[1:]))

def halve(bs):
    n=len(bs)-1; left=[];right=[];cur=bs[:]
    for k in range(n+1):
        left.append(cur[0] << (n-k));right.append(cur[-1] << (n-k))
        cur=[a+b for a,b in zip(cur,cur[1:])]
    return primitive(left),primitive(right[::-1])

def count_simple(bs,depth=0):
    # Descartes sign variation bounds roots in the OPEN interval, with
    # multiplicities, and differs from their count by an even integer.
    v=variations(bs)
    if v<=1:return v
    if depth>500:raise RuntimeError("root isolation depth exceeded")
    a,b=halve(bs)
    mid=0
    if b[0]==0:
        mid=next(i for i,x in enumerate(b) if x)
        if mid!=1: raise RuntimeError("non-simple dyadic root")
    return count_simple(a,depth+1)+mid+count_simple(b,depth+1)

def chain_poly(L):
    p=[F(1)]
    for i in range(L):p=scale(mul(p,[i,1]),F(1,i+1))
    return p

def tree_size(T):
    return 1+sum(tree_size(c) for c in T)

def tree_height(T):
    return 1+max((tree_height(c) for c in T),default=0)

@lru_cache(None)
def tree_values(T,N):
    assert len(T)<=2
    vals=[tree_values(c,N) for c in T]
    out=[0]*(N+1)
    for k in range(1,N+1):out[k]=out[k-1]+prod(v[k] for v in vals)
    return tuple(out)

def tree_poly(T):
    return from_newton(forward(list(tree_values(T,tree_size(T)))))

def spine_tree(trees,L):
    assert L>len(trees)
    T=()
    for i in reversed(range(L-1)):
        T=(T,trees[i]) if i<len(trees) else (T,)
    return T

def spine_quotient(ps,L):
    out=[F(1)]
    for i in reversed(range(len(ps))):
        out=transform(mul(ps[i],out),L-i)
    return out

def isolate(bs,lo=F(0),hi=F(1),tol=F(1,2**20),depth=0):
    v=variations(bs)
    if v==0:return []
    if v==1 and hi-lo<=tol:return [(lo,hi)]
    if depth>500:raise RuntimeError("root isolation depth exceeded")
    a,b=halve(bs);mid=(lo+hi)/2
    return (isolate(a,lo,mid,tol,depth+1)+
            ([(mid,mid)] if b[0]==0 else [])+
            isolate(b,mid,hi,tol,depth+1))

def main():
    # Four seven-vertex rooted binary trees, all of height four, with
    # one simple fractional root each (distinct exact isolations).
    seeds=[((),((),((),()))),
           ((),(((),),((),))),
           (((),),((),((),))),
           (((),()),(((),),))]
    cubics=[([-8,45,125,48],210),([-1,10,20,6],35),
            ([-4,54,115,45],210),([-1,31,55,20],105)]
    ps=[]; intervals=[]
    for T,(c,d) in zip(seeds,cubics):
        assert tree_size(T)==7 and tree_height(T)==4
        p=tree_poly(T); ps.append(p)
        assert p==scale(mul(chain_poly(4),c),F(1,d))
        assert p[1]<0 and p[0]==0 and count_simple(bernstein(p[1:]))==1
        intervals.extend(isolate(bernstein(p[1:])))
    ints=sorted(intervals)
    assert all(a[1]<b[0] for a,b in zip(ints,ints[1:]))
    # Seed's unique root rho is in (1/8,1/7); its shifted value is nonzero.
    p=ps[0];c=cubics[0][0]
    assert ev(c,F(1,8))<0<ev(c,F(1,7))
    assert -48*F(7,8)**3+125*F(6,7)**2-45*F(7,8)-8>0
    # Unary variants for the infinitude argument (not used as a proof).
    iv=[]
    for L in (16,32,64,128):
        r=spine_quotient([p],L)
        assert ev(r,0)<0 and count_simple(bernstein(r))==1
        iv.extend(isolate(bernstein(r)))
    iv=sorted(iv+intervals[:1])
    assert all(a[1]<b[0] for a,b in zip(iv,iv[1:]))
    # Literal recursive weak-map counts, independently of the transform.
    literal=0
    for m in range(1,5):
        for L in range(m+1,m+9):
            T=spine_tree(seeds[:m],L)
            assert tree_size(T)==L+7*m
            assert tree_height(T)==max(L,m+4)
            r=spine_quotient(ps[:m],L)
            vals=tree_values(T,8)
            for k in range(1,9):
                assert comb(k+L-1,L)*ev(r,k)==vals[k]
                literal+=1
    print("seed root isolations:",len(ps),"unary distinct root variants:",len(iv)-1)
    print("literal spine map checks:",literal)
    # Exact examples, not claims of size-minimality.
    for m,L in ((1,16),(2,8),(3,10000),(4,1000000)):
        r=spine_quotient(ps[:m],L)
        assert ev(r,1)==1 and (-1)**m*ev(r,0)>0
        assert count_simple(bernstein(r))==m
        print("m=%d, L=%d, vertices=%d, simple roots=%d, sign=%+d"
              %(m,L,L+7*m,m,(-1)**m))
    # Also certify pairwise merging in the asymptotic regime: at L=1024
    # each of the two pairs has the expected two simple roots.
    for inds in ((0,1),(2,3)):
        r=spine_quotient([ps[i] for i in inds],1024)
        assert ev(r,0)>0 and count_simple(bernstein(r))==2
    print("two asymptotic pair certificates")

if __name__=="__main__":
    main()
