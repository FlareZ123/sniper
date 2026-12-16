#!/usr/bin/env python3
"""Independent exact regression for Agent14 Grundy boundary / T* results.
Requires Python 3 and NetworkX. All computations are integer / combinatorial.
"""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx

def subsets(seq):
    seq = tuple(seq)
    for r in range(len(seq)+1):
        yield from map(set, combinations(seq,r))

def neighborhoods(G):
    return {v:set(G[v]) for v in G}

def union(N,S):
    return set().union(*(N[v] for v in S))

def independent_sets(G):
    for S in subsets(G):
        if all(not (set(G[v]) & S) for v in S):
            yield S

def exact_grundy(G):
    vs=list(G); bit={v:1<<i for i,v in enumerate(vs)}
    closed=[bit[v]|sum(bit[w] for w in G[v]) for v in vs]
    @lru_cache(None)
    def dp(covered):
        return max((1+dp(covered|c) for c in closed if c & ~covered),default=0)
    return dp(0)

def exposed(N,P):
    P=set(P)
    while P:
        witnesses=[(N[z]|{z}) & P for z in N]
        v=next((next(iter(s)) for s in witnesses if len(s)==1),None)
        if v is None: return False
        P.remove(v)
    return True

def boundary_formula(G,A):
    N=neighborhoods(G); B=set(G)-A; best=0; D=True
    for W in subsets(B):
        K=union(N,W)
        for X in subsets(K):
            if exposed(N,W|X):
                best=max(best,len(W)+len(X)-len(K))
                U=K-X
                if W and len(U)==len(W) and union(N,U)-(union(N,X)|W):
                    D=False
    return len(A)+best,D

def literal_Tstar(N,A):
    B=set(N)-A
    for W in subsets(B):
        K=union(N,W)&A
        for U in map(set,combinations(K,len(W))):
            if union(N,U)-union(N,K-U): return False
    return True

def flow_Tstar(N,A):
    B=set(N)-A; k=len(B); S={b:N[b]&A for b in B}
    if any(len(S[b])<=k for b in B): return False
    for b in B:
        C={w for w in B if S[b]&S[w]}
        M=len(C)+len(S[b])+1
        for w0 in C:
            F=nx.DiGraph()
            for w in C:
                F.add_edge('s',('l',w),capacity=M if w==w0 else 1)
                for a in S[b]&S[w]: F.add_edge(('l',w),('r',a),capacity=M)
            for a in S[b]: F.add_edge(('r',a),'t',capacity=1)
            if nx.minimum_cut_value(F,'s','t')<k+1: return False
    return True

def augmented_core_dp(p,q,edges):
    # Covered-set DP, quotienting the k+1 exchangeable A vertices per side.
    k=p+q; full=(1<<k)-1; L=(1<<p)-1; R=full^L; m=k+1
    nb=[1<<i for i in range(k)]
    for i,j in edges:
        nb[i]|=1<<(p+j); nb[p+j]|=1<<i
    @lru_cache(None)
    def dp(c,a,b):
        moves=[]
        if a<m or L&~c: moves.append((c|L,min(m,a+1),b))
        if b<m or R&~c: moves.append((c|R,a,min(m,b+1)))
        for i in range(k):
            moves.append((c|nb[i],m if i<p else a,m if i>=p else b))
        return max((1+dp(*x) for x in moves if x!=(c,a,b)),default=0)
    return dp(0,0,0)

def unique_matching(p,q,edges):
    # Independent exhaustive enumeration of matching endpoints and permutations.
    from itertools import permutations
    edges=set(edges)
    for r in range(min(p,q),0,-1):
        for L in combinations(range(p),r):
            for R in combinations(range(q),r):
                count=sum(all((i,j) in edges for i,j in zip(L,P)) for P in permutations(R))
                if count==1: return r
    return 0

def main():
    atlas=0; tf=0; small_counterexamples=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G) or not nx.is_bipartite(G): continue
        I=list(independent_sets(G)); alpha=max(map(len,I)); maxima=[A for A in I if len(A)==alpha]
        g=exact_grundy(G); atlas+=1
        A,B=map(set,nx.bipartite.sets(G))
        for S in (A,B):
            val,D=boundary_formula(G,S)
            assert val==g and D==(g==len(S)),(G.edges(),val,D,g,len(S))
        for A in maxima:
            N=neighborhoods(G); direct=literal_Tstar(N,A)
            assert direct==flow_Tstar(N,A),(G.edges(),A)
            if direct:
                tf+=1
                assert len(maxima)==1
                assert (g==alpha)==all(not (N[b]&(set(G)-A)) for b in set(G)-A)
                if g>alpha: small_counterexamples+=1
    assert small_counterexamples==0
    G=nx.Graph([(0,1)]+[(0,i) for i in (2,3,4)]+[(1,i) for i in (5,6,7)])
    A=set(range(2,8)); assert literal_Tstar(neighborhoods(G),A) and exact_grundy(G)==7
    cases=0
    for p in range(1,4):
        for q in range(1,4):
            all_edges=[(i,j) for i in range(p) for j in range(q)]
            for E in subsets(all_edges):
                assert augmented_core_dp(p,q,E)==2*(p+q+1)+unique_matching(p,q,E),(p,q,E)
                cases+=1
    rng=random.Random(141201); flowcases=0
    for k in range(2,5):
        for _ in range(100):
            A=set(range(k,2*k+4)); B=set(range(k)); N={v:set() for v in A|B}
            for b in B:
                for a in rng.sample(sorted(A),rng.randint(k+1,len(A))):
                    N[a].add(b); N[b].add(a)
            assert literal_Tstar(N,A)==flow_Tstar(N,A)
            flowcases+=1
    print(f'PASS: {atlas} connected bipartite atlas graphs, {tf} T* instances, unique 8-vertex witness checked, {cases} core matrices, {flowcases} seeded flow cases')

if __name__=='__main__': main()
