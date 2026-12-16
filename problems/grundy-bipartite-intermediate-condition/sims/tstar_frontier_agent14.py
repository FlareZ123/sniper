#!/usr/bin/env python3
"""Exact T* degree-split, mixed-core and order-frontier regressions.
Python 3, NetworkX for atlas and bipartiteness only. All DP counts exact.
"""
from functools import lru_cache
from itertools import combinations, permutations
import random
import networkx as nx

def subsets(seq):
    seq=tuple(seq)
    for r in range(len(seq)+1):yield from map(set,combinations(seq,r))

def literal_Tstar(N,A):
    B=set(N)-A
    for W in subsets(B):
        K=set().union(*(N[w] for w in W))&A
        for U in map(set,combinations(K,len(W))):
            if set().union(*(N[a] for a in U))-set().union(*(N[a] for a in K-U)):
                return False
    return True

def degree_test(N):
    for k in range(len(N)+1):
        B={b for b in N if len(N[b])>k}
        if len(B)!=k:continue
        A=set(N)-B
        if any(N[a]&A for a in A):return None
        S={b:N[b]&A for b in B}
        if any(len(S[b])<=k for b in B):return None
        for b in B:
            for W in subsets(B):
                c=len(S[b]&set().union(*(S[w] for w in W)))
                if 0<c<=len(W):return None
        return A
    return None

def exact_weighted(k,groups,core):
    masks=tuple(R for R,_ in groups); M=tuple(m for _,m in groups)
    ind=tuple(sum(1<<i for i,R in enumerate(masks) if R>>b&1) for b in range(k))
    @lru_cache(None)
    def dp(c,A):
        best=0
        for i,R in enumerate(masks):
            if not (A>>i&1):best=max(best,M[i]+dp(c|R,A|(1<<i)))
            elif R&~c:best=max(best,1+dp(c|R,A))
        for b in range(k):
            d=c|core[b]|(1<<b); B=A|ind[b]
            if d!=c or B!=A:best=max(best,1+dp(d,B))
        return best
    return dp(0,0)

def full_closed(k,groups,core):
    N=[(1<<b)|core[b] for b in range(k)];idx=k
    for R,m in groups:
        for a in range(idx,idx+m):
            N.append(R|(1<<a))
            for b in range(k):
                if R>>b&1:N[b]|=1<<a
        idx+=m
    return N

def direct_dp(N):
    @lru_cache(None)
    def dp(c):return max((1+dp(c|v) for v in N if v&~c),default=0)
    return dp(0)

def tstar_groups(k,groups):
    for b in range(k):
        if sum(m for R,m in groups if R>>b&1)<=k:return False
        for W in range(1,1<<k):
            c=sum(m for R,m in groups if R>>b&1 and R&W)
            if 0<c<=W.bit_count():return False
    return True

def mixed_dp(k,groups,core):
    overlap=[0]*k
    for R,m in groups:
        for b in range(k):
            if R>>b&1:overlap[b]|=R
    F=[core[b]&~overlap[b] for b in range(k)]
    J=[core[b]|overlap[b]|(1<<b) for b in range(k)]
    @lru_cache(None)
    def dp(D):
        return max((1+dp(D|J[b]) for b in range(k) if F[b]&~D),default=0)
    t=dp(0);D=0;arcs=[]
    while dp(D):
        b=next(b for b in range(k) if F[b]&~D and 1+dp(D|J[b])==dp(D))
        w=((F[b]&~D)&-(F[b]&~D)).bit_length()-1
        arcs.append((b,w));D|=J[b]
    return t,arcs,overlap

def lower(k,t):
    if not t:return 2*k+1 if k else 1
    r=(k-1)//(k-t)
    return (r+2)*k+r+1

def certificate(k,groups,core,t,arcs,overlap):
    n=k+sum(m for R,m in groups)
    assert len(arcs)==t and len({b for b,w in arcs})==t and len({w for b,w in arcs})==t
    out=dict(arcs);ind={w for b,w in arcs};paths=[]
    for b in range(k):
        if b in ind:continue
        P=[b]
        while P[-1] in out:
            P.append(out[P[-1]]);assert len(P)<=k
        paths.append(P)
    assert len(paths)==k-t and sum(map(len,paths))==k
    assert all(not (overlap[b]>>w&1) for P in paths for b,w in combinations(P,2))
    assert n>=lower(k,t)
    if t:assert n>=6*t+2

def core_graph(k,E):
    core=[0]*k
    for b,c in E:core[b]|=1<<c;core[c]|=1<<b
    return core

def extremal(k,t,pad=0):
    d=k-t;r=(t+d-1)//d;v=0;groups=[0]*(r+1);E=[]
    for j in range(d):
        ell=t//d+(j<t%d)
        for h in range(ell+1):
            groups[h]|=1<<v
            if h:E.append((v-1,v))
            v+=1
    assert v==k and all(groups)
    return [(R,k+1+(pad if i==0 else 0)) for i,R in enumerate(groups)],core_graph(k,E)

