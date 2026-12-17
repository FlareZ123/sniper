#!/usr/bin/env python3
"""Polynomial weighted high-capacity escape-set test for three-chain quotients.
Input weights are minimum local bad ranks, None for no bad rank. The DP
works with a supplied partition whose pairwise unions are transitive.
The prime recognition routine recovers the partition by triangle propagation.
Exhaustive subset oracle is separate and used only in the tests.
"""
from test_escape_rigidity25 import *
from functools import lru_cache
from math import inf


def prime(a):
    n=len(a)
    return all(any(a[x]&m not in (0,m) for x in range(n) if not m>>x&1)
               for m in range(1,1<<n) if 2<=m.bit_count()<n)


def order(a,S):
    mask=sum(1<<x for x in S)
    return tuple(sorted(S,key=lambda x:-(a[x]&mask).bit_count()))


def valid_partition(a,parts):
    n=len(a)
    if sorted(x for S in parts for x in S)!=list(range(n)): return False
    return all(transitive(a,sum(1<<x for x in parts[i]+parts[j]))
               for i,j in combinations(range(len(parts)),2))


def prime_partition(a):
    """Returns a three-chain partition or None; guaranteed complete on primes.
    Starting from a cyclic triangle, the colored set remains strong. Any
    distinguisher has a triangle with two colored vertices and is forced.
    A prime has no proper homogeneous closure of the initial triangle.
    """
    n=len(a); tri=next((t for t in combinations(range(n),3) if not transitive(a,sum(1<<i for i in t))),None)
    if tri is None: return (tuple(order(a,range(n))),(),())
    color={x:i for i,x in enumerate(tri)}; mask=sum(1<<i for i in tri)
    while len(color)<n:
        x=next((j for j in range(n) if j not in color and a[j]&mask not in (0,mask)),None)
        if x is None: return None  # not a prime (unless already complete)
        forced=set()
        for u in vertices(a[x]&mask):
            for v in vertices(mask&~a[x]):
                if arc(a,u,v):
                    if color[u]==color[v]: return None
                    forced.add(3-color[u]-color[v])
        assert forced, 'strong colored set must have an arc across the cut'
        if len(forced)!=1: return None
        color[x]=forced.pop(); mask|=1<<x
    parts=tuple(order(a,[x for x in range(n) if color[x]==i]) for i in range(3))
    return parts if valid_partition(a,parts) else None


def qualify(a,E):
    mask=sum(1<<i for i in E)
    if len(E)<2 or not transitive(a,mask): return False
    L={x for x in range(len(a)) if x not in E and transitive(a,mask|(1<<x))}
    if not L: return False
    K=sink_sccs([list(vertices(row)) for row in a],L)[0]
    return all(a[x]&mask==mask for x in K)


def brute_threshold(a,w):
    best=(inf,())
    for mask in range(1<<len(a)):
        if mask.bit_count()<2: continue
        E=tuple(vertices(mask))
        if any(w[i] is None for i in E): continue
        cost=sum(w[i] for i in E)
        if cost<best[0] and qualify(a,E): best=(cost,E)
    return best


def cyclic_threshold(a,w):
    n=len(a); r=(n-1)//2
    if r<2: return (inf,())
    # Assumes the supplied numbering is the cyclic order.
    best=(inf,())
    for i in range(n):
        E=tuple((i+j)%n for j in range(r))
        if all(w[x] is not None for x in E):
            cost=sum(w[x] for x in E)
            if cost<best[0]: best=(cost,E)
    return best


