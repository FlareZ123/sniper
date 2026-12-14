#!/usr/bin/env python3
"""Independent exact total-common-edge moment after one-color exposure."""
from fractions import Fraction
from itertools import combinations
from collections import defaultdict
from math import comb
from random import Random
from functools import lru_cache as cache

def matchings(vertices):
    if not vertices:
        yield ()
        return
    x=vertices[0]
    for j in range(1,len(vertices)):
        y=vertices[j]
        for r in matchings(vertices[1:j]+vertices[j+1:]):
            yield ((min(x,y),max(x,y)),)+r

def as_dict(edges):
    z={}
    for x,y in edges:z[x]=y;z[y]=x
    return z

def induced(B,V,n):
    N=2*n; bm=as_dict(B); vm=as_dict(V); used=set(); edges=[]
    for a in range(N,2*N):
        if a in used:continue
        used.add(a); y=bm[a]
        while y<N:
            used.add(y); y=vm[y];used.add(y); y=bm[y]
        used.add(y)
        edges.append(tuple(sorted((a-N,y-N))))
    if len(used)!=2*N:return None
    return tuple(sorted(edges))

def exact_mean(B,n):
    N=2*n; bm=as_dict(B)
    U1={a for a in range(N) if bm[a]>=N}
    U2={a-N for a in range(N,2*N) if bm[a]<N}
    q=len(U1)//2
    if not q:return None
    if n==1:return Fraction(1)
    pI=Fraction(1,2*(n-1))
    pE=Fraction(q-1,(2*q-1)*(n-1))
    mu=Fraction(0)
    P1={tuple(sorted((a,b))) for a,b in B if a<N and b<N}
    P2={tuple(sorted((a-N,b-N))) for a,b in B if a>=N and b>=N}
    for a,b in P2:
        if (a,b) in P1:continue
        mu+=pE if {a,b}<=U1 else pI
    for a,b in combinations(sorted(U2),2):
        E={a,b}
        if E<=U1:
            pre={bm[N+a],bm[N+b]}
            if pre==E:mu+=pE
            elif pre.isdisjoint(E):mu+=pE/Fraction(2*q-3)
        elif (a,b) not in P1:
            mu+=pI/Fraction(2*q-1)
    return mu

def cycle_invariants(B,n):
    N=2*n; bm=as_dict(B); used=set(); lengths=[]
    for v in range(2*N):
        if v in used:continue
        stack=[v];size=0
        while stack:
            w=stack.pop()
            if w in used:continue
            used.add(w);size+=1
            stack.extend((bm[w],w+N if w<N else w-N))
        lengths.append(size//2)
    return len(lengths),sum(x%2 for x in lengths),sum((a<N)!=(b<N) for a,b in B)

@cache(None)
def simple_mean_bound(n,l,o,C):
    q=C//2
    if q==0:return Fraction(0)
    if q==1:return Fraction(n,2*(n-1))
    a=comb(o,2)+l-o
    return Fraction(n-q,2*(n-1))+Fraction(q*(q-1),(2*q-3)*(n-1))+Fraction(a*(q-1)*(2*q-4),(2*q-1)*(2*q-3)*(n-1))

@cache(None)
def refined_mean_bound(n,l,o,C):
    q=C//2
    if q==0:return Fraction(0)
    if q==1:return Fraction(n,2*(n-1))
    best=-1
    for h in range(max(0,4*q-2*n),2*q+1):
        for f in range(min(o,h)+1):
            t=min(l-o,(h-f)//2)
            overlap=f*(h-f)+max(0,2*h-2*q-f-2*t)
            a=comb(f,2)+t
            W=comb(h,2)+4*(q-1)*(q-2)*a-2*(q-1)*overlap
            best=max(best,W)
    return Fraction(n*(2*q-1)*(2*q-3)+best,2*(2*q-1)*(2*q-3)*(n-1))

@cache(None)
def concave_hull(n):
    from paired143 import max_ratios
    R=max_ratios(n); hull=[]
    for x in range(n+1):
        z=(x,R[n-x])
        while len(hull)>=2:
            a,b=hull[-2:]
            if (b[1]-a[1])*(z[0]-b[0])>(z[1]-b[1])*(b[0]-a[0]):break
            hull.pop()
        hull.append(z)
    return tuple(hull)

@cache(None)
def common_mean_ratio(n,l,o,C):
    from paired143 import sieve_ratio as old_sieve
    from section143 import ham_ratio
    old=old_sieve(n,o,C)
    if not C:return old
    mu=min(Fraction(n),refined_mean_bound(n,l,o,C))
    hull=concave_hull(n)
    for (x,a),(y,b) in zip(hull,hull[1:]):
        if x<=mu<=y:
            value=((y-mu)*a+(mu-x)*b)/(y-x)
            return min(old,ham_ratio(n,C)*value)
    raise AssertionError((n,mu,hull))

def mean_bins(N,sieve=True):
    from exact_cross61 import marked_cross
    from section143 import ham_ratio
    from tight import rank_even_kernel
    n=N//2;out=defaultdict(int)
    for (l,o,cat,C),(same,cross) in marked_cross(N).items():
        q=common_mean_ratio(n,l,o,C) if sieve else ham_ratio(n,C)
        same=same*q.numerator//q.denominator;cross=cross*q.numerator//q.denominator
        a=n-C//2;compatible=(o==0 and cat=='se') or (o==2 and cat=='oo')
        if compatible:
            for d in (N-l,N-l+1):
                if d<2 or d>N:continue
                s=N-d
                r=s if s<=d else (s-2 if d==N-l and s-2<=d else -1)
                if r<0:continue
                exact=(d==N-l+1 or r!=s or s<2)
                if same:out[d,r,exact,a,a]+=same
                if cross:out[d,r,exact,a,a+1]+=cross
        else:
            d=N-l+2;r=N-d-rank_even_kernel(o,cat)
            if not 2<=d<=N or not 0<=r<=min(d,N-d):continue
            if same:out[d,r,True,a,a]+=2*same
            if cross:out[d,r,True,a,a]+=cross;out[d,r,True,a+1,a+1]+=cross
    return out

def check(n,samples=0):
    N=2*n; Vs=list(matchings(list(range(N))))
    rng=Random(117+n)
    if samples:
        Bs=[]
        for k in range(samples):
            v=list(range(2*N));rng.shuffle(v)
            Bs.append(tuple(tuple(sorted(p)) for p in zip(v[::2],v[1::2])))
    else:Bs=matchings(list(range(2*N)))
    count=0
    for B in Bs:
        vals=[]
        for V in Vs:
            I=induced(B,V,n)
            if I is not None:vals.append(len(set(I)&set(V)))
        mu=exact_mean(B,n)
        if mu is None:assert not vals;continue
        empirical=Fraction(sum(vals),len(vals))
        assert empirical==mu,(n,B,empirical,mu)
        l,o,C=cycle_invariants(B,n)
        if n>1:
            assert mu<=refined_mean_bound(n,l,o,C)<=simple_mean_bound(n,l,o,C),(n,B,l,o,C,mu,refined_mean_bound(n,l,o,C),simple_mean_bound(n,l,o,C))
        count+=1
    print('PASS n',n,'B cases',count,'V1 per case',len(Vs),flush=True)

if __name__=='__main__':
    check(1);check(2);check(3,1000);check(4,1000);check(5,100)
