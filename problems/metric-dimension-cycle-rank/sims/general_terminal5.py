#!/usr/bin/env python3
"""Independent exact candidate oracle for arbitrary terminal indegree.
No external packages. Finite diagnostic, not a proof.
"""
from collections import deque
from itertools import product
import random


def distances(adj, src, banned=-1):
    ds = [-1]*len(adj)
    ds[src] = 0
    Q = deque([src])
    while Q:
        v = Q.popleft()
        for w in adj[v]:
            if w != banned and ds[w] < 0:
                ds[w] = ds[v]+1
                Q.append(w)
    return ds


def biconnected(adj):
    n = len(adj)
    if n < 3 or min(map(len,adj)) < 2:
        return False
    return all(all(x>=0 or v==b for v,x in enumerate(distances(adj,(b+1)%n,b))) for b in range(n))


def gen(rng):
    # Pure tree levels can branch and have terminals at different heights.
    maxh = rng.randrange(1,5)
    widths = [1]+[rng.randrange(2,7) for _ in range(maxh)]
    levels = [[0]]
    par = [-1]
    h = [0]
    adj = [set()]
    for i,w in enumerate(widths[1:],1):
        prev = levels[-1]
        cur = []
        for _ in range(w):
            v=len(adj); u=rng.choice(prev)
            adj.append({u}); adj[u].add(v)
            par.append(u); h.append(i); cur.append(v)
        levels.append(cur)
    np=len(adj)
    sinks={}
    for L in levels[1:]:
        if len(L)<2: continue
        for _ in range(rng.randrange(1,7)):
            # Bias to high-degree terminals and cotree overlaps.
            k=rng.randrange(2,len(L)+1)
            P=rng.sample(L,k)
            z=len(adj)
            adj.append(set(P))
            for v in P: adj[v].add(z)
            sinks[z]=(P[0],tuple(P[1:]))
            h.append(h[P[0]]+1)
    return adj,np,par,h,sinks


def anc(par,h,v,j):
    while h[v]>j: v=par[v]
    assert h[v]==j
    return v


def lca_depth(par,h,a,b):
    assert h[a]==h[b]
    while a!=b: a,b=par[a],par[b]
    return h[a]


def candidate_lists(np,par,h,sinks):
    lists={}
    for z,(p,qs) in sinks.items():
        if len(qs)<2: continue
        parents=(p,)+qs; k=h[p]
        fam={}
        for q in qs:
            threshold=max([lca_depth(par,h,p,a) for a in parents if a!=p]+[lca_depth(par,h,q,a) for a in parents if a!=q])
            fam[q]=[(anc(par,h,p,j),anc(par,h,q,j)) for j in range(threshold+1,k+1)]
        d=min(lca_depth(par,h,a,b) for i,a in enumerate(qs) for b in qs[i+1:])
        e=max(lca_depth(par,h,p,q) for q in qs)
        crit=[]
        for j in range(e+1,d+2):
            x=anc(par,h,p,j); u=anc(par,h,qs[0],j-1)
            crit.append((x,u))
            for y in range(np):
                if par[y]==u and y!=x and all(anc(par,h,q,j)!=y for q in qs):
                    crit.append((x,y))
        fam[z]=crit
        lists[z]=fam
    return lists


def cotree_components(n,sinks):
    F=[set() for _ in range(n)]
    for z,(_,qs) in sinks.items():
        for q in qs:F[z].add(q); F[q].add(z)
    seen=set(); comps=[]
    for v in range(n):
        if not F[v] or v in seen:continue
        c=set([v]); Q=[v]; seen.add(v)
        while Q:
            u=Q.pop()
            for w in F[u]-seen: seen.add(w); c.add(w); Q.append(w)
        cyc=sum(len(F[u]) for u in c)//2 >=len(c)
        comps.append((c,cyc))
    return F,comps