def three_chain_threshold(a,parts,w):
    """Return minimum weight and one qualifying transitive escape set.
    Empty result uses infinity. Fixed first vertices determine P, its sink
    component K, and D = N^+(K) outside P. A qualifying E is exactly a
    maximal transitive subset of D with those first vertices.
    """
    parts=tuple(tuple(order(a,S)) for S in parts)
    assert len(parts)==3 and valid_partition(a,parts)
    n=len(a); qadj=[list(vertices(row)) for row in a]
    best=(inf,()); visited=0; first_tuples=0
    first_choices=[(-1,)+tuple(x for x in S if w[x] is not None) for S in parts]
    pos={x:(c,j) for c,S in enumerate(parts) for j,x in enumerate(S)}
    for first in product(*first_choices):
        F=tuple(x for x in first if x>=0)
        if not F: continue
        P={p for p in range(n) if all(arc(a,p,x) for x in F)}
        if not P: continue
        K=sink_sccs(qadj,P)[0]
        D={x for x in range(n) if x not in P and any(arc(a,p,x) for p in K)}
        assert all(x in D for x in F)
        # Every selected element must be finite-weight and lie in D.
        choices={x:(-1,)+tuple(y for y in parts[c][j+1:] if y in D and w[y] is not None)
                 for x,(c,j) in pos.items() if x in D and w[x] is not None}
        first_tuples+=1
        @lru_cache(None)
        def dp(last,nxt,length):
            # All earlier vertices must beat every later vertex. Checking
            # last/first per color suffices by monotone pairwise orders.
            L=tuple(x for x in last if x>=0); N=tuple(x for x in nxt if x>=0)
            if any(not arc(a,x,y) for x in L for y in N): return (inf,())
            # No compatible vertex of D may fit in this gap. Vertices already
            # selected cannot pass this test (their own chain boundary blocks).
            if any(all(arc(a,x,z) for x in L) and all(arc(a,z,y) for y in N) for z in D):
                return (inf,())
            if not N: return (0,()) if length>=2 else (inf,())
            ans=(inf,())
            for c,x in enumerate(nxt):
                if x<0: continue
                if any(y!=x and not arc(a,x,y) for y in N): continue
                nl=list(last); nl[c]=x
                for y in choices[x]:
                    nn=list(nxt); nn[c]=y
                    v,path=dp(tuple(nl),tuple(nn),min(2,length+1))
                    v+=w[x]
                    if v<ans[0]: ans=(v,(x,)+path)
            return ans
        result=dp((-1,-1,-1),first,0)
        visited+=dp.cache_info().currsize
        dp.cache_clear()
        if result[0]<best[0]: best=result
    if best[0]<inf:
        assert qualify(a,best[1]) and sum(w[x] for x in best[1])==best[0]
    return best,(first_tuples,visited)


def random_three_chain(rng,sizes):
    parts=[]; off=0
    for n in sizes: parts.append(tuple(range(off,off+n))); off+=n
    a=[0]*off
    for S in parts:
        for i,j in combinations(S,2): a[i]|=1<<j
    for S,T in combinations(parts,2):
        s=t=0; merge=[]
        while s<len(S) or t<len(T):
            if t==len(T) or s<len(S) and rng.randrange(2): merge.append(S[s]); s+=1
            else: merge.append(T[t]); t+=1
        for i,j in combinations(merge,2):
            if (i in S)!=(j in S): a[i]|=1<<j
    return tuple(a),tuple(parts)


def check(samples):
    rng=Random(56525); stats=Counter()
    for n in range(3,10,2):
        a=cyclic(n)
        for _ in range(20):
            w=[rng.randint(3,9) if rng.randrange(4) else None for i in range(n)]
            assert cyclic_threshold(a,w)[0]==brute_threshold(a,w)[0]
            stats['cyclic_weighted_instances']+=1
    for _ in range(samples):
        sizes=[rng.randrange(1,5) for i in range(3)]; a,parts=random_three_chain(rng,sizes)
        w=[rng.randint(3,9) if rng.randrange(4) else None for i in a]
        (cost,E),(nf,nv)=three_chain_threshold(a,parts,w); ref=brute_threshold(a,w)
        assert cost==ref[0],(a,parts,w,cost,E,ref)
        stats.update(dict(three_chain_instances=1,first_tuples=nf,dp_states=nv,finite=cost<inf))
        if prime(a):
            p=prime_partition(a); assert p is not None and valid_partition(a,p)
            assert three_chain_threshold(a,p,w)[0][0]==cost
            stats['prime_partitions']+=1
    # Recognition completeness on all labelled primes through order 5.
    for n in range(3,6):
        for code in range(1<<(n*(n-1)//2)):
            a=tournament(n,code)
            if not prime(a): continue
            ref=any(valid_partition(a,tuple(tuple(i for i,c in enumerate(cols) if c==j) for j in range(3))) for cols in product(range(3),repeat=n))
            found=prime_partition(a)
            assert (found is not None)==ref,(a,found,ref)
            stats['labelled_prime_recognition']+=1
    return dict(stats)

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--samples',type=int,default=300); args=p.parse_args()
    print('Weighted quotient threshold:',json.dumps(check(args.samples),sort_keys=True),flush=True)
