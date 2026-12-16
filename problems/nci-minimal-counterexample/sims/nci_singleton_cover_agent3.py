#!/usr/bin/env python3
"""Finite diagnostics for singleton deletion and compatible-upset covers.
Run beside nci_multiplier_cut_agent3.py (standard library only).
"""
from itertools import combinations
from nci_multiplier_cut_agent3 import (
    le, rowsort, coeff, dependencies, components, compatible,
    all_upsets, all_closures, random_closure, lifted_word, replay, inverse,
    columns, bfs,
)
import random


def lattice(rows):
    F=set(rows)
    if 0 not in F: return False
    for a,b in combinations(F,2):
        lower=[x for x in F if le(x,a) and le(x,b)]
        upper=[x for x in F if le(a,x) and le(b,x)]
        m=max(lower,key=int.bit_count)
        if not all(le(x,m) for x in lower): return False
        if not upper: return False
        j=min(upper,key=int.bit_count)
        if not all(le(j,x) for x in upper): return False
    return True


def deletion_word(rows,I):
    F=set(rows); V=F-{0}; c=coeff(F); I=set(I); G=F-I
    assert I and I<=V and lattice(G)
    assert all(compatible(F,{a},c) for a in I)
    assert all(not v or c[t] for t,v in coeff(G).items() if t)
    g=bfs(G); assert g is not None
    q={a:{t for t in V if t!=a and le(a,t)} for a in I}
    h={a:lifted_word(F,q[a]) for a in I}
    C=columns(F); state=0; word=[]
    def move(sg,s):
        nonlocal state
        m=C[s]; assert c[s] and state&m==(0 if sg==1 else m)
        state^=m; word.append((sg,s))
    def prep(a,want):
        bit=1<<rowsort(V).index(a)
        if bool(state&bit)==want: return
        Q=C[a]^bit
        assert state&Q in (0,Q)
        # Q empty: +D(a),-Q. Q full: -Q,+D(a).
        add=[(1,a)]+inverse(h[a]) if state&Q==0 else inverse(h[a])+[(1,a)]
        if not want: add=inverse(add)
        for sg,s in add: move(sg,s)
    for sg,s in g:
        for a in reversed(rowsort(I)):
            if le(s,a): prep(a,sg==-1)
        move(sg,s)
    for a in reversed(rowsort(I)): prep(a,True)
    replay(F,word)
    return word


def cover_word(F,Q,R):
    V=set(F)-{0}; assert Q|R==V and Q!=V and R!=V
    c=coeff(F); S=Q&R
    assert all(compatible(F,X,c) for X in (Q,R,S))
    w=lifted_word(F,Q)+inverse(lifted_word(F,S))+lifted_word(F,R)
    replay(F,w)
    return w


def faces(facets):
    U=0; F={0}
    for t in facets:
        U|=t
        s=t
        while s: F.add(s); s=(s-1)&t
    F.add(U); return F


def sphere_cycle(l):
    # Octahedral sphere, one triangle with free opposite edge, and a cycle at z-.
    tri=[(1<<x)|(1<<y)|(1<<z) for x in (0,1) for y in (2,3) for z in (4,5)]
    tri.append(1|2|16)
    cycle=[5]+list(range(6,l+5))
    edges=[(1<<cycle[i])|(1<<cycle[(i+1)%l]) for i in range(l)]
    F=faces(tri+edges); U=max(F)
    c,d=dependencies(F)
    assert c[U]==0 and all(c[s] for s in F-{0,U}) and len(components(F,d))==1
    assert compatible(F,{3},c) and lattice(F-{3})
    assert len(F)==2*l+29
    return F


def rp2(subdivisions):
    # Six-vertex projective-plane triangulation: 10 facets, 15 edges, links C5.
    tri=[(0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5),
         (1,2,5),(1,3,4),(1,4,5),(2,3,4),(2,3,5)]
    for i in range(subdivisions):
        a,b,c=tri.pop(0); v=6+i
        tri.extend([(a,b,v),(b,c,v),(c,a,v)])
    T=[sum(1<<i for i in t) for t in tri]; F=faces(T); U=max(F)
    c,d=dependencies(F)
    assert c[U]==0 and all(c[s] for s in F-{0,U})
    assert len(components(F,d))==1 and not any(compatible(F,{s},c) for s in F-{0})
    t=T[0]; D={s for s in F-{0} if s!=t and le(s,t)}
    assert compatible(F,D,c)
    Q=F-{0}-D; R={s for s in F-{0} if s&t}
    assert Q|R==F-{0} and Q!=F-{0} and R!=F-{0}
    assert all(compatible(F,X,c) for X in (Q,R,Q&R))
    assert len(F)==33+6*subdivisions
    return F,Q,R