def run(seed=50261215, attempts=18000):
    rng=random.Random(seed)
    counts=dict(valid=0,high_degree=0,local_types=0,mark_assignments=0,components=0,isolated_single=0,multi_free_exclusion=0,nontrivial_drop=0)
    for _ in range(attempts):
        adj,np,par,h,sinks=gen(rng)
        if not biconnected(adj): continue
        n=len(adj); counts['valid']+=1
        if max(map(lambda x:len(x[1]),sinks.values()))>=3:counts['high_degree']+=1
        D=[distances(adj,s) for s in range(n)]
        code=[[D[s][v]-h[v] for s in range(n)] for v in range(n)]
        assert D[0]==h
        ls=candidate_lists(np,par,h,sinks)
        def sep(pair,M):
            x,y=pair;return any(code[x][s]!=code[y][s] for s in M)
        def allsep(z,M):return all(sep(pair,M) for fam in ls[z].values() for pair in fam)
        def drs(M):return len({tuple(code[v][s] for s in M) for v in range(n)})==n
        for z, fams in ls.items():
            local=set(fams)
            for t,pairs in fams.items():
                for pair in pairs:
                    assert {s for s in local if sep(pair,[s])}=={t}, (z,t,pair)
                    counts['local_types']+=1
        F, comps=cotree_components(n,sinks)
        # Random arbitrary second gate; every binary sink is marked.
        for b in rng.sample(range(1,n),min(3,n-1)):
            base={0,b}|{z for z,(_,qs) in sinks.items() if len(qs)==1}
            # Produce all-but-one maximal components, forcing gate component all marked.
            options=[]; isolated=[]; fixed=set(base)
            for C,cyc in comps:
                zs=C&set(ls)
                if cyc or b in C:
                    opts=[C]
                    fixed|=C
                else:
                    holes=sorted(C-base)
                    if not holes: raise AssertionError('no hole')
                    opts=[C-{v} for v in holes]
                    if len(zs)==1 and len(C&set(sinks))==1:
                        z=next(iter(zs)); isolated.append((z,C))
                    elif zs:
                        # Reproduce independent multi-sink certificate, not a search.
                        w=next(w for w in C if w<np and len(F[w])>=2 and any(z in zs for z in F[w]))
                        M=C-{w}; bad=[z for z in zs if not allsep(z,M)]
                        if bad:
                            z=bad[0]; assert w in sinks[z][1]
                            M=C-{z}; counts['nontrivial_drop']+=1
                        assert all(allsep(z,M) for z in zs)
                        fixed|=M; counts['components']+=1
                    else:
                        fixed|=opts[0]
                options.append(opts)
            # Gate component must contribute a nonroot pure mark when gate is a sink.
            assert any(0<v<np for v in fixed), (b,fixed)
            for _sample in range(8):
                M=base|set().union(*(rng.choice(o) for o in options))
                # In a gate component all marks are present; nonroot pure holds.
                assert any(0<v<np for v in M)
                cand=all(allsep(z,M) for z in ls)
                assert cand==drs(M), ('candidate equivalence',adj,sinks,b,M,cand)
                counts['mark_assignments']+=1
            # Test local completion for each isolated variable with actual independently
            # resolved states for all others, plus all-vertex temporary states.
            for z,C in isolated:
                M=set(fixed)
                for t,B in isolated:
                    if t!=z:M|=B
                assert all(allsep(t,M) for t in ls if t!=z)
                wins=[hole for hole in C if allsep(z,M|(C-{hole}))]
                assert wins, ('single isolated counterexample',adj,sinks,b,z,M)
                counts['isolated_single']+=1
                # Additional random independently certified fixed assignments.
                for _sample in range(4):
                    M=set(fixed)
                    for t,B in isolated:
                        if t!=z:M|=B-{rng.choice(sorted(B))}
                    if all(allsep(t,M) for t in ls if t!=z):
                        assert any(allsep(z,M|(C-{hole})) for hole in C)
                        counts['isolated_single']+=1
            # Peel locally feasible variables until irreducible; check generalized
            # multi-free one-down and no-binary-touch conclusions for every witness.
            rem=dict(isolated); M=set(fixed)
            while rem:
                found=None
                for z,C in rem.items():
                    for hole in C:
                        if allsep(z,M|(C-{hole})):
                            found=(z,C-{hole});break
                    if found:break
                if not found:break
                z,marks=found;M|=marks;del rem[z]
            if rem:
                for z,C in rem.items():
                    for q in sinks[z][1]:
                        bad=[pair for pair in ls[z][q] if not sep(pair,M)]
                        assert bad
                        for x,y in bad:
                            i=h[x]
                            for t,(p,qs) in sinks.items():
                                k=h[p]
                                if k<i:continue
                                touched=any(anc(par,h,a,i) in (x,y) for a in (p,)+qs)
                                if touched:assert t in rem,('fixed touch in irreducible ordinary witness',z,t)
                        counts['multi_free_exclusion']+=len(bad)
            else:assert drs(M)
    print('GENERAL_TERMINAL_5_PASS',counts)

if __name__=='__main__':
    import sys
    run(attempts=int(sys.argv[1]) if len(sys.argv)>1 else 18000)
