#!/usr/bin/env python3
"""Sharp maximum count for all length-two mesh patterns, all permutations.
The same maximum is attained on separables. The finite certificate checks
all two-edge configurations on 3/4 positions and explicit sharp families.
"""
from itertools import permutations,combinations
from mesh_dp import params,pair_hist,dp
from mesh_algebraic import bounded

SHARE=(239,254,351,494,501)
DISJOINT=(189,229,243,254,334,341,378,414,443)
MATCH=(189,243,378,414,443)
FULL=511
DIAG=1|16|256

def subset(m,v):return m&v==m

def max_count(m,n):
    if n<2:return 0
    if not m&DIAG:return n*(n-1)//2
    a,b,_=params(m,0)
    if not (bounded(a) or bounded(b)):return n*n//4
    if any(subset(m,v) for v in SHARE):return n-1
    if any(subset(m,v) for v in MATCH):return n//2
    return int(m!=FULL or n==2)

def occupied(p,a,b):
    assert p[a]<p[b]
    return sum(1<<j for j in {3*((i>a)+(i>b))+((p[i]>p[a])+(p[i]>p[b])) for i in range(len(p)) if i not in (a,b)})

def maximal(v):return sorted(m for m in v if not any(n!=m and subset(m,n) for n in v))

def check_local():
    for n,expected in [(3,SHARE),(4,DISJOINT)]:
        candidates=set();sep=set()
        for p in permutations(range(n)):
            pairs=[(a,b) for a,b in combinations(range(n),2) if p[a]<p[b]]
            for (a,b),(c,d) in combinations(pairs,2):
                if len({a,b,c,d})!=n:continue
                m=FULL^(occupied(p,a,b)|occupied(p,c,d));candidates.add(m)
                if n!=4 or p not in [(1,3,0,2),(2,0,3,1)]:sep.add(m)
        assert maximal(candidates)==sorted(expected)
        assert maximal(sep)==sorted(expected)
    assert all(not (bounded(params(m,0)[0]) or bounded(params(m,0)[1])) for m in [229,334,341])
    print('exact 3/4-point local obstruction certificates (all and separable permutations)')

def rotate(p):
    n=len(p);return tuple(n-1-v for v in p[::-1])

def inverse(p):return tuple(p.index(i) for i in range(len(p)))

def transform(m,f):
    return sum(1<<(3*i+j) for a in range(3) for b in range(3) if m>>(3*a+b)&1 for i,j in [f(a,b)])

def orbit_witness(m,w):
    out={m:w}
    out[transform(m,lambda a,b:(2-a,2-b))]=rotate(w)
    out[transform(m,lambda a,b:(b,a))]=inverse(w)
    out[transform(m,lambda a,b:(2-b,2-a))]=inverse(rotate(w))
    return out

def direct(a,b):return tuple(a)+tuple(len(a)+v for v in b)
def skew(a,b):return tuple(len(b)+v for v in a)+tuple(b)

def witness(m,n):
    if n<2:return tuple(range(n))
    if not m&DIAG:return tuple(range(n))
    A,B,_=params(m,0)
    if not (bounded(A) or bounded(B)):
        l=n//2;r=n-l
        # All points qualify in a monotone block iff both occupied quadrants
        # are unshaded. Nonbounded masks allow one of the two directions.
        f=lambda k,D:tuple(range(k)) if not D&9 else tuple(range(k-1,-1,-1))
        return direct(f(l,A),f(r,B))
    w={}
    w.update(orbit_witness(239,tuple(range(n))))
    w.update(orbit_witness(254,tuple(range(n))))
    w.update(orbit_witness(501,tuple(range(n-2,-1,-1))+(n-1,)))
    for k,p in w.items():
        if subset(m,k):return p
    p=(0,1)
    for j in range(2,n//2+1):p=direct(skew(p,(0,)),(0,))
    if n%2:p=direct(p,(0,))
    w=orbit_witness(189,p)
    p=()
    for _ in range(n//2):p=skew(p,(0,1))
    if n%2:p=skew(p,(0,))
    w[443]=p
    for k,p in w.items():
        if subset(m,k):return p
    if n==2 or m==511:return tuple(range(n))
    # Inflate one unshaded cell, preserving a marked increasing pair.
    a,b=next((a,b) for a in range(3) for b in range(3) if not m>>(3*a+b)&1)
    # Insert a third value of rank b at positional gap a of pair (0,1).
    p=list(range(2));p=[v+(v>=b) for v in p];p.insert(a,b)
    k=n-2
    return tuple(z for i,v in enumerate(p) for z in (range(b,b+k) if i==a else (v+(k-1 if v>b else 0),)))

def verify(nmax=20):
    check_local();checks=0
    for m in range(512):
        for n in range(1,nmax+1):
            p=witness(m,n);assert sorted(p)==list(range(n))
            k=sum(c for z,c in pair_hist(p)[0].items() if not z&m)
            assert k==max_count(m,n),(m,n,k,max_count(m,n),p)
            checks+=1
    for m in range(512):
        for n,h in enumerate(dp(m,0,8)):
            assert max(h,default=0)==max_count(m,n),(m,n,h)
    print(f'{checks} sharp witness checks through n={nmax}, 4096 exact DP maximum comparisons')

if __name__=='__main__':verify()
