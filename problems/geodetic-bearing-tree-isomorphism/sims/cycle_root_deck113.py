#!/usr/bin/env python3
"""Exact tests for cycle-root operator inversion and equal-length central fibers.

Uses literal BFS decks and rooted tuple isomorphism types, without hashes.
The algebraic decoder below takes only rooted card multisets; graph labels
are used exclusively for independent truth checks.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
import random

from bounded_height_bearing113 import (
    add, attachments, bfs, build, deck, dihedral, from_codes, path,
    rooted, rooted_catalogue, sz, top_bag, recover_h_H,
)
from bearing_orbit_flow113 import (
    all_words, centroids, group_deck, orbit_flow, normal_counts,
    orient, subdivide, tree_from_code,
)
from rank_two_core113 import (
    all_paths, compatible, info, plus, tree_catalogue, unrooted,
    core_type, marked_graph_code, joint_key, ctree,
)

def clean(X):
    return Counter({k:v for k,v in X.items() if v})

def subtract(A,B):
    R=A.copy()
    R.subtract(B)
    return clean(R)

def C(A):
    B=Counter()
    for x,m in A.items():
        for y in x:
            B[y]+=m
    return clean(B)

def power(A,k):
    for _ in range(k):
        A=C(A)
    return A

def op(A,h):
    B=Counter()
    for _ in range(h):
        for x,m in A.items():
            B[x]+=2*m
        A=C(A)
    B.update(A)
    return clean(B)

def invert(R,h):
    V=power(R,h+1)
    K=Counter()
    while V:
        x=max(V,key=sz)
        a=Fraction(V[x],2)
        K[x]+=a
        V=subtract(V,op(Counter({x:a}),h))
    return clean(K)

def root_deck(g,cyc):
    return Counter(rooted(bfs(g,r)[0],r) for r in cyc)

def check_one(g,cyc):
    L=len(cyc)
    h=(L-1)//2
    R=root_deck(g,cyc)
    K=invert(R,h)
    assert K==top_bag(g,cyc),(L,K,top_bag(g,cyc))
    arms=subtract(C(R),K)
    for _ in range(h-1):
        arms=subtract(C(arms),Counter({x:2*m for x,m in K.items()}))
    assert arms==Counter({x:2*m for x,m in Counter(attachments(g,cyc)).items()})

def apparent(D):
    R=Counter()
    for (bi,code),W in group_deck(D).items():
        flow=orbit_flow(code,W)
        t,p,codes,orbit,rep,div,e,j=flow
        counts=normal_counts(flow,bi)
        assert all(m>=0 for m in counts.values())
        if bi:
            u,v=t[0]
            t[u].remove(0);t[v].remove(0)
            t[0].clear()
            add(t,u,v)
        for o,m in counts.items():
            if m:
                R[rooted(t,rep[o])]+=m
    return R

def core_decode(D):
    deficit=core_type(D)
    assert len(deficit)==1
    (bi,code),d=next(iter(deficit.items()))
    assert d==-2
    t=tree_from_code(code)
    if bi:
        # Remove virtual vertex, restoring original labels via a shift.
        u,v=t[0]
        t[u].remove(0);t[v].remove(0)
        add(t,u,v)
        t=[{x-1 for x in s} for s in t[1:]]
    return t

def parent_map(T):
    z=centroids(T)
    if len(z)==2:
        t,r=subdivide(T,*z)
        p,_,orbit,_=orient(t,r)
        return t,r,p,orbit,True
    p,_,orbit,_=orient(T,z[0])
    return T,z[0],p,orbit,False

def q_error(T,b):
    t,r,p,orbit,bi=parent_map(T)
    Q=Counter({rooted(T,b):1})
    v=p[b]
    while v!=r:
        Q[rooted(T,v)]+=2
        v=p[v]
    if not bi:
        Q[rooted(T,r)]+=1
    return Q

def twice_distance(c):
    t=tree_from_code(c)
    z=centroids(t)
    _,d,_=bfs(t,0)
    return 2*d[z[0]] if len(z)==1 else d[z[0]]+d[z[1]]

def decode_equal(D):
    """Recover Y, b-rooted type, corrected cycle-root union and opposite types."""
    h,_,hist=recover_h_H(D)
    L=2*h+1
    assert hist[h]==2*L
    T=core_decode(D)
    Rstar=apparent(D)
    Kstar=invert(Rstar,h)
    k=max(map(sz,Kstar))
    Y,=[x for x in Kstar if sz(x)==k]
    assert Kstar[Y]==1 and 2*k>len(T)
    t,r,p,orbits,bi=parent_map(T)
    sites=[b for b in range(len(T)) if p[b]!=-1 and p[b]<len(T)
           and rooted(T,p[b],b)==Y]
    assert sites and len({orbits[b] for b in sites})==1
    b=sites[0]
    Q=q_error(T,b)
    R=subtract(Rstar,Q)
    assert all(v>0 for v in R.values()) and sum(R.values())==2*L
    q2=twice_distance(rooted(T,b))
    assert sum(Q.values())==q2
    far=max(map(twice_distance,R))
    assert far==q2+2*h
    opposite=Counter({x:m for x,m in R.items() if twice_distance(x)==far})
    assert sum(opposite.values())==2
    return T,b,Y,R,opposite

def rooted_marked_type(t,r,b):
    def rec(v,parent):
        return v==b,tuple(sorted(rec(u,v) for u in t[v] if u!=parent))
    return rec(r,-1)

def marked_opposite(c,h):
    t=tree_from_code(c)
    z=centroids(t)
    _,d,p=bfs(t,0)
    target=min(z,key=lambda v:d[v])
    P=path(p,0,target)
    return rooted_marked_type(t,0,P[h])

def check_pair(T,I,J):
    # I central, J other. Compatible disjoint cycle paths.
    e,P,a,_,_=I
    f,Q,b,_,_=J
    h=(len(P)-1)//2
    assert len(P)==len(Q)
    G=plus(plus(T,e),f)
    U=plus(T,e);V=plus(T,f)
    D=deck(G)
    t,j,Y,R,opp=decode_equal(D)
    _,_,p,_,bi=parent_map(T)
    truthY=rooted(T,p[b],b)
    assert Y==truthY
    assert rooted(t,j)==rooted(T,b)
    assert R==root_deck(U,P)+root_deck(V,Q)
    assert subtract(apparent(D),R)==q_error(T,b)
    opposite_roots=(Q[0],Q[-1])
    truth=Counter()
    for r in opposite_roots:
        card,_,_=bfs(G,r)
        truth[rooted_marked_type(card,r,b)]+=1
    actual=Counter()
    for c,m in opp.items():
        actual[marked_opposite(c,h)]+=m
    assert actual==truth
    # Signed complement, with exact literal BFS cards.
    assert subtract(D,deck(V))==subtract(deck(U),deck(T))
    # Every site with the same rooted card gives an actual deck mate:
    # transport the entire secondary rooted subtree via tuple-code isomorphism.
    B=rooted(T,b)
    sites=[v for v in range(len(U)) if v not in P and rooted(bfs(U,v)[0],v)==B]
    orbits={marked_graph_code(U,P,v) for v in sites}
    m=len(T)-sz(Y)
    assert len(orbits)<=min(len(P),(len(T)-len(P))//m)
    # Candidate f recovered by its b-rooted card and a marked opposite card.
    # Enumerate chord endpoints in the small-side subtree of decoded t.
    h=(len(P)-1)//2
    _,dist,parents=bfs(t,j)
    large=next(v for v in t[j] if sz(rooted(t,v,j))>len(t)/2)
    cand=set()
    for x,y in combinations(range(len(t)),2):
        if dist[x]!=h or dist[y]!=h:continue
        pp=path(parents,x,y)
        if len(pp)!=2*h+1 or pp[h]!=j or large in pp:continue
        W=plus(t,(x,y))
        sig=[]
        for r in (x,y):
            card,_,_=bfs(W,r)
            sig.append(rooted_marked_type(card,r,j))
        if Counter(sig)==actual:
            # Marked graph dihedral sector code, with marker j on the cycle.
            cand.add(marked_graph_code(W,pp,j))
    assert len(cand)==1, (len(T),h,len(cand))
    return len(orbits),bi

def rank_two_exhaustive(N):
    counts=Counter()
    for n,T in tree_catalogue(N,True):
        z=centroids(T)
        paths=all_paths(T)
        infos=[info(T,e,paths) for e in combinations(range(n),2)
               if len(paths[e])>=3 and len(paths[e])%2
               and max(len(T[v]) for v in e)<=2]
        t,r,bi=ctree(T)
        seen=set()
        for I,J in combinations(infos,2):
            if len(I[1])!=len(J[1]) or I[2]==J[2] or not compatible(I,J,paths):
                continue
            if set(z)<=set(J[1]):
                I,J=J,I
            if not set(z)<=set(I[1]):continue
            key=joint_key(t,r,I[0],J[0])
            if key in seen:continue
            seen.add(key)
            k,b=check_pair(T,I,J)
            counts['central']+=1
            counts['balanced_centroid_edge']+=b
            counts['ambiguous_sites']+=k>1
            counts['maximum_site_orbits']=max(counts['maximum_site_orbits'],k)
    print("equal rank two exhaustive through",N,dict(counts),flush=True)
    assert counts['central'] and counts['balanced_centroid_edge']

def random_rank_two(count=180):
    rng=random.Random(1132026121503)
    counts=Counter()
    for j in range(count):
        h=rng.randrange(1,8)
        L=2*h+1
        # Core tree with two disjoint paths and a bridge path of random length.
        T=[set() for _ in range(2*L)]
        for a in (0,L):
            for i in range(a,a+L-1):add(T,i,i+1)
        a=h;b=L+h
        v=a
        for _ in range(rng.randrange(0,5)):
            w=len(T);T.append(set());add(T,v,w);v=w
        add(T,v,b)
        # Random arbitrary-degree attachments, biased to create a central cycle.
        for _ in range(rng.randrange(1,40)):
            u=rng.randrange(len(T)) if rng.random()<0.3 else rng.randrange(L)
            v=len(T);T.append(set());add(T,u,v)
        paths=all_paths(T)
        I=info(T,(0,L-1),paths);J=info(T,(L,2*L-1),paths)
        z=centroids(T)
        if set(z)<=set(J[1]):I,J=J,I
        if not set(z)<=set(I[1]):continue
        k,bi=check_pair(T,I,J)
        counts['central']+=1
        counts['bicentroid']+=bi
        counts['ambiguous_sites']+=k>1
    print("equal rank two seeded",dict(counts),flush=True)
    assert counts['central']>30

if __name__=="__main__":
    cat=rooted_catalogue(9)
    total=0
    for n in range(3,12):
        for L in range(3,n+1,2):
            for word in all_words(cat,L,n):
                check_one(from_codes(word),list(range(L)))
                total+=1
    print("cycle-root operator exhaustive",total,flush=True)
    rank_two_exhaustive(12)
    random_rank_two()
    print("PASS cycle-root operator and equal-length central extraction",flush=True)
