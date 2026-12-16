#!/usr/bin/env python3
"""Exact finite part of the q=16 P5 obstruction. Python >=3.10, stdlib only.
Uses published completeness count of 21 row/column equivalence classes of
negative cubic Lehman matrices of order 16 (MPR 2019, Table 2).
Input lines: 16 row bitmasks of D followed by 16 of C, with D*C=J-I.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from pathlib import Path
import sys

N=16
FULL=(1<<N)-1
FOURS=tuple(sum(1<<j for j in c) for c in combinations(range(N),4))

def indices(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask^=bit

def transpose(rows):
    return [sum(1<<i for i in range(N) if rows[i]>>j&1) for j in range(N)]

def rooted_signature(graph,root):
    # Row and column colors are distinguished, and root is individualized.
    colors=[int(i>=N) for i in range(2*N)]
    colors[root]+=2
    trace=[]
    for _ in range(2*N):
        sig=[(colors[i],tuple(sorted(colors[j] for j in graph[i]))) for i in range(2*N)]
        # Canonical relabeling by sorted signatures, independent of vertex names.
        types=sorted(set(sig));mapping={s:i for i,s in enumerate(types)}
        trace.append(tuple(sorted(Counter(sig).items())))
        new=[mapping[s] for s in sig]
        if len(set(new))==len(set(colors)):
            return tuple(trace)
        colors=new
    raise AssertionError('color refinement did not stabilize')

def invariant(D):
    graph=[tuple(N+j for j in indices(r)) for r in D]+[tuple(indices(r)) for r in transpose(D)]
    return tuple(sorted(Counter(rooted_signature(graph,v) for v in range(2*N)).items()))

def check_pair(D,C):
    assert len(D)==len(C)==N and all(0<=r<=FULL for r in D+C)
    assert all(r.bit_count()==3 for r in D+transpose(D))
    assert all(r.bit_count()==5 for r in C+transpose(C))
    for i,r in enumerate(D):
        for j,c in enumerate(transpose(C)):
            assert (r&c).bit_count()==int(i!=j)

def tile_failures(T):
    # Relaxed possible columns H-I: any 3-subset of an allowed H-column.
    triples=sorted({s^(1<<j) for s in T for j in indices(s)})
    byrow=[[s for s in triples if s>>j&1] for j in range(N)]
    @lru_cache(None)
    def tile(left):
        if not left:return True
        best=None
        for j in indices(left):
            c=[s for s in byrow[j] if s&left==s]
            if not c:return False
            if best is None or len(c)<len(best):best=c
        return any(tile(left^s) for s in best)
    return tuple(j for j in range(N) if not tile(FULL^(1<<j)))

def forced_cliques(T):
    # All columns of H are among T, with column j containing j. A given
    # 4-set can occur at most four times. H has row sums 4.
    assert len(T)<=6 # checked for all residuals, not an assumption
    feasible=0
    for n in product(range(5),repeat=len(T)):
        if sum(n)!=N:continue
        if not all(sum(k for k,s in zip(n,T) if s>>j&1)==4 for j in range(N)):continue
        feasible+=1
        assert all(k in (0,4) for k in n)
        blocks=[s for s,k in zip(T,n) if k==4]
        assert len(blocks)==4
        assert all((a&b)==0 for a,b in combinations(blocks,2))
    assert feasible==1
    return feasible

def check_class(C):
    # A=C*P-I after matching permutation P: column j of normalized C
    # is old column p(j), and C[j,p(j)] must be 1.
    # Every exact transversal T of A corresponds to S=p(T) of size 4.
    # For each row i, |C_i cap S|=1+1_{i in T}; hence T is forced by S.
    ST=[]
    for S in FOURS:
        hits=[(r&S).bit_count() for r in C]
        if not all(h in (1,2) for h in hits):continue
        T=sum(1<<i for i,h in enumerate(hits) if h==2)
        assert T.bit_count()==4
        ST.append((S,T))
    containing=[sum(1<<k for k,(s,t) in enumerate(ST) if t>>i&1) for i in range(N)]
    compatible=[[sum(1<<k for k,(s,t) in enumerate(ST) if (t>>i&1)==(s>>j&1)) for j in range(N)] for i in range(N)]
    stats=Counter();bad_hist=Counter();p=[-1]*N
    def dfs(i,used,active):
        stats['nodes']+=1
        if any(not (active&b) for b in containing):
            stats['pruned']+=1;return
        if i==N:
            stats['covered']+=1
            T=[ST[k][1] for k in indices(active)]
            assert len(set(T))==len(T)
            # Independently check the transversal list at surviving leaves.
            A=[sum(1<<j for j in range(N) if i!=j and C[i]>>p[j]&1) for i in range(N)]
            assert set(T)=={s for s in FOURS if all((r&s).bit_count()==1 for r in A)}
            bad=tile_failures(T)
            if bad:
                stats['tile_fail']+=1;bad_hist[len(bad)]+=1;return
            stats['clique_fail']+=forced_cliques(T)
            return
        for j in indices(C[i]&~used):
            p[i]=j
            dfs(i+1,used|(1<<j),active&compatible[i][j])
    dfs(0,0,(1<<len(ST))-1)
    assert stats['covered']==stats['tile_fail']+stats['clique_fail']
    return len(ST),stats,bad_hist

def main(path):
    pairs=[]
    for l in Path(path).read_text().splitlines():
        if not l.strip() or l.startswith('#'):continue
        r=list(map(int,l.split()));assert len(r)==32
        D,C=r[:16],r[16:];check_pair(D,C);pairs.append((D,C))
    assert len(pairs)==21
    assert len({invariant(D) for D,C in pairs})==21
    print('21 verified, pairwise inequivalent negative cubic Lehman representatives')
    total=Counter()
    for k,(D,C) in enumerate(pairs):
        n,st,hist=check_class(C);total.update(st)
        print(k,n,dict(st),dict(sorted(hist.items())),flush=True)
    print('TOTAL',dict(total),flush=True)
    assert total['clique_fail']==16
    assert total['covered']==total['tile_fail']+total['clique_fail']
    print('PASS: all possible diagonal matchings excluded')
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('lehman_square16_pairs.txt'))
