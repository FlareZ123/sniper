#!/usr/bin/env python3
"""Independent exact seed/switch certificate, Agent 36, 2026-12-01.

Standard library only.  The 41-vertex nonisomorphism proof is structural in
subcubic-rooted-switch-agent36.md; the code verifies all finite ingredients.
"""
from collections import Counter
from itertools import permutations

def edge(u, v):
    assert u != v
    return frozenset((u,v))

def parse(s):
    return {edge(int(e[0]),int(e[1])) for e in s.split()}

def rgs(n):
    def rec(p,m):
        if len(p)==n:
            yield tuple(p)
            return
        for x in range(m+2):
            yield from rec(p+[x],max(m,x))
    yield from rec([0],0)

def signature(es,n):
    counts=Counter()
    for p in rgs(n):
        k=max(p)+1
        sizes=[0]*k
        internal=[0]*k
        for x in p:
            sizes[x]+=1
        for u,v in es:
            if p[u]==p[v]:
                internal[p[u]]+=1
        counts[tuple(sorted(zip(sizes,internal)))]+=1
    return counts

def components(vs,es):
    adj={v:set() for v in vs}
    for u,v in es:
        adj[u].add(v); adj[v].add(u)
    todo=set(vs); out=[]
    while todo:
        seen={todo.pop()}
        queue=list(seen)
        for u in queue:
            for v in adj[u]-seen:
                seen.add(v); todo.discard(v); queue.append(v)
        out.append(seen)
    return out

def bridges(vs,es):
    assert len(components(vs,es))==1
    return {e for e in es if len(components(vs,es-{e}))>1}

def degree(vs,es):
    return {v:sum(v in e for e in es) for v in vs}

def check_switch(vs,es,P,Q,phi,tau=None,roots=None):
    assert P not in es and Q not in es
    assert set(phi)==set(vs)-P and set(phi.values())==set(vs)-Q
    mark=("merged",)
    image=lambda v: mark if v in P else phi[v]
    target=lambda v: mark if v in Q else v
    assert Counter(edge(image(u),image(v)) for u,v in es)==Counter(
        edge(target(u),target(v)) for u,v in es)
    if roots:
        u,v=roots
        assert phi[u]==v
        if tau is None:
            assert u==v
        else:
            assert set(tau)==set(vs)==set(tau.values())
            assert {edge(tau[x],tau[y]) for x,y in es}==es
            assert tau[u]==v

def main():
    a=parse("01 04 05 06 07 12 23 26 34 36 37 45 47")
    b=parse("01 04 05 06 07 12 17 23 26 34 35 36 56")
    sa,sb=signature(a,8),signature(b,8)
    assert sa==sb and sum(sa.values())==4140 and len(sa)==194
    assert not any({edge(p[u],p[v]) for u,v in a}==b for p in permutations(range(8)))
    print("original seed: 4140 partitions, 194 signatures, exact nonisomorphism")
    H=parse("07 24 38 34 27 15 58 56 36 16 08 47")
    P=edge(0,6); Q=edge(2,8)
    phi={1:0,3:3,8:4,7:5,2:1,4:6,5:7}
    check_switch(range(9),H,P,Q,phi,roots=(3,3))
    for e in [P,Q]:
        G=H|{e}; d=degree(range(9),G)
        assert max(d.values())==4 and d[3]==3
        assert not bridges(range(9),G)
        v=next(v for v in d if d[v]==4)
        neigh=[w for w in d if w!=v and edge(w,v) in G]
        assert any(edge(x,y) in G for i,x in enumerate(neigh) for y in neigh[i+1:])==(e==P)
    print("degree-four rooted seed: exact switch, degrees, bridges and nonisomorphism")
    E6=[(0,7),(5,8),(4,7),(5,6),(2,7),(1,5)]
    E3=[(2,4),(1,6),(0,8)]
    old={v for e in E6+E3 for v in e}
    K={edge(*e) for e in E6+E3}
    vs=set(old);H=set()
    def add(u,v):
        vs.update((u,v));H.add(edge(u,v))
    for i,(u,v) in enumerate(E6+E3):
        add(u,("s",i));add(("s",i),v)
    for b in range(2):
        for j in range(3):
            p=("p",b,j);a=("a",b,j);d=("d",b,j);l=("l",b,j)
            for x,y in [(p,a),(a,d),(d,("p",b,(j+1)%3)),(a,l),(p,("s",2*j+b))]:
                add(x,y)
    assert len(vs)==41 and len(H)==48
    phi={1:0,8:4,7:5,2:1,4:6,5:7}
    tau={0:8,8:0,5:7,7:5,1:2,2:1,6:4,4:6}
    for i in range(6):
        phi[("s",i)]=("s",(i+1)%6)
        tau[("s",i)]=("s",i^1)
    for i in range(3):
        phi[("s",6+i)]=("s",6+(i+1)%3)
        tau[("s",6+i)]=("s",6+[1,0,2][i])
    for t in "padl":
        for b in range(2):
            for j in range(3):
                phi[(t,b,j)]=(t,1-b,(j+b)%3)
                tau[(t,b,j)]=(t,1-b,j)
    roots=(("l",0,0),("l",1,0))
    check_switch(vs,H,P,Q,phi,tau,roots)
    for e,rt in zip((P,Q),roots):
        G=H|{e};d=degree(vs,G);B=bridges(vs,G)
        assert len(G)==49 and max(d.values())==3 and d[rt]==1
        assert len(B)==7
        C=components(vs,G-B)
        assert sorted(map(len,C))==[1,1,1,1,1,1,16,19]
        large=[c for c in C if len(c)>1]
        assert sum(any(u in large[0] and v in large[1] or v in large[0] and u in large[1]
                       for u,v in [tuple(e)]) for e in B)==1
    actions=set()
    order=sorted(old);e6=[edge(*e) for e in E6]
    for p in permutations(order):
        m=dict(zip(order,p))
        if edge(m[0],m[6])!=Q:continue
        if {edge(m[u],m[v]) for u,v in K}!=K:continue
        actions.add(tuple(e6.index(edge(m[u],m[v])) for u,v in E6))
    assert actions=={(1,0,3,4,5,2),(1,0,5,4,3,2)}
    def preserves(p):
        for i in (0,1):
            t=[p[i+2*j] for j in range(3)]
            if any((t[(j+1)%3]-t[j])%6!=2 for j in range(3)):
                return False
        return True
    assert not any(preserves(p) for p in actions)
    print("subcubic rooted seed: exact weighted switch, base automorphism, 41 vertices, 49 edges, seven bridges, incompatible oriented triples")

if __name__=="__main__":
    main()
