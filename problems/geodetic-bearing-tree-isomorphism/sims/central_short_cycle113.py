#!/usr/bin/env python3
"""Exact diagnostic for central-shorter recognition and opposite-card decoding."""
from collections import Counter
from itertools import combinations
import random

from bounded_height_bearing113 import add,bfs,deck,rooted,sz,recover_h_H,path
from bearing_orbit_flow113 import centroids,tree_from_code,subdivide
from rank_two_core113 import all_paths,compatible,info,plus,tree_catalogue,joint_key,ctree
from cycle_root_deck113 import (
    apparent, core_decode, parent_map, twice_distance, root_deck,
    rooted_marked_type, marked_opposite, q_error, subtract,
)

def centroid_levels(t):
    z=centroids(t)
    bi=len(z)==2
    if bi:t,r=subdivide(t,*z)
    else:r=z[0]
    _,d,_=bfs(t,r)
    return Counter(d),bi

def check(T,I,J):
    P,Q=I[1],J[1]
    h1=(len(P)-1)//2;h2=(len(Q)-1)//2
    U=plus(T,I[0]);V=plus(T,J[0])
    G=plus(U,J[0]);D=deck(G)
    R=apparent(D)
    h,_,_=recover_h_H(D)
    assert h==min(h1,h2)
    b=J[2]
    q2=twice_distance(rooted(T,b))
    A=sum(R.values())
    assert A==len(P)+len(Q)+q2
    M2=A-2-2*h
    dmax=max(map(twice_distance,R))
    assert (dmax==M2)==(h1<=h2),(h1,h2,q2,dmax,M2)
    if h1>h2:return False
    t=core_decode(D)
    z=centroids(t)
    old,bi=centroid_levels(t)
    far={c:m for c,m in R.items() if twice_distance(c)==dmax}
    assert sum(far.values())==2
    truth=Counter()
    for r in (Q[0],Q[-1]):
        card,_,_=bfs(G,r)
        truth[rooted_marked_type(card,r,b)]+=1
    marked=Counter()
    for c,m in far.items():
        w=tree_from_code(c)
        new,bi2=centroid_levels(w)
        assert bi==bi2
        k=min(j for j in old.keys()|new.keys() if old[j]!=new[j])
        assert old[k]-new[k]==1
        qhat=2*(k-1)-bi
        assert qhat==q2
        hh=(dmax-qhat)//2
        assert hh==h2
        z1=centroids(w)
        _,dist,p=bfs(w,0)
        nearest=min(z1,key=lambda x:dist[x])
        P1=path(p,0,nearest)
        bb=P1[hh]
        Y=rooted(w,P1[hh+1],bb)
        assert sz(Y)*2>len(T)
        _,_,parents,orbs,_=parent_map(t)
        sites=[v for v in range(len(t)) if 0<=parents[v]<len(t)
               and rooted(t,parents[v],v)==Y]
        assert sites and len({orbs[v] for v in sites})==1
        assert rooted(t,sites[0])==rooted(T,b)
        marked[rooted_marked_type(w,0,bb)]+=m
        # The corrected R* exactly equals both cycle-root subdecks.
        assert subtract(R,q_error(t,sites[0]))==root_deck(U,P)+root_deck(V,Q)
    assert marked==truth
    return True

def exhaust(N):
    counts=Counter()
    for n,T in tree_catalogue(N,True):
        z=centroids(T)
        paths=all_paths(T)
        infos=[info(T,e,paths) for e in combinations(range(n),2)
               if len(paths[e])>=3 and len(paths[e])%2
               and max(len(T[v]) for v in e)<=2]
        t,r,_=ctree(T)
        seen=set()
        for I,J in combinations(infos,2):
            if I[2]==J[2] or not compatible(I,J,paths):continue
            if set(z)<=set(J[1]):I,J=J,I
            if not set(z)<=set(I[1]):continue
            key=joint_key(t,r,I[0],J[0])
            if key in seen:continue
            seen.add(key)
            ok=check(T,I,J)
            counts['central_shorter_or_equal']+=ok
            counts['central_longer']+=not ok
            counts['unequal']+=len(I[1])!=len(J[1])
            counts['bicentroid']+=len(z)==2
    print("exhaustive central rank-two",dict(counts),flush=True)
    assert all(v>0 for v in counts.values())

def seeded(N=300):
    counts=Counter()
    rng=random.Random(1132026121504)
    for i in range(N):
        h1=rng.randrange(1,10);h2=rng.randrange(1,10)
        L=2*h1+1;M=2*h2+1
        T=[set() for _ in range(L+M)]
        for u in range(L-1):add(T,u,u+1)
        for u in range(L,L+M-1):add(T,u,u+1)
        v=h1
        for _ in range(rng.randrange(0,4)):
            w=len(T);T.append(set());add(T,v,w);v=w
        add(T,v,L+h2)
        for _ in range(rng.randrange(1,50)):
            u=rng.randrange(len(T)) if rng.random()<0.3 else rng.randrange(L)
            v=len(T);T.append(set());add(T,u,v)
        paths=all_paths(T)
        I=info(T,(0,L-1),paths);J=info(T,(L,L+M-1),paths)
        z=centroids(T)
        if set(z)<=set(J[1]):I,J=J,I
        if not set(z)<=set(I[1]):continue
        ok=check(T,I,J)
        counts['shorter_or_equal']+=ok
        counts['longer']+=not ok
        counts['bicentroid']+=len(z)==2
    print("seeded arbitrary-degree disjoint",dict(counts),flush=True)
    assert counts['shorter_or_equal'] and counts['longer']

if __name__=="__main__":
    exhaust(12)
    seeded()
    print("PASS exact central-shorter length-order recognition and decoder",flush=True)
