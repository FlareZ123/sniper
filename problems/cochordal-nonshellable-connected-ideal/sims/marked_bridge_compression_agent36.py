#!/usr/bin/env python3
"""Literal tests of the five-internal-vertex chain compression and shelling lift.
Agent36, 2026-12-05. No finite computation is a premise of the proof.
"""
from collections import Counter
from itertools import combinations
from random import Random
from three_component_star_agent36 import faces, attach, cm2
from two_component_flexible_graph_agent36 import good_graph

A,B,L2,L,X,R,R2=range(7)
CHAIN={A,L2,L,X,R,R2,B}
CENTRAL=tuple(sorted((L,X,R)))
ARTIFICIAL=tuple(sorted((L,R)))


def tri(*vs):return tuple(sorted(vs))


def model(rng):
    p=rng.randint(7,11);P=set(range(p));edges=set()
    chain=[A,L2,L,X,R,R2,B]
    edges|={tri(a,b) for a,b in zip(chain,chain[1:])}
    # The unmarked chain is a bridge path of the marked core.
    left=[A];right=[B]
    for i in range(7,p):
        side=rng.choice((left,right));edges.add(tri(rng.choice(side),i));side.append(i)
    core=[A,B]+list(range(7,p))
    root=[set(rng.sample(core,rng.randint(1,min(3,len(core))))) for _ in range(3)]
    n=p;H=set();c=rng.randint(1,3)
    for j in range(c):
        k=rng.randint(1,4);J=list(range(n,n+k));n+=k;H.update(J)
        for i in range(1,k):edges.add(tri(J[rng.randrange(i)],J[i]))
        for u,v in combinations(J,2):
            if rng.random()<0.20:edges.add(tri(u,v))
        for u in J:
            for v in core:
                if rng.random()<0.20:edges.add(tri(u,v))
            for Z in root:
                if rng.random()<0.08:Z.add(u)
        if not any((u in J) != (v in J) for u,v in edges):edges.add(tri(rng.choice(J),rng.choice(core)))
    # Guarantee |H|>=3 without changing the chain.
    while len(H)<3:
        v=n;n+=1;edges.add(tri(v,rng.choice(sorted(H))));H.add(v)
    k=rng.randint(2,7);clones=[X]+list(range(n,n+k-1));nn=n+k-1
    expanded=set(edges);expanded.remove(tri(L,X));expanded.remove(tri(X,R))
    path=[L]+clones+[R]
    expanded|={tri(a,b) for a,b in zip(path,path[1:])}
    def complex_of(N,E):
        adj=[0]*N
        for u,v in E:adj[u]|=1<<v;adj[v]|=1<<u
        masks=[sum(1<<v for v in S) for S in root];full=(1<<N)-1
        return {t for t in combinations(range(N),3) if good_graph(adj,masks,full^sum(1<<v for v in t))}
    return complex_of(n,edges),complex_of(nn,expanded),H,clones


def random_order(ts,base,rng):
    old=faces(base);remaining=sorted(ts-base);order=[]
    if not old:
        first=remaining.pop(rng.randrange(len(remaining)));order.append(first);old.update(faces([first]))
    while remaining:
        good=[i for i,t in enumerate(remaining) if attach(old,t)]
        if not good:return None
        i=rng.choice(good);t=remaining.pop(i);order.append(t);old.update(faces([t]))
    return order


def lift(tc,to,base,order,clones,ct):
    C=set(clones);oldc=faces(base);old=faces(base);done=set(base)
    assert base<=to
    def add(t):
        t=tri(*t)
        if t in done:return
        assert t in to,('not actual',t)
        assert not done or attach(old,t),('illegal',t,sorted(done),order)
        done.add(t);old.update(faces([t]))
    def seen(v):return (v,) in old
    def consecutive(path):
        for i in range(len(path)-2):add(path[i:i+3])
    def pair_propagate(w,reverse=False):
        chain=clones[::-1] if reverse else clones
        for a,b in zip(chain,chain[1:]):add((a,b,w))
    for t in order:
        assert not oldc or attach(oldc,t)
        first=not oldc
        if X not in t:add(t)
        else:
            new=(X,) not in oldc;others=set(t)-{X};external=others-CHAIN
            if t==CENTRAL:
                if new:
                    assert first
                    ct['intro central first']+=1
                    consecutive([L]+clones+[R])
                else:
                    if not seen(L):ct['central new left']+=1;add((L,clones[0],clones[1]))
                    if not seen(R):ct['central new right']+=1;add((clones[-2],clones[-1],R))
                    consecutive([L]+clones+[R])
            elif len(external)==2:
                u,v=sorted(external)
                for x in clones:add((x,u,v))
                if new:
                    ct['intro ordinary']+=1
                    w=next(w for w in (u,v) if tri(clones[0],clones[1],w) in to)
                    pair_propagate(w)
            elif len(external)==1:
                w=next(iter(external));z=next(iter(others-external));assert z in (L,R)
                reverse=z==R;end=clones[-1] if reverse else clones[0]
                add((end,z,w));pair_propagate(w,reverse)
                if new:ct['intro boundary pair']+=1
            else:
                assert others in ({L,L2},{R,R2}),t
                reverse=R in others;end=clones[-1] if reverse else clones[0]
                add((end,*others))
                if new:
                    ct['intro boundary triple']+=1
                    consecutive(([R2,R]+clones[::-1]) if reverse else ([L2,L]+clones))
        oldc.update(faces([t]))
        # Exact prefix invariant: every nonclone vertex has the same old status;
        # every compressed old edge has an active representative, except lr.
        assert {v[0] for v in old if len(v)==1 and v[0] not in C}=={v[0] for v in oldc if len(v)==1 and v[0]!=X}
        if (X,) in oldc:
            assert all(seen(v) for v in clones)
            assert all(tri(a,b) in old for a,b in zip(clones,clones[1:]))
        for e in oldc:
            if len(e)!=2 or e==ARTIFICIAL:continue
            if X not in e:assert e in old
            else:
                w=next(v for v in e if v!=X)
                if w not in CHAIN:assert all(tri(x,w) in old for x in clones)
                else:
                    assert w in (L,L2,R,R2)
                    assert tri(clones[0] if w in (L,L2) else clones[-1],w) in old
    for t in sorted(to-done):
        # Only internal consecutive triples and adjacent-clone pair triangles
        # can remain. All are legal by the active-adjacency invariant.
        assert len(set(t)&C)>=2,t
        add(t)
    assert done==to
    ct['lifted facets']+=len(to)-len(base)


def run(trials=300):
    rng=Random(36051205);ct=Counter()
    for _ in range(trials):
        tc,to,H,clones=model(rng);C=set(clones)
        image={tuple(sorted({X if v in C else v for v in f})) for f in faces(to)}
        expected=faces(tc)
        if CENTRAL in tc:
            expected-={CENTRAL,ARTIFICIAL};ct['nonbridge chain']+=1
        else:ct['ghost chain']+=1
        assert image==expected,('projection mismatch',image^expected)
        ct['projection tests']+=1
        if cm2(to):assert cm2(tc);ct['CM projections']+=1
        base={t for t in tc if set(t)<=H};assert base=={t for t in to if set(t)<=H}
        for mode in ('relative','full'):
            start=base if mode=='relative' else set()
            for retry in range(1):
                order=random_order(tc,start,rng)
                if order is not None:lift(tc,to,start,order,clones,ct);ct[mode+' lifts']+=1
    return ct

if __name__=='__main__':
    print(dict(run()),flush=True);print('PASS',flush=True)
