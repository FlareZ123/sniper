"""Exact diagnostics for paired-seed split-graph domatic construction.
Run: python paired_seeds_agent2.py.  Standard library only.
"""
from fractions import Fraction
from itertools import permutations
from math import comb
from random import Random
from collections import defaultdict


def tail(H, a, b, q):
    """Pr[Hypergeom(H,b,a)>=q], exact."""
    if q <= max(0, a+b-H): return Fraction(1)
    if q > min(a,b): return Fraction(0)
    return Fraction(sum(comb(b,j)*comb(H-b,a-j)
                        for j in range(q,min(a,b)+1)), comb(H,a))


def risk(patterns, forbidden, h, R, s0, d, pairs):
    m=2*h
    L=set(range(h)); U=set(range(h,m))
    for i,j in pairs:
        L.remove(i); U.remove(j)
    H=len(L)
    val=Fraction(sum((i,j) in forbidden for i,j in pairs),8*R*s0)
    if H:
        val+=Fraction(sum((i,j) in forbidden for i in L for j in U),H*8*R*s0)
    for S in patterns:
        s=len(S)
        if s<=s0: continue
        c=sum(i in S and j in S for i,j in pairs)
        q=s*(d+s)//(R*m)+1-c
        val+=tail(H,len(L&S),len(U&S),q)
    return val


def pairing(patterns, h, R, s0, d):
    m=2*h
    terminal=set(range(max(0,m-2*s0),m))
    forbidden={(i,j) for S in patterns if len(S)<=s0
               for i in S if i<h and i not in terminal
               for j in S if j>=h and j not in terminal}
    for i in range(m):
        assert sum(i in e for e in forbidden)<=2*R*s0
    initial=risk(patterns,forbidden,h,R,s0,d,[])
    if initial>=1: return None
    pairs=[]
    unused=set(range(h,m))
    last=initial
    for i in range(h):
        value,j=min((risk(patterns,forbidden,h,R,s0,d,pairs+[(i,j)]),j)
                    for j in unused)
        assert value<=last
        last=value
        pairs.append((i,j)); unused.remove(j)
    assert last<1
    assert sum(e in forbidden for e in pairs)<8*R*s0
    kept=[(i,j) for i,j in pairs if i not in terminal and j not in terminal
          and (i,j) not in forbidden]
    for S in patterns:
        assert R*m*sum(i in S and j in S for i,j in kept)<=len(S)*(d+len(S))
    assert len(kept)>=h-(2+8*R)*s0
    return kept


def construct(rows, n, R, h, s0):
    cols=[{x for x,row in enumerate(rows) if i in row} for i in range(n)]
    order=sorted(range(n),key=lambda i:-len(cols[i]))
    cols=[cols[i] for i in order]
    assert all(len(cols[j]-cols[i])<=R for i in range(n) for j in range(i+1,n))
    m=2*h; delta=min(map(len,rows)); d=delta-m
    assert d>=0 and R*h<delta
    patterns=[frozenset(i for i in range(m) if x not in cols[i]) for x in range(len(rows))]
    assert len(set(patterns))<=R*comb(m,2)+m+1
    pairs=pairing(set(patterns),h,R,s0,d)
    if pairs is None or not pairs: return None
    neigh=[tuple(i for i in range(m,n) if x in cols[i]) for x in range(len(rows))]
    demand=[(x,j) for x,S in enumerate(patterns) for j,(a,b) in enumerate(pairs) if a in S and b in S]
    loads=defaultdict(Fraction)
    for x,j in demand:
        assert neigh[x]
        for v in neigh[x]: loads[v]+=Fraction(1,len(neigh[x]))
    assert all(z<=1 for z in loads.values())
    match={}
    def augment(k,seen):
        x,j=demand[k]
        for v in neigh[x]:
            if v in seen: continue
            seen.add(v)
            if v not in match or augment(match[v],seen):
                match[v]=k
                return True
        return False
    for k in range(len(demand)): assert augment(k,set())
    colors=[0]*n
    for j,(a,b) in enumerate(pairs): colors[a]=colors[b]=j
    for v,k in match.items(): colors[v]=demand[k][1]
    for x in range(len(rows)):
        assert {colors[i] for i in range(n) if x in cols[i]}==set(range(len(pairs)))
    return len(pairs),len(demand)


def main():
    rng=Random(2550)
    # Check every hypergeometric probability for H<=6 against permutations.
    checked=0
    for H in range(1,7):
        P=list(permutations(range(H)))
        for a in range(H+1):
            for b in range(H+1):
                obs=[sum(p[i]<b for i in range(a)) for p in P]
                for q in range(-1,H+2):
                    assert tail(H,a,b,q)==Fraction(sum(v>=q for v in obs),len(P))
                    checked+=1
    # Random ordered incidence systems with columns of rank <= R over a
    # nested backbone; also near-complete columns with <=R missing rows.
    trials=success=demands=colors=0
    for R in range(2,7):
        for _ in range(40):
            n=rng.randrange(12,35); k=rng.randrange(4,10)
            if rng.randrange(2):
                cols=[set(range(k))-set(rng.sample(range(k),rng.randrange(min(R,k)+1))) for i in range(n)]
            else:
                base=[rng.randrange(k+1) for i in range(n)]
                base.sort(reverse=True)
                cols=[set(range(t))|set(rng.sample(range(k),rng.randrange(min(R,k)+1))) for t in base]
                # reject if sorting by cardinality breaks one-sided condition
                C=sorted(cols,key=lambda x:-len(x))
                if any(len(C[j]-C[i])>R for i in range(n) for j in range(i+1,n)): continue
            rows=[{i for i in range(n) if x in cols[i]} for x in range(k)]
            delta=min(map(len,rows))
            h=min((delta-1)//R,(delta-1)//2,9)
            if h<3: continue
            s0=rng.randrange(1,max(2,h//2))
            trials+=1
            ans=construct(rows,n,R,h,s0)
            if ans is not None:
                success+=1; colors+=ans[0]; demands+=ans[1]
    # Missing-one family with large multiplicities, and asymmetric patterns
    # deliberately creating residual demands.
    for k in range(3,8):
        for t in (3,5,8):
            n=k*t
            rows=[{v for v in range(n) if v//t!=x} for x in range(k)]
            h=min((n-t-1)//2,12)
            trials+=1
            ans=construct(rows,n,2,h,1)
            if ans is not None:
                success+=1; colors+=ans[0]; demands+=ans[1]
    # Force missing seed pairs by putting more than h copies of one
    # missing-one type first, with sufficient tail degree for its row.
    for h in range(5,13):
        for extra in range(1,4):
            for d0 in (3,6,9):
                sizes=[h+extra,h+extra,h+d0]
                n=sum(sizes)
                cuts=[0,sizes[0],sizes[0]+sizes[1],n]
                rows=[set(range(n))-set(range(cuts[i],cuts[i+1])) for i in range(3)]
                delta=min(map(len,rows))
                if delta<=2*h: continue
                trials+=1
                ans=construct(rows,n,2,h,1)
                if ans is not None:
                    success+=1; colors+=ans[0]; demands+=ans[1]
    print('Exact hypergeometric probabilities:',checked)
    print('Incidence systems attempted:',trials,'successful:',success)
    print('Verified colors:',colors,'residual Hall demands:',demands)
    assert success>0 and demands>0

if __name__=='__main__': main()
