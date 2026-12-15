#!/usr/bin/env python3
"""Literal exact rank-two core-tree and additive-library regressions.

No graph hashing, floating point, or third-party packages. Tree orbit codes
use full recursively sorted colored types at a canonical centroid. Tests
compare against literal BFS bearing decks, and independently compare the
local branch-multiplicity decoder to enumeration of all compatible placements.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import argparse
import random

from bounded_height_bearing113 import (
    add, attachments, bfs, build, deck, dihedral, path, rooted, rooted_catalogue, sz,
)
from bearing_orbit_flow113 import centroids, subdivide, orient, tree_from_code

def plus(g,e):
    t=[set(a) for a in g]
    add(t,*e)
    return t

def signed(A,B):
    C=A.copy()
    C.subtract(B)
    return Counter({k:v for k,v in C.items() if v})

def vkey(A):
    return tuple(sorted((k,v) for k,v in A.items() if v))

def ctree(g):
    z=centroids(g)
    if len(z)==2:
        t,r=subdivide(g,*z)
        return t,r,True
    return g,z[0],False

def unrooted(g):
    t,r,bi=ctree(g)
    return bi,rooted(t,r)

@lru_cache(None)
def unrooted_code(c):
    return unrooted(tree_from_code(c))

def marked_code(t,r,colors,p=-1):
    return colors.get(r,0),tuple(sorted(marked_code(t,u,colors,r)
                                       for u in t[r] if u!=p))

def chord_key(t,r,e):
    return marked_code(t,r,{u:1 for u in e})

def joint_key(t,r,e,f):
    m={u:1 for u in e}
    m.update({u:2 for u in f})
    q={u:3-v for u,v in m.items()}
    return min(marked_code(t,r,m),marked_code(t,r,q))

def tree_catalogue(N,subcubic=False):
    if not subcubic:
        C=rooted_catalogue(N)
        for n in range(1,N+1):
            seen=set()
            for c in C[n]:
                g=tree_from_code(c)
                k=unrooted(g)
                if k not in seen:
                    seen.add(k)
                    yield n,g
        return
    # Planted root can have at most two children, actual root at most three.
    B={1:[()]}
    for n in range(2,N+1):
        pool=[(s,c) for s in range(1,n) for c in B[s]]
        def gen(rem,start,k):
            if rem==0:
                yield ()
            elif k:
                for i in range(start,len(pool)):
                    s,c=pool[i]
                    if s>rem:break
                    for rest in gen(rem-s,i,k-1):
                        yield (c,)+rest
        B[n]=[tuple(sorted(c)) for c in gen(n-1,0,2)]
        if n<5:continue
        seen=set()
        for c in gen(n-1,0,3):
            g=tree_from_code(tuple(sorted(c)))
            assert max(map(len,g))<=3
            k=unrooted(g)
            if k not in seen:
                seen.add(k)
                yield n,g

def comp(g,a,u):
    visited={a}
    stack=[u]
    out=set()
    while stack:
        x=stack.pop()
        if x in visited:continue
        visited.add(x)
        out.add(x)
        stack.extend(g[x]-visited)
    return out

def all_paths(g):
    p,_,_,_=orient(g,0)
    return {(a,b):path(p,a,b) for a in range(len(g)) for b in range(len(g))}

def info(g,e,paths):
    P=paths[e]
    h=len(P)//2
    a=P[h]
    B=(P[h-1],P[h+1])
    A=comp(g,a,B[0])|comp(g,a,B[1])
    return e,P,a,B,A

def compatible(I,J,paths):
    e,P,a,B,A=I
    f,Q,b,C,F=J
    if a==b:
        geo=set(P)&set(Q)=={a}
    else:
        R=paths[a,b]
        geo=(not (set(P)&set(Q)) and set(R)&set(P)=={a}
             and set(R)&set(Q)=={b})
    assert geo==(not (A&F)),(I,J)
    return geo

def is_central(I,z):
    return set(z)<=set(I[1])

@lru_cache(None)
def card_meta(c):
    g=tree_from_code(c)
    z=centroids(g)
    prof=(2,()) if len(z)==2 else (
        1,tuple(sorted(sz(rooted(g,u,z[0])) for u in g[z[0]])))
    return prof,0 in z

def restricted(V,baseprofile):
    return vkey({c:v for c,v in V.items()
                 if card_meta(c)[0]!=baseprofile or card_meta(c)[1]})

def core_type(D):
    delta=Counter()
    for c,m in D.items():
        delta[unrooted_code(c)]+=m*(2-len(c))
    return {k:x for k,x in delta.items() if x}

def marked_graph_code(U,P,mark):
    C=set(P)
    def branch(v,p):
        return v==mark,tuple(sorted(branch(u,v) for u in U[v] if u!=p
                                    and not(v in C and u in C)))
    return dihedral(tuple(branch(v,-1) for v in P))

def fork_collisions(U,P,D,central,stats):
    sites=[v for v in range(len(U)) if v not in set(P)
           and len(U[v])==3 and sum(len(U[u])==1 for u in U[v])==2]
    bins=defaultdict(list)
    for v in sites:
        bins[rooted(bfs(U,v)[0],v)].append(v)
    for vs in bins.values():
        orbs={}
        for v in vs:
            orbs.setdefault(marked_graph_code(U,P,v),v)
        if len(orbs)<2:continue
        a,b=list(orbs.values())[:2]
        e=tuple(u for u in U[a] if len(U[u])==1)
        f=tuple(u for u in U[b] if len(U[u])==1)
        G,H=plus(U,e),plus(U,f)
        assert deck(G)==deck(H)
        # Unique original cycle is not a pendant triangle at a fork.
        # Marked U types differ; deleting the newly added pendant triangle
        # must preserve the original cycle if it has length >3, or if it
        # is not itself a pendant triangle. Otherwise report only candidate.
        unique=(len(P)>3 or sum(any(u not in P for u in U[v]) for v in P)>1)
        stats["fork_root_collision"]+=1
        stats["central_fork_root_collision"]+=central
        if unique:
            stats["proved_fork_pair"]+=1
            if stats["proved_fork_pair"]<=3:
                print("FORK_WITNESS",len(U),"central",central,
                      "base_edges",[(i,j) for i in range(len(U)) for j in U[i] if i<j],
                      "added",e,f,flush=True)

def local_distances(g,orb,I,J,paths):
    a=I[2]
    b0=J[2]
    needA=Counter(rooted(g,u,a) for u in I[3])
    needB=Counter(rooted(g,u,b0) for u in J[3])
    out=set()
    for b in range(len(g)):
        if orb[b]!=orb[b0]:continue
        if a==b:
            available=Counter(rooted(g,u,a) for u in g[a])
            if not (needA+needB-available):
                out.add(0)
            continue
        R=paths[a,b]
        avA=Counter(rooted(g,u,a) for u in g[a] if u!=R[1])
        avB=Counter(rooted(g,u,b) for u in g[b] if u!=R[-2])
        if not (needA-avA) and not (needB-avB):
            out.add(len(R)-1)
    return out

def check_tree(g,subcubic,stats,full_limit=13):
    n=len(g)
    t,r,bi=ctree(g)
    z=centroids(g)
    _,_,orb,_=orient(t,r)
    paths=all_paths(g)
    chords=[e for e in combinations(range(n),2)
            if len(paths[e])>=3 and len(paths[e])%2
            and (not subcubic or max(len(g[u]) for u in e)<=2)]
    if not chords:return
    I=[info(g,e,paths) for e in chords]
    keys=[chord_key(t,r,e) for e in chords]
    reps={}
    for i,k in enumerate(keys):reps.setdefault(k,i)
    stats["chord_orbits"]+=len(reps)
    D0=deck(g)
    V={}
    C={}
    sig={}
    baseprof=card_meta(rooted(g,0))[0]
    for k,i in reps.items():
        U=plus(g,chords[i])
        D=deck(U)
        V[k]=signed(D,D0)
        C[k]=is_central(I[i],z)
        if C[k]:
            s=restricted(V[k],baseprof)
            sig.setdefault(s,[]).append(k)
        fork_collisions(U,I[i][1],D,C[k],stats)
    # Check orbit parameter and all compatible placements without computing
    # repeated literal full decks. Track exact joint colored codes.
    param={}
    joint={}
    actual_dist=defaultdict(set)
    used=set()
    for i,j in combinations(range(len(I)),2):
        if not compatible(I[i],I[j],paths):continue
        if subcubic and I[i][2]==I[j][2]:continue
        e,f=chords[i],chords[j]
        K=tuple(sorted((keys[i],keys[j])))
        d=len(paths[I[i][2],I[j][2]])-1
        J=joint_key(t,r,e,f)
        par=K,d
        if par in param:assert param[par][0]==J,(par,J,param[par])
        else:param[par]=(J,i,j)
        if J in joint:assert joint[J]==par
        else:joint[J]=par
        actual_dist[K].add(d)
        used.update(K)
        stats["compatible_placements"]+=1
    # Independent decoder: check distance sets from branch multiplicities.
    for a,b in combinations_with_replacement(sorted(used),2):
        K=a,b
        A,B=I[reps[a]],I[reps[b]]
        pred=local_distances(g,orb,A,B,paths)
        if subcubic:pred.discard(0)
        assert pred==actual_dist.get(K,set()),(n,K,pred,actual_dist.get(K,set()))
    stats["parameters"]+=len(param)
    bins=defaultdict(list)
    for par,(J,i,j) in param.items():
        K,d=par
        W=V[K[0]].copy();W.update(V[K[1]])
        s=vkey(W)
        bins[s].append(par)
        # Literal BFS verification for every small-order parameter and a
        # deterministic representative of each larger additive fiber.
        if n<=full_limit or len(bins[s])==1:
            G=plus(plus(g,chords[i]),chords[j])
            D=deck(G)
            assert vkey(signed(D,D0))==s,(n,par)
            assert core_type(D)=={unrooted(g):-2},(n,par,core_type(D))
            stats["literal_decks"]+=1
        if C[K[0]] or C[K[1]]:
            stats["central_parameters"]+=1
    for s,pars in bins.items():
        ks={K for K,d in pars}
        central=[(K,d) for K,d in pars if C[K[0]] or C[K[1]]]
        if len(ks)>1:
            stats["distinct_pair_sums"]+=1
        if len(central)>1:
            stats["central_collision_fibers"]+=1
            if stats["central_collision_fibers"]<=3:
                print("CENTRAL_COLLISION",n,"edges",
                      [(i,j) for i in range(n) for j in g[i] if i<j],
                      "pairs",[(chords[param[p][1]],chords[param[p][2]]) for p in central],
                      flush=True)
        if subcubic and central:
            assert len(central)==len(pars)
            # One noncentral complement for each central orbit.
            counts=Counter(next(k for k in K if C[k]) for K,d in central)
            assert max(counts.values())==1,(n,counts)
    for s,ks in sig.items():
        ks=[k for k in ks if k in used]
        if len(ks)>1:
            stats["central_signature_collision"]+=1
            if len({vkey(V[k]) for k in ks})>1:
                stats["signature_collision_distinct_increments"]+=1
                if stats["signature_collision_distinct_increments"]<=2:
                    print("SIGNATURE_WITNESS",n,"edges",
                          [(i,j) for i in range(n) for j in g[i] if i<j],
                          "chords",[chords[reps[k]] for k in ks],flush=True)

def exhaustive(N,subcubic):
    S=Counter()
    last=0
    for n,g in tree_catalogue(N,subcubic):
        if n!=last:
            if last:print("through",last,dict(S),flush=True)
            last=n
        if n<5:continue
        S["trees"]+=1
        check_tree(g,subcubic,S)
    print("EXHAUSTIVE",N,"subcubic",subcubic,dict(S),flush=True)
    return S

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--all-n",type=int,default=10)
    p.add_argument("--subcubic-n",type=int,default=15)
    args=p.parse_args()
    a=exhaustive(args.all_n,False)
    b=exhaustive(args.subcubic_n,True)
    assert a["literal_decks"] and b["literal_decks"]
    print("PASS rank-two core, signed identity, orbit and distance decoder",flush=True)
