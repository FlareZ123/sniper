#!/usr/bin/env python3
"""Independent checks of bounded-pivot, rank-cutoff and conflict-graph criteria.
Uses networkx only for test graph generation. Assumes no components K1 or K2.
"""
from itertools import combinations
from collections import Counter
from random import Random
from dd2_vertex_cover_agent18 import cert_vc, brute


def subs(xs, cap=None):
    xs=tuple(xs)
    for k in range(min(len(xs), cap if cap is not None else len(xs))+1):
        for s in combinations(xs,k): yield set(s)


def data(g,A):
    V=set(range(len(g))); B=V-A
    L={x for x in V if len(g[x])==1}
    S=set().union(*(g[x] for x in L)) if L else set()
    assert all(g[x] for x in V) and not L&S
    W={x for x in S if len(g[x]&L)==1}
    R=V-(L|S); U={x for x in R if not g[x]&S}
    RA,RB=R&A,R&B; UA,UB=U&A,U&B; WA,WB=W&A,W&B
    marksA=[g[x]&RB for x in WA]; marksB=[g[x]&RA for x in WB]
    posA=[e for e in marksA if e]
    c0=len(S)+len(RA)+len(WB)+len(marksA)-len(posA)
    return RA,RB,UA,UB,posA,marksB,c0,len(W)


def alpha_h(U, edges):
    es=[set(e) for e in edges]
    for k in range(len(U),-1,-1):
        for z in combinations(U,k):
            X=set(z)
            if all(not e<=X for e in es): return k
    raise AssertionError('empty edge should have been removed')


def feasible(g,I,J,UA,UB):
    return all(g[x]&J for x in I&UA) and all(not g[y]<=I or y in J for y in UB)


def gain(I,J,ma,mb):
    return len(I)-len(J)+sum(bool(e&I) for e in mb)-sum(e<=J for e in ma)


def compressed(g,A,q,rank=True,check_rank=False):
    """Returns existence of saving >=q and (I,J) witness, if any.
    Rank precheck uses size 2q+1 subsets and counts all forced B vertices.
    """
    RA,RB,UA,UB,ma,mb,c0,w=data(g,A)
    if q<=0: return True,(set(),set())
    width=2*q+1
    if rank:
        for v in UB:
            for i0 in combinations(g[v]&UA,width):
                I=set(i0); F={y for y in UB if g[y]<=I}
                J=F|{v}
                if gain(I,J,ma,mb)>=q:
                    assert feasible(g,I,J,UA,UB)
                    return True,(I,J)
    for P in subs(RB,q):
        allowed=UA & (set().union(*(g[x] for x in P)) if P else set())
        for T in subs(RA-UA,q-len(P)):
            Q={y for y in UB-P if g[y]<=T}
            edges=[g[y]-T for y in UB-P-Q if g[y]<=T|allowed]
            assert all(edges)
            small=[e for e in edges if not rank or len(e)<=width]
            if check_rank:
                assert alpha_h(allowed,small)==alpha_h(allowed,edges),(g,A,q,P,T,small,edges)
            k=q-len(T)+len(P)+len(Q)-sum(bool(e&T) for e in mb)+sum(e<=P for e in ma)
            if k>len(allowed): continue
            k=max(0,k)
            for t0 in combinations(allowed,k):
                X=set(t0)
                if any(e<=X for e in small): continue
                I=T|X; J=P|Q
                assert feasible(g,I,J,UA,UB)
                assert gain(I,J,ma,mb)>=q
                # If an arbitrary enumerated witness is large, the theorem
                # guarantees another bounded witness; check via full enumeration.
                return True,(I,J)
    return False,None


def bounded_direct(g,A,q):
    RA,RB,UA,UB,ma,mb,c0,w=data(g,A)
    if q<=0: return True
    for I in subs(RA,2*q+len(ma)):
        for J in subs(RB,q+len(mb)):
            if feasible(g,I,J,UA,UB) and gain(I,J,ma,mb)>=q:
                return True
    return False


