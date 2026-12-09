#!/usr/bin/env python3
"""Independent exact regression checks for the one-subdivision MaxMinTaRDiS theorem.
Python stdlib only. Run: python3 subdivision_maxmin_check.py
"""
from itertools import combinations, permutations, product
from random import Random
from functools import lru_cache

rng = Random(20261202)


def subdiv(n, E):
    return [(v, n+i) for i, e in enumerate(E) for v in e]


def masks(n, E, order, nonstrict=False):
    """For each target, mask of all single-vertex seeds that can reach it."""
    m = [1 << i for i in range(n)]
    for batch in order:
        if nonstrict:
            changed = True
            while changed:
                changed = False
                for i in batch:
                    u,v = E[i]; uv = m[u] | m[v]
                    if m[u] != uv or m[v] != uv:
                        m[u] = m[v] = uv; changed = True
        else:
            old = m[:]
            for i in batch:
                u,v = E[i]; m[u] |= old[v]; m[v] |= old[u]
    return m


def minseed(ms, allowed):
    for k in range(len(allowed)+1):
        for C in combinations(allowed,k):
            b = sum(1 << x for x in C)
            if all(b & t for t in ms): return k
    raise AssertionError('no cover')


def fixed_formula(n, E, times):
    arcs = []
    first = [float('inf')] * n
    idx = [None] * n
    for i, (u,v) in enumerate(E):
        s,t = times[2*i:2*i+2]
        if s>t: u,v,s,t = v,u,t,s
        assert s<t
        arcs.append((u,v,s,t))
        if t < first[v]: first[v],idx[v] = t,i
    Z = {v for v in range(n) if idx[v] is None}
    B = [(u,v) for v in range(n) if idx[v] is not None
         for u,_,s,t in [arcs[idx[v]]] if first[u]>s and u not in Z]
    for k in range(len(Z),n+1):
        for C in combinations([v for v in range(n) if v not in Z],k-len(Z)):
            U=set(C)
            if all(u in U or v in U for u,v in B): return k
    raise AssertionError


def orientation_opt(n,E):
    best=0; cases=0
    for bits in product(range(2),repeat=len(E)):
        inc=[[] for _ in range(n)]
        for (u,v),b in zip(E,bits):
            if b: u,v=v,u
            inc[v].append(u)
        Z = {v for v in range(n) if not inc[v]}
        V = [v for v in range(n) if v not in Z]
        for preds in product(*(inc[v] for v in V)):
            B=[(u,v) for u,v in zip(preds,V) if u not in Z]
            for k in range(len(V)+1):
                if any(all(u in C or v in C for u,v in B) for C in map(set,combinations(V,k))):
                    best=max(best,len(Z)+k); break
            cases+=1
    return best,cases


def all_matchings(n,E):
    def go(i,used,M):
        if i==len(E):
            yield M,used; return
        yield from go(i+1,used,M)
        u,v=E[i]; b=(1<<u)|(1<<v)
        if not (used & b): yield from go(i+1,used|b,M+(i,))
    yield from go(0,0,())


def minmax(n,E):
    best=None
    for M,used in all_matchings(n,E):
        if all(used & ((1<<u)|(1<<v)) for u,v in E):
            if best is None or len(M)<len(best): best=M
    assert best is not None
    return best