def main():
    atlas=0;atlas_tstar=0;atlas_positive=0;atlas_general=0
    for G in nx.graph_atlas_g():
        N={v:set(G[v]) for v in G};sets=[S for S in subsets(G) if all(not (N[a]&S) for a in S)]
        alpha=max(map(len,sets));maxima=[S for S in sets if len(S)==alpha]
        direct=all(literal_Tstar(N,A) for A in maxima);A=degree_test(N)
        assert direct==(A is not None),(G.edges(),maxima,A)
        atlas+=1
        if not direct:continue
        atlas_tstar+=1;atlas_general+=not nx.is_bipartite(G)
        assert len(maxima)==1 and A==maxima[0]
        B=sorted(set(G)-A);k=len(B);pos={b:i for i,b in enumerate(B)}
        D={}
        for a in A:
            R=sum(1<<pos[b] for b in N[a]);D[R]=D.get(R,0)+1
        groups=list(D.items());core=[sum(1<<pos[w] for w in N[b] if w in pos) for b in B]
        t,arcs,ov=mixed_dp(k,groups,core)
        g=direct_dp([sum(1<<w for w in N[b]|{b}) for b in sorted(G)])
        assert g==alpha+t
        atlas_positive+=t>0
    rng=random.Random(141202);random_cases=0;nonuniform=0;nonbip_core=0;brute=0
    for k in range(1,9):
        for it in range(160):
            masks={rng.randrange(1,1<<k) for _ in range(rng.randrange(1,min(9,1<<k)+1))}
            for b in range(k):
                if not any(R>>b&1 for R in masks):masks.add(1<<b)
            if len(masks)>11:continue
            groups=[(R,rng.randint(1,k+3) if it%3==0 else k+1+rng.randrange(3)) for R in sorted(masks)]
            if not tstar_groups(k,groups):continue
            E=[(b,c) for b,c in combinations(range(k),2) if rng.random()<.45];core=core_graph(k,E)
            t,arcs,ov=mixed_dp(k,groups,core)
            g=exact_weighted(k,groups,core);assert g==sum(m for R,m in groups)+t
            certificate(k,groups,core,t,arcs,ov);random_cases+=1;nonuniform+=it%3==0
            H=nx.Graph();H.add_nodes_from(range(k));H.add_edges_from(E);nonbip_core+=not nx.is_bipartite(H)
            N=full_closed(k,groups,core)
            if len(N)<=16:assert direct_dp(N)==g;brute+=1
    constructions=0;weighted=0
    for k in range(1,17):
        for t in range(k):
            for pad in (0,1,7):
                groups,core=extremal(k,t,pad)
                q,arcs,ov=mixed_dp(k,groups,core);assert q==t
                assert k+sum(m for R,m in groups)==lower(k,t)+pad
                certificate(k,groups,core,t,arcs,ov);constructions+=1
                if k<=8:assert exact_weighted(k,groups,core)==sum(m for R,m in groups)+t;weighted+=1
    equality=0;uniques=0;eq_nonbip=0
    for t in range(1,5):
        k=2*t;groups=[((1<<t)-1,k+1),(((1<<t)-1)<<t,k+1)]
        cross=[(a,b) for a in range(t) for b in range(t,k)]
        within=[(a,b) for a,b in combinations(range(k),2) if (a<t)==(b<t)]
        for trial in range(1<<(t*t)) if t<=3 else range(400):
            X=trial if t<=3 else rng.randrange(1<<(t*t))
            E=[e for i,e in enumerate(cross) if X>>i&1]
            E.extend(e for e in within if rng.random()<.5)
            C=core_graph(k,E);q,arcs,ov=mixed_dp(k,groups,C)
            matchings=sum(all(C[a]>>(t+p[a])&1 for a in range(t)) for p in permutations(range(t)))
            assert (q==t)==(matchings==1),(t,X,q,matchings)
            if q==t:
                assert k+sum(m for R,m in groups)==6*q+2
                uniques+=1;H=nx.Graph();H.add_nodes_from(range(k));H.add_edges_from(E);eq_nonbip+=not nx.is_bipartite(H)
            equality+=1
    print('equality:',equality,'two-block tests;',uniques,'unique perfect matchings;',eq_nonbip,'nonbipartite equality cores')
    print('PASS',atlas,'atlas graphs;',atlas_tstar,'T*;',atlas_general,'nonbipartite T*;',atlas_positive,'atlas positive gaps;',random_cases,'arbitrary-core T* cases;',nonuniform,'nonuniform;',nonbip_core,'nonbipartite cores;',brute,'uncompressed comparisons;',constructions,'sharp constructions;',weighted,'weighted construction checks')
if __name__=='__main__':main()
