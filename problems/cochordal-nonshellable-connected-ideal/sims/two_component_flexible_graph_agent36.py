#!/usr/bin/env python3
"""Independent graph-relative diagnostics for the flexible-branch and universal-coordinate theorems.
The earlier three-component script supplies only literal graph connectivity,
F2 CM and exact relative-shell search, not the new sufficient-condition tests.
"""
from collections import Counter
from itertools import combinations
from random import Random
from three_component_star_agent36 import comps, connected, core_shapes, cm2, relative_search


def good_graph(adj,R,mask):
    if not mask or any(not (mask&r) for r in R):return False
    reached=mask&-mask;todo=reached
    while todo:
        v=todo&-todo;todo^=v;nb=adj[v.bit_length()-1]&mask&~reached
        reached|=nb;todo|=nb
    return reached==mask


def build(rng,p,c,min_core,force_flexible):
    P=set(range(p));kind,pe=rng.choice(list(core_shapes(p)))
    pc=[v for v in P if connected(P-{v},[e for e in pe if v not in e])]
    if kind=='path':
        S=set(rng.sample(sorted(P),rng.randint(1,p)))
        root=[{pc[0]},{pc[1]},S];eligible=S if len(S)<=2 else P
    else:root=[{v} for v in pc];eligible={0} if kind=='claw' else P
    if not min_core:
        root=[set(rng.sample(sorted(P),rng.randint(1,p))) for _ in range(3)]
    n=p;branches=[];edges=set(pe)
    for j in range(c):
        k=rng.randint(1,4)
        if force_flexible and j==0:k=max(k,3)
        B=list(range(n,n+k));n+=k;branches.append(B)
        mode=rng.randrange(3)
        if force_flexible and j==0 and rng.random()<0.5:mode=2
        for i in range(1,k):
            prev=B[i-1] if mode!=2 else B[rng.randrange(i)]
            edges.add((prev,B[i]))
        if mode==2:
            for x,y in combinations(B,2):
                if rng.random()<0.28:edges.add((x,y))
        # Sparse localized attachments preserve long minimum transversals.
        anchor=rng.randrange(p)
        spread=rng.choice((0,1,2,p))
        pool=[v for v in P if abs(v-anchor)<=spread]
        for x in B:
            for y in pool:
                if rng.random()<0.24:edges.add((y,x))
        if not any(x in P and y in B for x,y in edges):edges.add((anchor,rng.choice(B)))
        for R in root:
            for x in B:
                if rng.random()<0.045:R.add(x)
    adj=[0]*n
    for x,y in edges:adj[x]|=1<<y;adj[y]|=1<<x
    return P,kind,pe,eligible,root,branches,edges,adj


def universal(P,root,branches,edges,adj):
    """Strict safe coordinate: noncut in H_j, no singleton attachment label."""
    labels=[set(x for x in range(len(adj)) if (adj[v]>>x)&1) for v in P]+root
    for B0 in branches:
        B=set(B0)
        if len(B)<2:continue
        for u in B:
            if not connected(B-{u},[e for e in edges if set(e)<=B-{u}]):continue
            if all(N&B!={u} for N in labels):return u
    return None


def flexible(P,pe,eligible,branches,edges,adj):
    """Test the actual contracted terminal flexibility for every D avoiding b."""
    if len(branches)!=2:return None
    masks=[sum(1<<v for v in B) for B in branches]
    hdegree={u:(adj[u]&M).bit_count() for B,M in zip(branches,masks) for u in B}
    nonpath=any(any(hdegree[u]>2 for u in B) or sum(hdegree[u] for u in B)!=2*(len(B)-1) for B in branches)
    I={p for p in P if any(hdegree[u]==2 and (adj[p]>>u)&1 for B in branches for u in B)}
    strong=nonpath or len(I)>=3 or bool(I&eligible)
    for b in sorted(eligible):
        okay=True
        for d in (1,2):
            for D in combinations(sorted(P-{b}),d):
                live=P-set(D);pcs=comps(live,[e for e in pe if set(e)<=live]);tms=[sum(1<<v for v in C) for C in pcs]
                F=False
                for B,M in zip(branches,masks):
                    if any(hdegree[u]>2 for u in B) or sum(hdegree[u] for u in B)!=2*(len(B)-1):F=True;break
                    if any(hdegree[u]==2 and any(adj[u]&T for T in tms) for u in B):F=True;break
                    if any(sum(bool(adj[u]&T) for u in B)>=2 for T in tms):F=True;break
                if not F:okay=False;break
            if not okay:break
        if okay:return b
    assert not strong,(P,pe,branches,I,eligible)
    return None


def run(trials=3000):
    rng=Random(36022026);ct=Counter()
    for case in range(trials):
        min_core=case<2000
        p=rng.randint(5,8) if min_core else rng.randint(3,7)
        c=2 if min_core else rng.randint(1,4)
        P,kind,pe,eligible,root,branches,edges,adj=build(rng,p,c,min_core,min_core)
        n=len(adj);H=set(range(p,n))
        if len(H)<3:continue
        R=[sum(1<<v for v in N) for N in root];full=(1<<n)-1
        if min_core:
            b=flexible(P,pe,eligible,branches,edges,adj)
            if b is None:continue
            ct['flexible inputs']+=1
            if any(good_graph(adj,R,sum(1<<v for v in S)) for S in combinations(range(n),p-1)):continue
            ct['minimum flexible']+=1
        else:b=None
        u=universal(P,root,branches,edges,adj)
        if u is None and not min_core:continue
        tris={t for t in combinations(range(n),3) if good_graph(adj,R,full^sum(1<<v for v in t))}
        if not cm2(tris):continue
        ans,calls=relative_search(tris,H)
        assert ans is not None,(P,root,branches,edges,b,u,tris)
        ct['relative facets']+=ans;ct['search nodes']+=calls
        if min_core:
            ct['flexible CM shellings']+=1
            ct['flexible CM no strict universal coordinate']+=u is None
            C={t for t in tris if set(t)<=P};V={tuple(v for v in t if v in P) for t in tris if len(set(t)&P)==2}
            unsupported={e for t in C for e in combinations(t,2)}-V
            for e in unsupported:assert b in e or sum(set(e)<=set(t) for t in C)==1
            ct['flexible unsupported']+=bool(unsupported)
            ct['flexible multiple C unsupported']+=any(sum(set(e)<=set(t) for t in C)>1 for e in unsupported)
        else:
            ct['universal CM shellings']+=1
            ct['universal not minimum P']+=any(good_graph(adj,R,sum(1<<v for v in S)) for S in combinations(range(n),p-1))
    return ct

if __name__=='__main__':
    print(dict(run()),flush=True);print('PASS',flush=True)
