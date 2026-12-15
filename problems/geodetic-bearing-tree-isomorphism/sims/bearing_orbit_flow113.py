#!/usr/bin/env python3
"""All-height odd-unicyclic inverse: exact orbit-flow decoder and diagnostics.

Imports only the exact tuple/BFS primitives of the earlier bounded-height test.
Every input to decode() is an ordinary multiset of rooted tree types. In the
balanced-bridge case its output is for the canonically subdivided graph.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random

from bounded_height_bearing113 import (
    add, attachments, bfs, build, deck, depth_to_cycle, dihedral, from_codes,
    ht, path, recover_h_H, rooted, rooted_catalogue, sz, top_bag,
)

def orient(t, r):
    """Parent order, descendant codes, and exact rooted automorphism orbits."""
    p = [-2] * len(t)
    p[r] = -1
    order = [r]
    for v in order:
        for u in t[v]:
            if p[u] == -2:
                p[u] = v
                order.append(u)
    assert len(order) == len(t)
    code = [None] * len(t)
    for v in reversed(order):
        code[v] = tuple(sorted(code[u] for u in t[v] if p[u] == v))
    orbit = [None] * len(t)
    orbit[r] = ()
    reps = {(): r}
    for v in order[1:]:
        orbit[v] = orbit[p[v]] + (code[v],)
        reps.setdefault(orbit[v], v)
    return p, code, orbit, reps

def centroids(t):
    p, c, _, _ = orient(t, 0)
    n = len(t)
    return [v for v in range(n)
            if 2*max([n-sz(c[v])] + [sz(c[u]) for u in t[v] if p[u] == v])
            <= n]

def subdivide(t,a,b):
    s=[set(x) for x in t] + [set()]
    s[a].remove(b)
    s[b].remove(a)
    k=len(t)
    add(s,a,k)
    add(s,b,k)
    return s,k

def tree_from_code(c):
    t=[set()]
    build(t,0,c)
    return t

def group_deck(D):
    """Key is (virtual-centroid flag, centroid-rooted canonical type)."""
    groups=defaultdict(Counter)
    for c,m in D.items():
        t=tree_from_code(c)
        z=centroids(t)
        assert len(z) in (1,2)
        bi=len(z)==2
        if bi:
            t,r=subdivide(t,*z)
        else:
            r=z[0]
        _, codes, orbits, _=orient(t,r)
        groups[bi,codes[r]][orbits[0]] += m
    return groups

def orbit_flow(code,w):
    """Aggregate incidence divergence and signed descendant sums."""
    t=tree_from_code(code)
    p, codes, orbit, rep=orient(t,0)
    assert set(w)<=set(rep)
    d={():w[()]}
    for o in rep:
        if not o:
            continue
        parent=o[:-1]
        parent_code=code if not parent else parent[-1]
        d[o]=w[o]-parent_code.count(o[-1])*w[parent]
    sub=d.copy()
    for o in sorted(rep,key=len,reverse=True):
        if o:
            sub[o[:-1]]+=sub[o]
    e={o:-sub[o] for o in rep if o}
    out=Counter()
    for o,k in e.items():
        out[o[:-1]]+=k
    return t,p,codes,orbit,rep,d,e,out

def normal_counts(flow, virtual=False):
    _,_,_,_,rep,d,e,out=flow
    assert out[()]%2==0
    return {o: (out[o] if o else (0 if virtual else out[o]//2))
            for o in rep}

def decode(D):
    """Return exact cycle-root subdeck, hanging bag, mode, stable depth."""
    h, H, _=recover_h_H(D)
    L=2*h+1
    groups=group_deck(D)
    flags={bi for bi,c in groups}
    flows={key:orbit_flow(key[1],w) for key,w in groups.items()}
    distance=0
    if flags=={True}:
        mode="balanced"
        # Add the canonical marker-root card of the subdivided bridge graph.
        endpoint=[(key,sum(m for o,m in w.items() if len(o)==1))
                  for key,w in groups.items()]
        endpoint=[(key,m) for key,m in endpoint if m]
        assert len(endpoint)==1 and endpoint[0][1]==2,endpoint
        key=endpoint[0][0]
        groups[key][()]+=1
        flows[key]=orbit_flow(key[1],groups[key])
    elif flags=={False}:
        apparent=sum(sum(normal_counts(f).values()) for f in flows.values())
        assert apparent>=L and (apparent-L)%2==0,(apparent,L)
        distance=(apparent-L)//2
        mode="stable" if distance else "central"
    else:
        mode="central"

    C=Counter()
    F=Counter()
    K=Counter()
    marker_classes=0
    for (bi,code),w in groups.items():
        f=flows[bi,code]
        t,p,codes,orbit,rep,d,e,out=f
        if mode!="central" and w[()]:
            # Exactly the marker's cut: one entry, two outgoing boundaries.
            marker_classes+=1
            assert w[()]==1
            assert d[()]==1
            assert all(x<=0 for o,x in d.items() if o)
            lost=[o for o,x in d.items() if o for _ in range(-x)]
            assert len(lost)==2 and lost[0][:-1]==lost[1][:-1],lost
            q=rep[lost[0][:-1]]
            C[rooted(t,q)]+=1
            pruned=[set(x) for x in t]
            for o in lost:
                u=next(u for u in pruned[q] if p[u]==q and orbit[u]==o)
                pruned[q].remove(u)
                pruned[u].remove(q)
            K.update(rooted(pruned,u,q) for u in pruned[q])
            continue

        virtual=mode=="central" and bi
        count=normal_counts(f,virtual)
        assert all(x>=0 for x in e.values()),(mode,e)
        assert all(0<=count[o]<=w[o] for o in rep),(mode,count,w)
        if virtual:
            assert w[()]==0 and count[()]==0
            a,b=t[0]
            t[a].remove(0);t[b].remove(0);t[0].clear()
            add(t,a,b)
        for o,v in rep.items():
            if count[o]:
                C[rooted(t,v)]+=count[o]
            if w[o]>count[o]:
                assert o,"off-cycle root cannot be the orientation root"
                F[o[-1]]+=w[o]-count[o]
    assert marker_classes==(0 if mode=="central" else 1)
    K.update(F)
    for c,m in F.items():
        for a in c:
            K[a]-=m
    assert all(x>=0 for x in K.values()),K
    assert sum(C.values())==L,(mode,C)
    return C,+K,mode,distance

def check_graph(g,cyc):
    n=len(g)
    L=len(cyc);h=(L-1)//2
    D=deck(g)
    C,K,mode,dist=decode(D)
    actualK=top_bag(g,cyc)
    center=centroids(bfs(g,cyc[0])[0])
    heavy=any(2*sz(c)>=n for c in actualK)
    assert (mode!="central")==heavy,(mode,actualK,n)
    if mode=="stable":
        assert len(center)==1 and center[0] not in cyc
        assert dist==depth_to_cycle(g,cyc)[center[0]]>0
    elif mode=="balanced":
        assert len(center)==2 and not all(v in cyc for v in center)
        g,_=subdivide(g,*center)
    else:
        assert all(v in cyc for v in center)
        assert dist==0
    # No graph labels or cycle positions were provided to decode().
    assert C==Counter(rooted(bfs(g,r)[0],r) for r in cyc),(mode,C)
    assert K==top_bag(g,cyc),(mode,K,top_bag(g,cyc))

    H=max(depth_to_cycle(g,cyc))
    word=attachments(g,cyc)
    assert H==max((1+ht(a) for a in K),default=0)
    u=next(i for i,c in enumerate(word) if ht(c)==H)
    r=cyc[(u+h)%L]
    T,d,p=bfs(g,r)
    signature=dihedral(word)
    compatible=tested=0
    for a,z in combinations(range(len(g)),2):
        if d[a]!=d[z] or d[a]!=h:
            continue
        Q=path(p,a,z)
        if len(Q)!=L:
            continue
        assert Q[h]==r
        tested+=1
        g2=[set(x) for x in T]
        add(g2,a,z)
        if max(depth_to_cycle(g2,Q))!=H or top_bag(g2,Q)!=K:
            continue
        compatible+=1
        assert cyc[u] in Q
        assert dihedral(attachments(g2,Q))==signature,(mode,word,r,a,z)
    assert compatible
    return mode, H>h, tested,compatible

def all_words(C,L,n):
    def rec(k,rem,word):
        if not k:
            if not rem and word==dihedral(word):
                yield word
            return
        for s in range(1,rem-k+2):
            for c in C[s]:
                yield from rec(k-1,rem-s,word+(c,))
    yield from rec(L,n,())

def exhaustive(N=11):
    C=rooted_catalogue(N-2)
    modes=Counter();tall=0;tested=0;compatible=0
    for n in range(3,N+1):
        m0=sum(modes.values())
        for L in range(3,n+1,2):
            for word in all_words(C,L,n):
                mode,t,a,b=check_graph(from_codes(word),list(range(L)))
                modes[mode]+=1;tall+=t;tested+=a;compatible+=b
        print("order",n,"graphs",sum(modes.values())-m0,flush=True)
    print("exhaustive modes",dict(modes),"tall",tall,"chords",tested,
          "compatible",compatible,flush=True)
    assert all(modes[m] for m in ("central","stable","balanced"))
    assert tall>0

def random_checks(seed=1132026121502,count=400):
    rng=random.Random(seed)
    modes=Counter();tall=0;tested=0;compatible=0
    for j in range(count):
        h=rng.randrange(1,10);L=2*h+1
        g=from_codes([()]*L)
        if j%4==0:
            # Heavy and potentially balanced long pendant path.
            u=rng.randrange(L)
            for _ in range(rng.randrange(h+1,3*L+1)):
                v=len(g);g.append(set());add(g,u,v);u=v
        for _ in range(rng.randrange(0,51)):
            u=rng.randrange(len(g))
            v=len(g);g.append(set());add(g,u,v)
        mode,t,a,b=check_graph(g,list(range(L)))
        modes[mode]+=1;tall+=t;tested+=a;compatible+=b
    print("random modes",dict(modes),"tall",tall,"chords",tested,
          "compatible",compatible,flush=True)
    assert tall>0

if __name__=="__main__":
    exhaustive()
    random_checks()
    print("PASS unrestricted odd-unicyclic reconstruction",flush=True)