def packing_opt(n,E):
    """Exhaustive independent set + disjoint matching + odd cycle packing."""
    N=[0]*n
    for u,v in E: N[u]|=1<<v; N[v]|=1<<u
    odd=set()
    def dfs(start,v,seen):
        for w in range(start,n):
            if not (N[v]>>w&1): continue
            if w==start:
                if seen.bit_count()>=3 and seen.bit_count()%2: odd.add(seen)
            elif not seen>>w&1: dfs(start,w,seen|1<<w)
    for v in range(n): dfs(v,v,1<<v)
    pieces=[((1<<u)|(1<<v),1) for u,v in E]+[(s,(s.bit_count()+1)//2) for s in odd]
    @lru_cache(None)
    def rec(available):
        if not available:return 0
        l=available&-available
        out=rec(available^l)
        for p,val in pieces:
            if p&l and p&available==p: out=max(out,val+rec(available^p))
        return out
    best=0
    for S in range(1<<n):
        if all(not(S>>u&1 and S>>v&1) for u,v in E):
            best=max(best,S.bit_count()+rec(((1<<n)-1)^S))
    return best


def happy_four(n,E,M):
    """Explicit four-slot realization using a maximal matching; supports isolates."""
    H=subdiv(n,E); N=n+len(E)
    used={u for i in M for u in E[i]}; Z=set(range(n))-used
    assert all(not(u in Z and v in Z) for u,v in E)
    P=Z|{n+i for i in M}
    early=[[] for _ in range(N)]; adj=[[] for _ in range(N)]
    for j,(u,v) in enumerate(H):
        if u in P or v in P:
            assert (u in P)!=(v in P)
            c=u if u in P else v
            early[c].append(j)
        else:
            adj[u].append((v,j)); adj[v].append((u,j))
    assert max(map(len,adj),default=0)<=2
    comp=[-1]*N; comps=[]
    for v in range(N):
        if comp[v]!=-1 or not adj[v]:continue
        c=len(comps); q=[v]; comp[v]=c
        for x in q:
            for y,j in adj[x]:
                if comp[y]<0:comp[y]=c;q.append(y)
        comps.append(q)
    choice={}; owner={}
    def augment(z,seen):
        for j in early[z]:
            u,v=H[j]; x=v if u==z else u
            assert len(adj[x])==1
            c=comp[x]
            if c in seen:continue
            seen.add(c)
            if c not in owner or augment(owner[c],seen):
                owner[c]=z; choice[z]=j; return True
        return False
    for z in sorted(Z):
        if len(early[z])==3: assert augment(z,set())
    colors=[0]*len(H); forced={}
    for c,edges in enumerate(early):
        if c in choice:
            j=choice[c]; colors[j]=3
            u,v=H[j]; x=v if u==c else u
            assert adj[x] and comp[x] not in forced
            forced[comp[x]]=x
            for col,k in enumerate(e for e in edges if e!=j): colors[k]=col+1
        else:
            for col,j in enumerate(edges): colors[j]=col+1
    for c,V in enumerate(comps):
        start=forced.get(c,next((v for v in V if len(adj[v])==1),V[0]))
        v=start; prev=-1; col=4 if c in forced else 3
        while True:
            nxt=[(w,j) for w,j in adj[v] if j!=prev and not colors[j]]
            if not nxt:break
            w,j=nxt[0];colors[j]=col;prev=j;v=w;col=7-col
    for v in range(N):
        cs=[colors[j] for j,e in enumerate(H) if v in e]
        assert len(set(cs))==len(cs) and all(1<=c<=4 for c in cs),(E,M,colors,v)
    batches=[[j for j,c in enumerate(colors) if c==t] for t in range(1,5)]
    ms=masks(N,H,batches)
    seen=0
    for v in P:
        assert not(ms[v]&seen),(E,M,colors,P,v)
        seen|=ms[v]
    return len(P),ms


def main():
    graphs=orient_cases=sched=allseed=packing_cases=happy=0
    for n in range(1,5):
        edges=list(combinations(range(n),2))
        for mask in range(1<<len(edges)):
            E=[e for i,e in enumerate(edges) if mask>>i&1]
            H=subdiv(n,E); N=n+len(E); m=len(H)
            opt,c=orientation_opt(n,E);orient_cases+=c
            assert opt==packing_opt(n,E),(n,E,opt,packing_opt(n,E))
            packing_cases+=1;graphs+=1
            orders=permutations(range(m)) if m<=6 else (rng.sample(range(m),m) for _ in range(200))
            best=0
            for order in orders:
                times=[0]*m
                for t,j in enumerate(order): times[j]=t
                ms=masks(N,H,[[j] for j in order]); got=minseed(ms,range(n))
                assert got==fixed_formula(n,E,times),(n,E,times,got)
                if sched%31==0 or m<=4:
                    assert got==minseed(ms,range(N));allseed+=1
                best=max(best,got);sched+=1
            assert best<=opt and (m>6 or best==opt),(n,E,best,opt)
    for i in range(500):
        n=rng.randrange(2,9); a=rng.randrange(1,n)
        E0=list(product(range(a),range(a,n)));rng.shuffle(E0)
        d=[0]*n;E=[]
        for u,v in E0:
            if d[u]<3 and d[v]<3 and rng.random()<.65:
                E.append((u,v));d[u]+=1;d[v]+=1
        M=minmax(n,E);expect=n-len(M)
        p,ms=happy_four(n,E,M);assert p==expect==minseed(ms,range(n)),(n,E,M,p)
        happy+=1
        if len(E)<=8:
            o,c=orientation_opt(n,E);orient_cases+=c;assert o==expect
        assert packing_opt(n,E)==expect;packing_cases+=1
        for _ in range(10):
            H=subdiv(n,E);order=rng.sample(range(len(H)),len(H));times=[0]*len(H)
            for t,j in enumerate(order):times[j]=t
            ms=masks(n+len(E),H,[[j] for j in order])
            assert minseed(ms,range(n))==fixed_formula(n,E,times);sched+=1
    for i in range(500):
        n=rng.randrange(10,100); a=rng.randrange(1,n); e=list(product(range(a),range(a,n)));rng.shuffle(e)
        d=[0]*n;E=[]
        for u,v in e:
            if d[u]<3 and d[v]<3 and rng.random()<.4:E.append((u,v));d[u]+=1;d[v]+=1
        M=[];U=set()
        for j,(u,v) in enumerate(E):
            if u not in U and v not in U:M.append(j);U|={u,v}
        p,_=happy_four(n,E,M);assert p==n-len(M);happy+=1
    print(f'PASS graphs={graphs} orientation_profiles={orient_cases} packing_cases={packing_cases} chronological_schedules={sched} all_vertex_seed_checks={allseed} happy_four_colorings={happy}')

if __name__=='__main__':main()
