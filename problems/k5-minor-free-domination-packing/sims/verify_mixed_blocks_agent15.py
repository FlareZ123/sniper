#!/usr/bin/env python3
"""Independent root-word DP vs four-block formula; test two ratio criteria.
Requires verify_zero_contraction_agent15.py (or local short name).
"""
from functools import lru_cache
from itertools import combinations
import random
try:
    from verify_zero_contraction_agent15 import direct, comps
except ImportError:
    from verify_zero_contraction import direct, comps


def blocks(T, H1, H2):
    """Block packing on arbitrary quotient, including frozen vertices/loops."""
    T=sorted(T); ids={v:i for i,v in enumerate(T)}; t=len(T)
    inc=[[] for _ in T]; adj2=[set() for _ in T]; bs=set()
    for i,(u,v) in enumerate(H1):
        for w in {u,v}&ids.keys(): inc[ids[w]].append(i)
        if u!=v and u in ids and v in ids:
            bs.add(((1<<ids[u])|(1<<ids[v]),1<<i))
    for u in range(t):
        for i,j in combinations(inc[u],2): bs.add((1<<u,(1<<i)|(1<<j)))
    for u,v in H2:
        if u==v or u not in ids or v not in ids: continue
        u,v=ids[u],ids[v]; adj2[u].add(v); adj2[v].add(u)
        for i in set(inc[u]+inc[v]): bs.add(((1<<u)|(1<<v),1<<i))
    for u in range(t):
        for v,w in combinations(adj2[u],2): bs.add(((1<<u)|(1<<v)|(1<<w),0))
    by=[[] for _ in T]
    for S,R in bs:
        for u in range(t):
            if S>>u&1: by[u].append((S,R))
    @lru_cache(None)
    def pack(U,R):
        if not U: return 0
        u=(U&-U).bit_length()-1
        best=pack(U^(1<<u),R)
        for S,Z in by[u]:
            if S&U==S and not Z&R:
                best=max(best,1+pack(U^S,R|Z))
        return best
    return pack((1<<t)-1,0)


def block_formula(n,edges):
    s=sum((ell-({0:3,1:4,2:5}[ell%3]))//3 for u,v,ell in edges)
    lab,N,E=comps(n,[(u,v) for u,v,l in edges if l%3==0])
    T={i for i in range(len(N)) if E[i]==N[i]-1}
    H1=[(lab[u],lab[v]) for u,v,l in edges if l%3==1]
    H2=[(lab[u],lab[v]) for u,v,l in edges if l%3==2]
    return 2*s+len(H1)+2*len(H2)+2*n-len(T)+blocks(T,H1,H2)


def qval(n,H1,H2):
    adj=[set() for _ in range(n)]
    for u,v in H1:
        if u!=v: adj[u].add(v);adj[v].add(u)
    q=0
    for mask in range(1<<n):
        C={v for v in range(n) if mask>>v&1}
        if len(C)<=q:continue
        d={u:0 for u in C};e=0
        for u,v in H2:
            if u in C and v in C: d[u]+=1;d[v]+=1;e+=1
        if max(d.values(),default=0)>1:continue
        if all(d[u] or adj[u]-C for u in C):q=max(q,len(C)-e)
    return q,adj


def maximum_matching_unmatched(n,adj):
    """Return all possible unmatched masks for maximum matchings."""
    @lru_cache(None)
    def rec(U):
        if not U:return 0,{0}
        u=(U&-U).bit_length()-1;V=U^(1<<u)
        a,ss=rec(V); z={s|(1<<u) for s in ss}
        for v in adj[u]:
            if not(V>>v&1):continue
            b,tt=rec(V^(1<<v));b+=1
            if b>a:a=b;z=set(tt)
            elif b==a:z.update(tt)
        return a,z
    return rec((1<<n)-1)


def orientable(n,H1):
    return all(sum((S>>u&1) and (S>>v&1) for u,v in H1)<=2*S.bit_count()
               for S in range(1,1<<n))


def main():
    rng=random.Random(151205)
    for i in range(360):
        n=rng.randint(1,6);m=rng.randint(1,8)
        edges=[(rng.randrange(n),rng.randrange(n),rng.randint(3,8)) for _ in range(m)]
        a=direct(n,edges,'L'); b=block_formula(n,edges)
        assert a==b,(n,edges,a,b)
    print('PASS 360 new direct root-word comparisons of four-block packing',flush=True)
    a_count=b_count=c_count=0
    for i in range(1200):
        n=rng.randint(2,7); H1=[];H2=[]
        for u,v in combinations(range(n),2):
            if rng.random()<.30:H1.append((u,v))
            if rng.random()<.30:H2.append((u,v))
            if rng.random()<.05:H1.append((u,v))
            if rng.random()<.05:H2.append((u,v))
        q,adj=qval(n,H1,H2); nu,unm=maximum_matching_unmatched(n,adj)
        pi=blocks(range(n),H1,H2); delta=3*q+2*pi-n-len(H1)+len(H2)
        # Criterion A: ordinary H1 has no isolates and sufficient block slack.
        if min(map(len,adj))>=1 and len(H1)<=n+2*(pi-nu):
            assert delta>=0,(n,H1,H2,delta);a_count+=1
        # Criterion B: a maximum matching with no degree-one unmatched root.
        if orientable(n,H1) and any(all(len(adj[u])>=2 for u in range(n) if S>>u&1) for S in unm):
            assert 8*delta>=n-2*nu+2*len(H2),(n,H1,H2,delta,nu);b_count+=1
        I={u for u in range(n) if not adj[u]}
        # Isolate removal when each isolated H1 root has two H2 incidences.
        if I and all(sum(u in e for e in H2)>=2 for u in I) and len(H1)<=n-len(I):
            assert delta>=0,(n,H1,H2,delta);c_count+=1
    print(f'PASS criteria A={a_count}, B={b_count}, isolate removal={c_count} (1200 new multigraphs)',flush=True)
if __name__=='__main__':main()
