#!/usr/bin/env python3
"""Finite residual orientation and trace checks for heavy/mixed star-port theorem.
Requires networkx for its graph atlas; uses exact integer arithmetic.
"""
import importlib.util
import itertools as it
import random
from pathlib import Path
import networkx as nx

spec = importlib.util.spec_from_file_location("star_support_profile", Path(__file__).with_name("star-support-profile-agent43.py"))
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)
states, compatible = mod.states, mod.compatible


def trace(allowed, capacity, full, marked, h):
    """Independently construct minimum-lattice trace decision trees."""
    nodes = set()
    count = 0
    max_depth = 0
    buckets = {}
    for S in capacity:
        buckets.setdefault(S & marked, []).append(S)
    def split(shores, depth=0):
        nonlocal count, max_depth
        A = [S for S in shores if S in allowed]
        B = [S for S in shores if S not in allowed]
        if not A or not B:
            max_depth = max(max_depth, depth)
            return
        a, b = min(capacity[S] for S in A), min(capacity[S] for S in B)
        Am = [S for S in A if capacity[S] == a]
        Bm = [S for S in B if capacity[S] == b]
        P, Q = full, 0
        for S in Am: P &= S
        for S in Bm: Q |= S
        assert P in Am and Q in Bm, (Am, Bm)
        diff = P & ~Q
        assert diff
        v = diff & -diff
        assert not v & marked
        nodes.add(v)
        count += 1
        for bit in (0, v):
            child = [S for S in shores if S & v == bit]
            aa = [capacity[S] for S in child if S in allowed]
            bb = [capacity[S] for S in child if S not in allowed]
            if aa and bb: assert min(aa)+min(bb)>a+b
            split(child, depth+1)
    for shores in buckets.values(): split(shores)
    mask = marked
    for v in nodes: mask |= v
    values = {}
    for S in capacity:
        t=S&mask
        assert t not in values or values[t]==(S in allowed)
        values[t]=S in allowed
    assert count <= 2**marked.bit_count()*(2**(2*h-1)-1)
    assert max_depth <= 2*h-1
    return len(nodes), count


def small_checks():
    rng=random.Random(4342026)
    yes=heavy=light=free_nonempty=marked_total=decisions=0
    max_mark=0; graphs=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or n>5 or not nx.is_connected(G): continue
        graphs+=1
        full=(1<<n)-1
        edges=sorted(tuple(sorted(e)) for e in G.edges())
        masks=[(1<<u)|(1<<v) for u,v in edges]
        support=states(n,edges)
        m=len(edges)
        for weights in ([3]*m,[rng.randrange(1,5) for _ in edges]):
            cap={S:sum(w for e,w in zip(masks,weights) if (S&e) not in (0,e)) for S in range(full+1)}
            deg=max(cap[1<<v] for v in range(n))
            costs=[sum(w for j,w in enumerate(weights) if J>>j&1) for J in range(1<<m)]
            min_cost={}
            for J,row in enumerate(support):
                for D,Cs in enumerate(row):
                    cost=costs[J]+D.bit_count()
                    min_cost[Cs]=min(cost,min_cost.get(Cs,10**9))
            ordered=sorted((cost,Cs) for Cs,cost in min_cost.items())
            for k in range(deg+2,max(cap.values())+2):
                cut=[S for S in cap if S&1 and S!=full and cap[S]<k]
                fixed=[full]; free=[]
                for S in cut:
                    T=full^S
                    if S.bit_count()==1: fixed.append(T)
                    elif T.bit_count()==1: fixed.append(S)
                    else: free.append((S,T))
                for choice in it.product(*free):
                    allowed=set(fixed+list(choice))
                    fam=compatible(n,allowed)
                    exact=next(cost for cost,Cs in ordered if not Cs&fam)
                    if exact<k: continue
                    yes+=1
                    F=[j for j,e in enumerate(masks) if fam>>e&1]
                    f=sum(weights[j] for j in F)
                    if f>=k: continue
                    h=k-f
                    marked=0
                    for j,e in enumerate(masks):
                        if j in F or weights[j]<3: marked|=e
                    residual={S:c-f for S,c in cap.items() if c<k and all(S&masks[j] not in (0,masks[j]) for j in F)}
                    r,c=trace(allowed,residual,full,marked,h)
                    heavy+=min(weights)>=3
                    light+=min(weights)<3
                    free_nonempty+=bool(residual)
                    marked_total+=r
                    max_mark=max(max_mark,r)
                    decisions+=c
    print('PASS small:',graphs,'graphs;',yes,'genuine orientations;',heavy,'all-heavy residual;',light,'mixed residual;',free_nonempty,'with free cuts;',decisions,'trace splits; max additional markers',max_mark)


def star_checks():
    # Build true order-k families from disjoint star eggs for multiplicity 3.
    rng=random.Random(4342027)
    found=0
    for n in (14,16,18):
        full=(1<<n)-1
        for trial in range(12):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(2**32))
            if not nx.is_connected(G): continue
            em=[(1<<u)|(1<<v) for u,v in G.edges()]
            stars=[(1<<v)|sum(1<<u for u in G[v]) for v in range(n)]
            k=13
            cap={S:3*sum(S&e not in (0,e) for e in em) for S in range(full+1) if S&1}
            allowed={full}; valid=True
            residual={0:0,full:0}
            for S,c in cap.items():
                if S==full or c>=k: continue
                T=full^S
                sa=any(B&S==B for B in stars)
                ta=any(B&T==B for B in stars)
                if sa==ta: valid=False; break
                allowed.add(S if sa else T)
                residual[S]=residual[T]=c
            if not valid: continue
            assert all(not all(e&S for S in allowed) for e in em)
            r,c=trace(allowed,residual,full,0,k)
            found+=1
            print('PASS star family:',n,'vertices;',len(residual),'free shores;',r,'markers;',c,'splits')
            if found>=5: return
    assert found

if __name__=='__main__':
    small_checks(); star_checks()
