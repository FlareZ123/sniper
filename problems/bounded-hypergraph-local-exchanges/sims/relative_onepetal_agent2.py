#!/usr/bin/env python3
"""Finite diagnostics for the relative Gallai-Edmonds one-petal construction.
Run: python relative_onepetal_agent2.py [trials] [seed]
Requires networkx. Exhaustively checks all one-for-two swaps per output.
Not a proof of the arbitrary-cardinality theorem.
"""
import itertools as it
import random, sys
from collections import Counter
import networkx as nx


def solve(sizes, raw, stats):
    n = len(sizes)
    blocks = []
    c = 0
    for s in sizes:
        blocks.append(frozenset(range(c, c+s)))
        c += s
    # Fixed geometric-edge representations, especially ambiguous singleton pairs.
    edges = {}
    for i, j, k in raw:
        mask = blocks[i] | {sorted(blocks[j])[k]}
        edges.setdefault(mask, (i, j, k))
    E = list(edges.values())
    masks = {e: blocks[e[0]] | {sorted(blocks[e[1]])[e[2]]} for e in E}
    G = nx.Graph()
    G.add_nodes_from(range(n))
    G.add_edges_from((i,j) for i,j,k in E)
    def maximum(H):
        return [tuple(sorted(e)) for e in nx.max_weight_matching(H, maxcardinality=True)]
    P = maximum(G)
    D = {i for i in G if len(maximum(G.subgraph(set(G)-{i}))) == len(P)}
    A = set().union(*(set(G[i]) for i in D)) - D if D else set()
    C = set(G)-D-A
    comps = [set(K) for K in nx.connected_components(G.subgraph(D))]
    which = {i:k for k,K in enumerate(comps) for i in K}
    stats['D_components'] += len(comps)
    stats['nontrivial_D_components'] += sum(len(K)>1 for K in comps)
    def orient(i,j):
        return next(e for e in E if {e[0],e[1]} == {i,j})
    def pairs(H):
        P1 = maximum(G.subgraph(H))
        assert 2*len(P1) == len(H)
        return [orient(i,j) for i,j in P1]
    rep = {}
    for k,K in enumerate(comps):
        for r in K:
            rep[k,r] = pairs(K-{r})
    full = {}
    for k,K in enumerate(comps):
        internal = [e for e in E if e[0] in K and e[1] in K]
        for e,f in it.combinations(internal,2):
            if e[1]!=f[1] or e[0]==f[0] or e[2]==f[2]: continue
            H = K-{e[0],e[1],f[0]}
            if 2*len(maximum(G.subgraph(H))) == len(H):
                full[k] = [e,f]+pairs(H)
                break
    stats['full_options'] += len(full)
    # slot labels: ('s',a) source, ('t',a,port) target, ('f',k) internal-full
    inward, outward = {}, {}
    for e in E:
        i,j,p=e
        if i in D and j in A: inward.setdefault((which[i],('t',j,p)), e)
        if i in A and j in D: outward.setdefault((which[j],('s',i)), e)
    role, assn = {}, {}
    for i,j in P:
        if i in A or j in A:
            a,r=(i,j) if i in A else (j,i)
            assert r in D
            e=orient(a,r)
            s=('s',a) if e[0]==a else ('t',a,e[2])
            role[a]=s[0]
            assn[which[r]]=s
    assert set(role)==A
    def unmatched(): return set(range(len(comps)))-set(assn)
    def free():
        slots={('s',a) for a in A if role[a]=='s'}
        slots |= {('t',a,p) for a in A if role[a]=='t' for p in range(sizes[a])}
        slots |= {('f',k) for k in full}
        return slots-set(assn.values())
    def adj(k,s):
        return (k,s) in inward or (k,s) in outward or s==('f',k) and k in full
    def check_roles():
        assert len(set(assn.values()))==len(assn)
        for a in A:
            S=[s for s in assn.values() if s[0]!='f' and s[1]==a]
            assert len(S)==1 if role[a]=='s' else len(S)>=1
            assert all(s[0]==role[a] for s in S)
            assert all(adj(k,s) for k,s in assn.items())
    # Orientation preference: source -> target.
    while True:
        found=None
        for k in unmatched():
            for k1,s in inward:
                if k==k1 and role[s[1]]=='s':
                    found=k,s; break
            if found: break
        if not found: break
        k,s=found; a=s[1]
        old=next(l for l,t in assn.items() if t==('s',a))
        del assn[old]; assn[k]=s; role[a]='t'
        stats['phase1_flips']+=1
        check_roles()
    # Maximal slot assignment.
    while True:
        found=next(((k,s) for k in unmatched() for s in free() if adj(k,s)),None)
        if not found: break
        k,s=found; assn[k]=s; stats['phase2_adds']+=1
    check_roles()
    def invariant():
        check_roles()
        assert not any(adj(k,s) for k in unmatched() for s in free())
        assert not any(k in unmatched() and role[s[1]]=='s' for k,s in inward)
    invariant()
    initial=set(assn.items()); permanent=set()
    while True:
        found=None
        U=unmatched(); T=free()
        for l,s in assn.items():
            for t in T:
                if not adj(l,t): continue
                for k in U:
                    if adj(k,s):
                        found=(l,s,k,t,False); break
                    if s[0]=='t' and not (t[0]!='f' and t[1]==s[1]) and (k,('s',s[1])) in outward:
                        if sum(u[0]=='t' and u[1]==s[1] for u in assn.values())==1 and not any(v in U and u[1]==s[1] for v,u in inward):
                            found=(l,s,k,t,True); break
                if found: break
            if found: break
        if not found: break
        l,s,k,t,special=found
        assert (l,s) in initial and (l,s) not in permanent
        del assn[l]
        assn[l]=t
        if special:
            role[s[1]]='s'; s=('s',s[1])
            stats['phase3_special']+=1
        else: stats['phase3_ordinary']+=1
        assn[k]=s; permanent|={(l,t),(k,s)}
        assert unmatched() < U and free() < T
        assert permanent<=set(assn.items())
        invariant()
    M=[]
    for i,j in P:
        if i in C:
            assert j in C
            M.append(orient(i,j))
    for k,K in enumerate(comps):
        s=assn.get(k)
        if s is None:
            r=min(K); M+=rep[k,r]
        elif s[0]=='f': M+=full[k]
        else:
            e=(inward if s[0]=='t' else outward)[k,s]
            r=e[0] if s[0]=='t' else e[1]
            M+=rep[k,r]+[e]
    def occupied(M):
        V=set()
        for e in M:
            assert not (V&masks[e]); V|=masks[e]
        return V
    def hits(M):
        V=occupied(M)
        return {i for i,B in enumerate(blocks) if V&B}
    def swaps(M):
        V=occupied(M)
        assert all(V&masks[e] for e in E)
        for h in M:
            rest=V-masks[h]
            new=[e for e in E if e!=h and not(rest&masks[e])]
            for e,f in it.combinations(new,2):
                if masks[e]&masks[f]: continue
                stats['swap_checks']+=1
                yield h,e,f
    while True:
        H=hits(M); choice=None
        for h,e,f in swaps(M):
            new=[g for g in M if g!=h]+[e,f]
            H1=hits(new)
            assert len(H1)==len(H) and H1==H, (sizes,raw,M,h,e,f,H,H1)
            if choice is None: choice=new
        if choice is None: break
        assert occupied(M)<=occupied(choice)
        M=choice; stats['neutral_moves']+=1
    stats['systems']+=1


def main():
    trials=int(sys.argv[1]) if len(sys.argv)>1 else 10000
    seed=int(sys.argv[2]) if len(sys.argv)>2 else 20261210
    rng=random.Random(seed); stats=Counter()
    # Vary density substantially, with small singleton cores and port scarcity.
    for _ in range(trials):
        n=rng.randrange(1,13); sizes=[rng.randrange(1,5) for i in range(n)]
        density=rng.choice([.035,.07,.12,.2,.4,.7])
        raw=[(i,j,k) for i in range(n) for j in range(n) if i!=j
             for k in range(sizes[j]) if rng.random()<density]
        rng.shuffle(raw)
        solve(sizes,raw,stats)
    print('PASS',seed,dict(sorted(stats.items())))

if __name__=='__main__': main()