def main():
    n=dele=cover=both=strongdele=strongcover=0; replayd=replayc=0; maxd=maxc=0
    for k in range(1,5):
        for F in all_closures(k):
            n+=1; V=F-{0}; c,edges=dependencies(F); U=max(F)
            isolated=V-{s for z,s in edges}-{z for z,s in edges}
            assert isolated=={s for s in V if compatible(F,{s},c)}
            ds=[s for s in isolated if lattice(F-{s})]
            # Include simultaneous two-coordinate deletions, with every guard replayed.
            Is=[{s} for s in ds]+[set(x) for x in combinations(isolated,2) if lattice(F-set(x))]
            if Is: dele+=1
            for I in Is:
                w=deletion_word(F,I); replayd+=1; maxd=max(maxd,len(w))
            qs=[Q for Q in all_upsets(F) if Q and Q!=V and compatible(F,Q,c)]
            pairs=[(Q,R) for Q,R in combinations(qs,2) if Q|R==V]
            if pairs: cover+=1
            for Q,R in pairs:
                w=cover_word(F,Q,R); replayc+=1; maxc=max(maxc,len(w))
            if Is and pairs: both+=1
            if c[U]==0 and len(components(F,edges))==1:
                strongdele+=bool(Is); strongcover+=bool(pairs)
    print('exhaustive families, deletion families, cover families, both:',n,dele,cover,both)
    print('all singleton/two-coordinate deletion replays, max length:',replayd,maxd)
    print('all cover-pair replays, max length:',replayc,maxc)
    print('zero-top strongly connected families with deletion/cover:',strongdele,strongcover)
    rng=random.Random(20261205); dcount=ccount=0
    for k in range(5,8):
        for _ in range(100):
            F=random_closure(k,rng); V=F-{0}; c,edges=dependencies(F)
            if len(F)>18: continue
            ds=[s for s in V if compatible(F,{s},c) and lattice(F-{s})]
            if ds:
                deletion_word(F,{ds[0]}); dcount+=1
            qs=[Q for Q in all_upsets(F) if Q and Q!=V and compatible(F,Q,c)]
            pair=next(((Q,R) for Q,R in combinations(qs,2) if Q|R==V),None)
            if pair: cover_word(F,*pair); ccount+=1
    print('seeded larger deletion/cover replays:',dcount,ccount)
    print('sphere-cycle witnesses (cycle, order):',[(l,len(sphere_cycle(l))) for l in range(4,21)])
    print('RP2 witnesses (subdivisions, order):',[(i,len(rp2(i)[0])) for i in range(11)])

if __name__=='__main__': main()

# Constructive closed two-complex theorem (not just minimum-order reduction).
def st_order(vertices,edges):
    V=set(vertices); adj={v:set() for v in V}
    for e in edges:
        a,b=[v for v in V if le(v,e)]
        adj[a].add(b); adj[b].add(a)
    s=min(V); t=min(adj[s])
    def path(a,b,allowed,forbidden_edge=None):
        queue=[a]; pred={a:None}
        for x in queue:
            if x==b:
                p=[]
                while x is not None: p.append(x); x=pred[x]
                return p[::-1]
            for y in sorted(adj[x]):
                if y in allowed and y not in pred and {x,y}!=forbidden_edge:
                    pred[y]=x; queue.append(y)
        return None
    order=path(s,t,V,{s,t}); assert order and len(order)>=3
    while len(order)<len(V):
        inside=set(order); start=min(V-inside); comp={start}; queue=[start]
        for x in queue:
            for y in sorted(adj[x]-inside-comp): comp.add(y); queue.append(y)
        ends=sorted(set.union(*(adj[x] for x in comp))&inside,key=order.index)
        assert len(ends)>=2
        a,b=ends[:2]; x=min(adj[a]&comp); y=min(adj[b]&comp)
        ear=path(x,y,comp); assert ear
        k=order.index(a)+1; order[k:k]=ear
    assert all(adj[v]&set(order[:i]) for i,v in enumerate(order) if i)
    assert all(adj[v]&set(order[i+1:]) for i,v in enumerate(order) if i<len(order)-1)
    return order


