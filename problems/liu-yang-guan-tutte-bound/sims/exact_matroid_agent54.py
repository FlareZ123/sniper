#!/usr/bin/env python3
"""Independent exact checks of Liu--Yang--Guan Q1.6 and Q4.2 criteria.
Uses only the Python standard library. Every tested matroid is a rank-r
paving matroid or an explicit direct sum of uniform matroids. The full rank
subset expansion gives the characteristic and Tutte coefficients; broken
circuits are enumerated separately from minimal dependent sets.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0


def masks(n,k):
    return [sum(1<<j for j in a) for a in combinations(range(n),k)]


def paving(n,r):
    """All labeled paving matroids on [n] of rank r, by large hyperplanes.
    Large means size >= r, with pairwise intersection <= r-2; all smaller
    (r-1)-sets outside these are hyperplanes too. Exclude ground as a flat.
    """
    cand=[x for k in range(r,n) for x in masks(n,k)]
    def visit(pool, chosen):
        def rank(x):
            k=x.bit_count()
            if k<r: return k
            return r-1 if any(x & h == x for h in chosen) else r
        yield rank,tuple(chosen)
        for i,h in enumerate(pool):
            yield from visit([f for f in pool[i+1:] if (h&f).bit_count()<=r-2],chosen+[h])
    yield from visit(cand,[])


def direct_sum(blocks):
    """Rank oracle of a direct sum of U_{rank,size} blocks."""
    shift=0; fs=[]
    for r,n in blocks:
        fs.append((r, ((1<<n)-1)<<shift)); shift+=n
    return shift, sum(r for r,n in blocks), lambda x: sum(min(r,(x&mask).bit_count()) for r,mask in fs)


def verify(n,r,rank):
    m=n-r; R=[rank(x) for x in range(1<<n)]
    cs=[x for x in range(1,1<<n) if R[x]<x.bit_count() and all(R[x^(1<<j)]==x.bit_count()-1 for j in range(n) if x>>j&1)]
    g=min(x.bit_count() for x in cs); d=g-1; N=n-d+1
    shortest=[x for x in cs if x.bit_count()==g]; c=len(shortest)
    bc=set(x^(x&-x) for x in cs); small=[x for x in bc if x.bit_count()==d]; b=len(small)
    # Flat formula checked independently using all subsets as potential flats.
    flatb=flatc=0
    for x in range(1<<n):
        if R[x]==d and all(R[x|(1<<j)]>d for j in range(n) if not x>>j&1):
            flatb+=C(x.bit_count()-1,d); flatc+=C(x.bit_count(),g)
    assert (b,c)==(flatb,flatc)
    # Rank-subset expansion; signed characteristic coefficients separately.
    W=[0]*(r+1); T0=[0]*(r+1); T1=[0]*(r+1)
    for x,rk in enumerate(R):
        W[rk]+=(-1)**(x.bit_count()-rk)
        a=r-rk; q=x.bit_count()-rk
        for k in range(a+1):
            T0[k]+=C(a,k)*(-1)**(a-k+q)
            if q==0: T1[k]+=C(a,k)*(-1)**(a-k)
    NBC=[0]*(r+1)
    for x in range(1<<n):
        if not any(x & B == B for B in bc):
            assert x.bit_count()<=r
            NBC[x.bit_count()]+=1
    assert W==NBC
    A=0 if d==r else C(n,d+1)-W[d+1]
    if d<r:
        A_local=sum(any(x&B==B for B in bc if B.bit_count()<=d+1) for x in masks(n,d+1))
        assert A_local==A
    def D(i,cc): return C(N,i-d+1)-C(N-cc,i-d+1)
    # Literal printed correction is at k=r-g+1, i=d. No silent repair.
    raw=all(W[i]<=C(n,i)-D(i,c) for i in range(r+1))
    literal=all(W[i]<=C(n,i)-D(i,c)+(i==d and c>=m) for i in range(r+1))
    repaired=all(W[i]<=C(n,i)-D(i,min(c,N)) for i in range(r+1))
    theorem33=all(W[i]<=C(n,i)-D(i,min(c,m)) for i in range(r+1))
    assert raw==(c<=N and b==c)
    predicted=(c<=N and b+(c>=m)>=c and (d==r or A>=D(d+1,c)))
    assert literal==predicted,(n,r,g,b,c,A,W)
    assert repaired==(b>=min(c,N))
    assert theorem33==(b>=min(c,m))
    assert all(W[i]<=C(n,i)-D(i,min(b,N)) for i in range(r+1))
    # Literal Theorem 1.7(i), both endpoints. Convex interpolation in proof.
    endpoint=[]
    for t,P in [(0,T0),(1,T1)]:
        good=True
        for k in range(r+1):
            upper=C(n-k-1,r-k)-C(n-k-g+1,r-k-g+2)+C(n-c-k-g+1,r-k-g+2)+t*(C(n-k-g,r-k-g+2)-C(n-c-k-g,r-k-g+2))
            if c>=m: upper += (t if k==r-g+1 else 1 if k==r-g+2 else 0)
            good &= P[k]<=upper
        endpoint.append(good)
    assert endpoint[0]==(b>=min(c,m)) and endpoint[1],(n,r,g,b,c,T0,T1)
    return g,b,c,A,raw,literal,repaired,theorem33


def main():
    counts=Counter(); exceptions=Counter()
    for n in range(3,8):
        for r in range(2,n):
            # r=2 simple means uniform. For n=7, rank-3 label enumeration
            # is large; keep the exact finite audit bounded at n<=6 there.
            if n==7 and r==3: continue
            if r==2:
                ranks=[(lambda x:min(2,x.bit_count()),())]
            else: ranks=paving(n,r)
            for rank,hyperplanes in ranks:
                out=verify(n,r,rank)
                counts[(n,r)]+=1
                exceptions[(out[4],out[5],out[6],out[7])]+=1
    # Explicit non-paving matroids and the one-extra-circuit counterexamples.
    examples=[]
    for t in range(0,7):
        blocks=[(2,4)]+([(t,t)] if t else [])
        n,r,rank=direct_sum(blocks)
        out=verify(n,r,rank); examples.append((blocks,out))
        assert out[5]==(t in (1,2))
    # K_{2,4} has six 4-circuits and nullity three. Add U_{4,6},
    # a nonbinary girth-five summand, to get c=6>m=5.
    edges=[(u,2+v) for u in range(2) for v in range(4)]
    def graph_rank(x):
        p=list(range(6))
        def find(a):
            while p[a]!=a: a=p[a]
            return a
        for j,(u,v) in enumerate(edges):
            if x>>j&1: p[find(u)]=find(v)
        return 6-len({find(a) for a in range(6)})
    n,r=14,9
    out=verify(n,r,lambda x:graph_rank(x&255)+min(4,(x>>8).bit_count()))
    assert out[0:3]==(4,6,6) and out[4:]==(True,True,True,True)
    print('Exact paving census by (n,r):',sorted(counts.items()))
    print('Total paving matroids:',sum(counts.values()))
    print('Truth profiles (raw,literal,repaired,Theorem 3.3):',sorted(exceptions.items()))
    for blocks,out in examples: print('Direct sum',blocks,':',out)
    print('K2,4 cycle matroid + U4,6: PASS (g=4,b=c=6,m=5)')
    print('All rank-subset/NBC/Tutte/flat and literal/corrected predicates PASS')

if __name__=='__main__': main()
