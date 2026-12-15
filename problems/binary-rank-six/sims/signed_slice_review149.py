#!/usr/bin/env python3
"""Independent exact regressions for A6 all-slice ranks and A149 monotonicity.
The infinite proofs are analytic; finite runs are not substitutes.
"""
from functools import lru_cache
from fractions import Fraction as F
from itertools import combinations
from math import comb, lcm

@lru_cache(None)
def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def closed(d,k):
    q=d-k
    b=(q+k)//(k+1)
    y=F(C(d-1,k),b*C(d-b,k))
    x=min(F(1), (d-1-k*y)/q)
    return x,y,b

def verify_dual():
    checks=0
    for d in range(4,101):
        for k in range(2,d//2+1):
            q=d-k
            x,y,b=closed(d,k)
            u,v=x/C(d-1,k-1),y/C(d-1,k)
            D=lcm(u.denominator,v.denominator)
            U,V=int(u*D),int(v*D)
            assert U>0 and V>0
            for a in range(k+1):
                for c in range(q+1):
                    if a+c:
                        h=C(d-a-c,k-a)
                        assert h*(a*U+c*V)<=D,(d,k,a,c)
                        checks+=1
    print("independent dual integer type checks:",checks)

def verify_primal():
    cells=cases=0
    for d in range(2,11):
        for k in range(1,d):
            if k>d-k:
                continue  # literal sign reversal
            rows=list(map(frozenset,combinations(range(d),k)))
            if k==1:
                assert len(rows)==d
                continue
            q=d-k
            x,y,b=closed(d,k)
            negcoef=F(1,C(q-1,b-1))*(1 if x==1 else F(q-k,q))
            poscoef=F(1) if x==1 else F(0)
            mixcoef=F(0) if x==1 else F(1,q)
            negsets=list(map(frozenset,combinations(range(d),b)))
            total=d*poscoef+d*(d-1)*mixcoef+len(negsets)*negcoef
            assert total==d*(x+y)
            for S in rows:
                cnt=[F(0)]*d
                for i in S:
                    cnt[i]+=poscoef
                    for j in range(d):
                        if j not in S:
                            cnt[i]+=mixcoef
                            cnt[j]+=mixcoef
                for N in negsets:
                    if S.isdisjoint(N):
                        for j in N:
                            cnt[j]+=negcoef
                assert cnt==[F(1)]*d,(d,k,S,cnt)
                cells+=d
            cases+=1
    print("literal primal incidence:",cases,"slices,",cells,"cells")

def verify_monotonic():
    comparisons=0
    for d in range(4,513):
        previous=F(1)
        previous_y=None
        for k in range(2,d//2+1):
            q=d-k
            x,y,_=closed(d,k)
            val=x+y
            assert val>=previous
            # The only nontrivial equality is the last adjacent pair for even d.
            assert (val==previous)==(d%2==0 and k==d//2 and k>=3)
            if previous_y is not None:
                assert y>previous_y
            previous,previous_y=val,y
            comparisons+=1
        if d>=6:
            assert (closed(d,2)[0]==1)==(d>=12)
    print("monotonicity and equality:",comparisons,"exact slice values")

# Actual cell masks: row r has one support cell for each coordinate,
# with sign determined by whether that coordinate is selected.
ROWS=[frozenset(s) for s in combinations(range(6),2)]
FULL=(1<<(6*len(ROWS)))-1

def rect(P,N):
    assert not P&N
    mask=0
    for j,S in enumerate(ROWS):
        if P<=S and S.isdisjoint(N):
            for i in P|N:
                mask|=1<<(6*j+i)
    return mask

def matchings(V,size):
    if size==0:
        yield ()
        return
    if len(V)<2*size:
        return
    i,*tail=V
    yield from matchings(tail,size)
    for j in tail:
        for rest in matchings([v for v in tail if v!=j],size-1):
            yield ((i,j),)+rest

def union_disjoint(items):
    result=0
    for x in items:
        if result&x:
            return None
        result|=x
    return result

def verify_integral_terminal():
    V=set(range(6))
    # Enumerate all negative-only matchings, but exploit coordinate permutation
    # only for the positive double-matching and split/star labels. Any actual
    # equality configuration is carried to one such representative.
    negatives={}
    for n in range(4):
        negatives[n]={
            union_disjoint(rect(set(),set(pair)) for pair in M)
            for M in matchings(list(range(6)),n)
        }
        assert None not in negatives[n]
    split_masks={}
    for i in V:
        opts=[]
        for S in combinations(sorted(V-{i}),2):
            A=set(S);B=V-{i}-A
            opts.append(union_disjoint((rect({i},B),rect({i},A))))
        assert len(opts)==10 and None not in opts
        split_masks[i]=opts
    nodes=leaves=profiles=0
    def search(splits,idx,used,n):
        nonlocal nodes,leaves
        nodes+=1
        if idx==len(splits):
            leaves+=1
            assert (FULL^used) not in negatives[n],(splits,used,n)
            return
        for mask in split_masks[splits[idx]]:
            if not used&mask:
                search(splits,idx+1,used|mask,n)
    for m in range(4):
        paired=set(range(2*m))
        pair_masks=[]
        for i in range(0,2*m,2):
            j=i+1
            pair_masks += [rect({i,j},V-{i,j}),rect({i},{j}),rect({j},{i})]
        for s in range(7-2*m):
            n=5-s-m
            if not 0<=n<=3:
                continue
            profiles+=1
            splits=list(range(2*m,2*m+s))
            stars=V-paired-set(splits)
            used=union_disjoint(pair_masks+[rect({i},set()) for i in stars])
            if used is not None:
                search(splits,0,used,n)
    print("six-coordinate terminal:",profiles,"symmetry profiles,",nodes,"nodes,",leaves,"leaves;",
          sum(map(len,negatives.values())),"negative matchings")

def verify_balanced():
    for d,expected in [(7,(F(1),F(11,15))),
                       (9,(F(13,14),F(3,4))),
                       (11,(F(8,9),F(34,45))),
                       (13,(F(19,22),F(25,33)))]:
        k=d//2;q=d-k
        values=[(C(d-a-b,k-a)*(F(a,C(d-1,k-1))+F(b,C(d-1,k))),a,b)
                for a in range(k+1) for b in range(q+1) if a+b>=3]
        assert (max(t[0] for t in values),max(t[0] for t in values if t[1]>=2))==expected
        if d==7:
            assert [(a,b) for w,a,b in values if w==1]==[(1,2)]
    d=6;k=3
    widths=[max(w*C(d-w,k-a) for a in range(k+1) if 0<=w-a<=d-k)
            for w in range(1,d+1)]
    assert widths==[10,12,9,8,5,6]
    print("balanced width caps and four odd exceptional tables: PASS")

if __name__=="__main__":
    verify_dual()
    verify_primal()
    verify_monotonic()
    verify_integral_terminal()
    verify_balanced()
    print("PASS")
