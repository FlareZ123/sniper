#!/usr/bin/env python3
"""Exact checks of the record-profile reconstruction and prime residue invariant.
All arithmetic is integer or Fraction; independent profile evaluation uses
percolation-polynomial multiplication or permutation enumeration.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from itertools import permutations
from math import comb, factorial, isqrt
import argparse

# A rooted tree is a sorted tuple of its rooted children; () is a leaf.
@lru_cache(None)
def size(t): return 1+sum(map(size,t))
@lru_cache(None)
def trees(n):
    if n==1:return ((),)
    opts=sorted((s,t) for s in range(1,n) for t in trees(s))
    def go(left,i,ts):
        if left==0:
            yield tuple(sorted(ts));return
        for j in range(i,len(opts)):
            s,t=opts[j]
            if s>left:break
            yield from go(left-s,j,ts+(t,))
    return tuple(go(n-1,0,()))

def parts(n,m=1):
    if n==0: yield ();return
    for k in range(m,n+1):
        for p in parts(n-k,k):yield (k,)+p

def star(s):return ((),)*(s-1)
def shallow(p):return tuple(sorted(map(star,p)))

# Exact counts of connected rooted open sets, by (number of included
# vertices, number of excluded boundary children).  No beta weights here.
@lru_cache(None)
def clusters(t):
    a={(1,0):1}
    for child in t:
        q=dict(clusters(child));q[0,1]=1
        b=Counter()
        for (m,j),v in a.items():
            for (s,k),w in q.items():b[m+s,j+k]+=v*w
        a=b
    return tuple(a.items())

def profile(t):
    n=size(t); a=[F(0)]*(n+1)
    # Scale by n!; factorial denominators divide it since ancestors,
    # included vertices, and boundary children are distinct.
    fac=[factorial(i) for i in range(n+1)]
    def walk(v,d):
        for (m,b),c in clusters(v):
            a[m]+=F(c*fac[d+m-2]*fac[b],fac[d+m+b-1])
        for w in v:walk(w,d+1)
    walk(t,1)
    assert sum(i*x for i,x in enumerate(a))==n
    return a

def B(m,b):return F(factorial(m-1)*factorial(b),factorial(m+b))

def reconstruct(a):
    n=len(a)-1
    if n==1:return ()
    if n==2:return (1,)
    assert a[n]==F(1,n)
    ell=n*(n-1)*a[n-1]
    assert ell.denominator==1
    ell=int(ell)
    if ell>=n:return (n-1,) # root has one child, hence necessarily a star
    # Non-unary root: infer each pair c_k,c_{n-k}.
    c=Counter()
    for k in range(2,n//2+1):
        m=n-k
        residual=a[m]
        # Root contributions from omitting a multiset of already-known
        # whole non-leaf branches, then deleting only individual leaves.
        ss=sorted(s for s in c if 2<=s<k and c[s])
        def omit(i,r,j,h,w):
            # r omitted vertices; j omitted branches; h leaves inside them
            if i==len(ss):
                b=k-r
                if 0<=b<=ell-h:return w*comb(ell-h,b)*B(m,j+b)
                return F(0)
            s=ss[i];v=F(0)
            for q in range(min(c[s],(k-r)//s)+1):
                v+=omit(i+1,r+q*s,j+q,h+q*(s-1),w*comb(c[s],q))
            return v
        residual-=omit(0,0,0,0,1)
        # Non-root star contributions for already-known large branches.
        residual-=sum((F(m*c[s],s*(s+1)) for s in c if s>m),F(0))
        q=residual*m*(m+1)
        assert q.denominator==1,(n,k,q)
        if k==m:
            ck,r=divmod(int(q),m+1);assert r==0
            c[k]=ck
        else:
            cm,ck=divmod(int(q),m);assert 0<=cm<=1
            c[k]=ck;c[m]=cm
    c[1]=n-1-sum(s*c[s] for s in c)
    assert c[1]>=0 and sum(c.values())>=2
    return tuple(s for s in sorted(c) for _ in range(c[s]))

@lru_cache(None)
def record_poly(t):
    # F_T(u,z): bivariate threshold conditional PGF, coefficient dict.
    a={(0,0):F(1)}
    for ch in t:
        b=Counter()
        for (i,j),v in a.items():
            for (k,l),w in record_poly(ch):b[i+k,j+l]+=v*w
        a=b
    b=Counter()
    for (i,j),v in a.items():
        b[i+1,j]+=v
        b[0,j+1]+=v/(i+1)
        b[i+1,j+1]-=v/(i+1)
    return tuple((ij,v) for ij,v in b.items() if v)

def mod(a,p):return a.numerator*pow(a.denominator,-1,p)%p

def prime_test(t,p):
    a=[0]*(p+1)
    for (i,j),v in record_poly(t):
        if i==0:a[j]=mod(p*v,p)
    g=[0,1]
    def walk(v):
        nonlocal g
        s=size(v);h=g+[0]
        for j,x in enumerate(g):h[j+1]=(h[j+1]-x*pow(s,-1,p))%p
        g=h
        for w in v:walk(w)
    for w in t:walk(w)
    assert a==g,(t,p,a,g)
    return tuple(a)

def permutation_profile(t):
    parents=[]
    def walk(v,pa):
        i=len(parents);parents.append(pa)
        for ch in v:walk(ch,i)
    walk(t,-1)
    n=len(parents);a=[0]*(n+1);r=[0]*(n+1)
    for labs in permutations(range(n)):
        top=[]
        for i,pa in enumerate(parents):
            top.append(i if pa==-1 or labs[i]>labs[top[pa]] else top[pa])
        q=Counter(top);r[len(q)]+=1
        for v in q.values():a[v]+=1
    f=factorial(n)
    return [F(x,f) for x in a],[F(x,f) for x in r]

def main():
    pa=argparse.ArgumentParser();pa.add_argument('--shallow',type=int,default=25);pa.add_argument('--prime',type=int,default=11);pa.add_argument('--perms',type=int,default=7)
    args=pa.parse_args()
    sc=0
    for n in range(1,args.shallow+1):
        for p in parts(n-1):
            t=shallow(p);a=profile(t);q=reconstruct(a)
            assert q==p,(n,p,q,a)
            sc+=1
    pc=0
    for p in range(2,args.prime+1):
        if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
        for t in trees(p):prime_test(t,p);pc+=1
    xc=0
    for n in range(1,args.perms+1):
        for t in trees(n):
            a,b=permutation_profile(t)
            assert a==profile(t)
            q=[F(0)]*(n+1)
            for (i,j),v in record_poly(t):
                if i==0:q[j]=v
            assert q==b
            xc+=1
    print(f'PASS: {sc} shallow partitions through n={args.shallow}; {pc} prime-order trees through {args.prime}; {xc} all-tree permutation cross-checks through {args.perms}.')
if __name__=='__main__':main()