def pivot_endpoint(g,A):
    RA,RB,UA,UB,ma,mb,c0,w=data(g,A)
    assert all(len(g[x])>=2 for x in A) and RA==UA and not mb and c0==len(A)
    pair=Counter(tuple(sorted(g[y])) for y in UB if len(g[y])==2)
    for y in UB:
        if any(pair[tuple(sorted(e))]<2 for e in combinations(g[y],2)):
            return False
    edges=[set(e) for e in pair]
    for y in RB-UB:
        p=sum(e=={y} for e in ma)
        N=g[y]&RA
        if len(N)>=p+2 and alpha_h(N,[e for e in edges if e<=N])>=p+2:
            return False
    return True


def adj(G): return [set(G[x]) for x in range(len(G))]


def verify():
    import networkx as nx
    rng=Random(1802); cases=thresholds=pivots=0
    def check(G,A, rank_audit=False, direct=True):
        nonlocal cases,thresholds,pivots
        g=adj(G); RA,RB,UA,UB,ma,mb,c0,w=data(g,A)
        val=brute(g) if len(g)<=11 else cert_vc(g,A)
        assert val<=c0
        # All positive q up to the two endpoint thresholds, plus extra
        # thresholds to stress the compression even away from endpoint.
        tests={c0-len(A), c0-len(A)+1, 1, 2, min(4,len(RA)+1)}
        for q in tests:
            expected=val<=c0-q
            ans,_=compressed(g,A,q,rank=True,check_rank=rank_audit)
            ans2,_=compressed(g,A,q,rank=False)
            assert ans==ans2==expected,(G.edges,A,c0,val,q,ans,ans2)
            if direct:
                assert bounded_direct(g,A,q)==expected,(G.edges,A,c0,val,q)
            thresholds+=1
        if all(len(g[x])>=2 for x in A):
            assert pivot_endpoint(g,A)==(val==len(A)),(G.edges,A,val)
            pivots+=1
        cases+=1
    # Complete labeled smaller bipartite orders (including disconnected,
    # excluding only K1 and K2 components) and full 4x4 for pivot-only checks.
    for a in range(1,4):
        for b in range(a,5):
            for mask in range(1<<(a*b)):
                G=nx.Graph(); G.add_nodes_from(range(a+b)); A=set(range(a))
                G.add_edges_from((i,a+j) for i in range(a) for j in range(b) if mask>>(i*b+j)&1)
                if any(len(C)<3 for C in nx.connected_components(G)): continue
                check(G,A,rank_audit=True)
    print('small exhaustive graphs',cases,'threshold tests',thresholds,'pivot tests',pivots,flush=True)
    p4=0
    for mask in range(1<<16):
        if any(((mask>>(4*i))&15).bit_count()<2 for i in range(4)): continue
        G=nx.Graph(); G.add_nodes_from(range(8)); A=set(range(4))
        G.add_edges_from((i,4+j) for i in range(4) for j in range(4) if mask>>(4*i+j)&1)
        if any(len(C)<3 for C in nx.connected_components(G)): continue
        val=brute(adj(G))
        assert pivot_endpoint(adj(G),A)==(val==4)
        p4+=1
    print('4x4 certified-side exhaustive graphs',p4,flush=True)
    # Mixed random graph generator: explicit weak/strong leaf attachments on both
    # sides, irregular residual edges and support-support edges.
    random_cases=0
    for _ in range(800):
        a,b=rng.randrange(2,7),rng.randrange(2,7)
        G=nx.Graph(); G.add_nodes_from(range(a+b)); A=set(range(a)); B=set(range(a,a+b))
        p=rng.choice([.2,.35,.55,.8]);
        for x in A:
            for y in B:
                if rng.random()<p: G.add_edge(x,y)
        for i in range(rng.randrange(4)):
            side=A if rng.randrange(2) else B
            u=rng.choice(sorted(side)); l=len(G); G.add_edge(u,l)
            (B if side is A else A).add(l)
            if rng.randrange(4)==0:
                l=len(G); G.add_edge(u,l); (B if side is A else A).add(l)
        if any(len(C)<3 for C in nx.connected_components(G)): continue
        if len(A)>len(B): A,B=B,A
        check(G,A,rank_audit=True,direct=len(G)<=11)
        random_cases+=1
    print('random mixed graphs',random_cases,'total threshold checks',thresholds,'all pivots',pivots+p4,'PASS',flush=True)


if __name__=='__main__': verify()