def surface_word(rows):
    F=set(rows); V=F-{0}; U=max(V,key=int.bit_count); c=coeff(F)
    vertices={s for s in V if s.bit_count()==1}
    edges={s for s in V if s.bit_count()==2}
    B={s for s in V if s.bit_count()==3 and s!=U}; m=len(B)
    assert F=={0,U}|vertices|edges|B and c[U]==0
    assert all(sum(le(e,f) for f in B)==2 for e in edges)
    order=st_order(vertices,edges)
    # Verify biconnectivity directly (not needed by the constructive algorithm).
    for v in vertices:
        R=vertices-{v}; seen={min(R)}; q=list(seen)
        for a in q:
            for b in sorted(R-seen):
                if (a|b) in edges: seen.add(b); q.append(b)
        assert seen==R
    C=columns(F); index={t:i for i,t in enumerate(rowsort(V))}; state=0; word=[]
    def present(s): return bool(state>>index[s]&1)
    def move(sg,s):
        nonlocal state
        mask=C[s]; assert c[s] and state&mask==(0 if sg==1 else mask)
        state^=mask; word.append((sg,s))
        assert int(present(U))==sum(present(t) for t in B)+sum(present(t) for t in vertices)-sum(present(t) for t in edges)
    def prepare(sg,required):
        want=sg==-1
        active={f for f in B if present(f)}
        if present(U)!=want:
            if want:
                f=min(B-active); move(1,f); active.add(f)
            else:
                f=min(active); move(-1,f); active.remove(f)
        assert len(active)>=len(required) if want else len(active)+len(required)<=m
        while True:
            bad=(required-active) if want else (required&active)
            if not bad: break
            x=min(bad)
            if want:
                y=min(active-required); move(-1,y); move(1,x); active.remove(y); active.add(x)
            else:
                y=min(B-active-required); move(1,y); move(-1,x); active.add(y); active.remove(x)
    S=set(); cleared=set(); earlymax=0
    for v in order:
        T=vertices-S; T1=T-{v}
        # Every currently present boundary edge to v must be cleared.
        for e in sorted(edges):
            if le(v,e) and any(le(a,e) for a in S) and present(e):
                prepare(-1,{f for f in B if le(e,f)}); move(-1,e); cleared.add(e)
        E1={e for e in edges if all(a in T1 for a in vertices if le(a,e))}
        outside={e for e in cleared if any(le(a,e) for a in S) and any(le(a,e) for a in T1)}
        if T1 and len(E1)==len(T1)-1:
            if not outside:
                e=min(e for e in edges if any(le(a,e) for a in S) and any(le(a,e) for a in T1))
                assert present(e)
                prepare(-1,{f for f in B if le(e,f)}); move(-1,e); cleared.add(e); outside.add(e)
            assert len(outside)==1
        else: assert not outside
        earlymax=max(earlymax,len(outside))
        d={f for f in B if le(v,f)}
        prepare(1,d); move(1,v); S.add(v)
        assert all(present(e) for e in edges if all(a in S for a in vertices if le(a,e)))
    assert len(cleared)==len(edges)
    if not present(U): move(1,min(f for f in B if not present(f)))
    replay(F,word)
    assert [s for sg,s in word if sg==1 and s in vertices]==order
    assert sorted(s for sg,s in word if sg==-1 and s in edges)==sorted(edges)
    assert all(s in B or (s in vertices and sg==1) or (s in edges and sg==-1) for sg,s in word)
    return word,earlymax


def surface_tests():
    print('constructive RP2 left-linear winners (subdivision, order, word length, early maximum):',
          [(i,len(F),len(w),early) for i in range(31) for F,_,_ in [rp2(i)] for w,early in [surface_word(F)]])
    rng=random.Random(11335); lengths=[]
    F,_,_=rp2(0)
    base=[s for s in F if s.bit_count()==3]
    for _ in range(100):
        T=base[:]
        for i in range(rng.randrange(1,21)):
            f=T.pop(rng.randrange(len(T))); v=1<<(6+i)
            T.extend([f^a|v for a in [1<<j for j in range(6+i) if f>>j&1]])
        F=faces(T); w,early=surface_word(F); lengths.append(len(w))
    print('random face subdivisions 100 full guard replays, max word:',max(lengths))

if __name__=='__main__': surface_tests()
