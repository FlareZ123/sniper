"""Exact joint packing envelopes for containment-count rank histograms.
No external dependencies. Run as script for exhaustive small-instance checks.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import comb

@lru_cache(None)
def partitions(t, r, lo=0):
    """All nondecreasing nonnegative allocations of total t to r positions."""
    assert t >= 0 and r >= 1 and lo >= 0
    if r == 1:
        return ((t,),) if t >= lo else ()
    return tuple((a,) + p for a in range(lo, t // r + 1)
                 for p in partitions(t-a, r-1, a))

@lru_cache(None)
def tails(r, t):
    """One vector of tails for each representative allocation, ordered by s,h."""
    assert 1 <= r and t >= 0
    ans=[]
    for a in partitions(t,r):
        rows=[]
        for s in range(1,r):
            v=[0]*(t+1)
            for E in combinations(a,s):
                v[sum(E)] += 1
            for h in range(t-1,-1,-1):
                v[h] += v[h+1]
            rows.append(tuple(v))
        ans.append(tuple(rows))
    return tuple(ans)

def value(row,r,s,t,h):
    assert 1<=s<r
    return comb(r,s) if h<=0 else (0 if h>t else row[s-1][h])

@lru_cache(None)
def envelope(r,t,terms):
    """max weighted tail sum over ONE allocation; terms=(s,h,weight), weight>=0."""
    assert r>=2 and t>=0 and all(1<=s<r and w>=0 for s,h,w in terms)
    return max(sum(w*value(row,r,s,t,h) for s,h,w in terms) for row in tails(r,t))

def partition_bound(t, blocks):
    """Max weight of compatible qualifying disjoint blocks (capacitated Hall).
    t: nonempty-neighborhood counts by category; blocks=(s,mask,demand,weight).
    s is used by the caller for normalization. Demands already shifted by terminal.
    """
    assert all(x>=0 for x in t)
    m=len(blocks)
    assert all(s>=1 and 0<mask<1<<len(t) and w>=0 for s,mask,h,w in blocks)
    need=[0]*(1<<m); mask=[0]*(1<<m); weight=[0]*(1<<m)
    feasible=[True]*(1<<m); best=0
    for I in range(1,1<<m):
        bit=I&-I; i=bit.bit_length()-1; J=I^bit
        _,mi,h,w=blocks[i]
        need[I]=need[J]+max(0,h);mask[I]=mask[J]|mi;weight[I]=weight[J]+w
        feasible[I]=need[I]<=sum(x for j,x in enumerate(t) if mask[I]>>j&1) and all(feasible[I^(1<<j)] for j in range(m) if I>>j&1)
        if feasible[I]:best=max(best,weight[I])
    return best

def rank_tail(q,s,h):
    return sum(v for a,v in enumerate(q[s]) if a>=h)

def validate_marginals(q,t):
    """Check rank masses, every separate packing and monotonicity row, basic binomial inversion."""
    w=len(q)-1
    assert all(len(q[s])==t+1 and all(v>=0 for v in q[s]) and sum(q[s])==comb(w,s) for s in range(w+1))
    assert q[0][0]==1 and q[w][t]==1
    for h in range(1,t+1):
        for s in range(w):
            assert comb(w,s+1)*rank_tail(q,s,h)<=comb(w,s)*rank_tail(q,s+1,h)
        for r in range(2,w+1):
            for s in range(1,r):
                assert comb(w-s,r-s)*rank_tail(q,s,h)<=sum(v*envelope(r,a,((s,h,1),)) for a,v in enumerate(q[r]))
    for j in range(1,t+1):
        M=[sum(v*(comb(a,j) if a>=j else 0) for a,v in enumerate(q[s])) for s in range(w+1)]
        # Number of j-subsets with union neighborhood of size l, counting l-face containment.
        for l in range(w+1):
            assert sum((-1)**(l-s)*comb(w-s,l-s)*M[s] for s in range(l+1))>=0

def joint_row_margin(q,r,terms):
    w=len(q)-1
    lhs=sum(weight*comb(w-s,r-s)*rank_tail(q,s,h) for s,h,weight in terms)
    rhs=sum(v*envelope(r,a,terms) for a,v in enumerate(q[r]))
    return lhs-rhs

if __name__=='__main__':
    # t=3, w=3 synthetic profile: all A78 marginal rows and basic transpose
    # binomial-inversion rows hold. Not a literal neighborhood configuration.
    q=((1,0,0,0),(1,1,1,0),(0,0,3,0),(0,0,0,1))
    validate_marginals(q,3)
    assert joint_row_margin(q,3,((1,2,1),(2,2,1)))==1
    print('PASS synthetic 3-position separation')
    q6=((1,0,0,0),(5,0,1,0),(10,0,5,0),(9,1,10,0),(3,1,11,0),(0,0,5,1),(0,0,0,1))
    validate_marginals(q6,3)
    assert joint_row_margin(q6,6,((1,2,1),(5,2,1)))==1
    print('PASS synthetic 6-position separation')
    # Exhaustively verify literal families with repeated labeled neighborhoods, 1..4 units,
    # parent sizes 2..4, and every pair of positive threshold tails.
    checked=0
    for r in range(2,5):
        for t in range(1,5):
            tests=tuple(combinations(((s,h,1) for s in range(1,r) for h in range(1,t+1)),2))
            B=[envelope(r,t,x) for x in tests]
            for N in combinations_with_replacement(range(1,1<<r),t):
                q=[tuple(sum((a&~E)==0 for a in N) for E in range(1<<r) if E.bit_count()==s) for s in range(r)]
                for terms,b in zip(tests,B):
                    assert sum(w*sum(v>=h for v in q[s]) for s,h,w in terms)<=b
                    checked+=1
    print('PASS literal joint inequalities',checked)
    # Exhaustive two-category, three-block Hall comparison with literal assignments.
    checked=0
    for t in product(range(4),repeat=2):
        for masks in product(range(1,4),repeat=3):
            for h in product(range(3),repeat=3):
                blocks=tuple((1,m,d,1) for m,d in zip(masks,h))
                a=partition_bound(t,blocks)
                units=tuple(j for j,n in enumerate(t) for _ in range(n))
                best=0
                for alloc in product(range(4),repeat=len(units)):
                    best=max(best,sum(sum(b==i and ((masks[i]>>j)&1) for b,j in zip(alloc,units))>=h[i] for i in range(3)))
                    if best==a:break
                assert best==a
                checked+=1
    print('PASS capacitated Hall allocation',checked)
