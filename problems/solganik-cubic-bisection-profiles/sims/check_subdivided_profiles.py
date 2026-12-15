#!/usr/bin/env python3
"""Literal reconstruction of three profiles for once-subdivided bipartite hosts."""
from itertools import product
from random import Random

def assign(edges, caps):
    edges=sorted(edges); owners=[None]*len(edges); slots={v:[] for v in caps}
    def aug(i,seen):
        for v in edges[i]:
            if v in seen:continue
            seen.add(v)
            if len(slots[v])<caps[v]:
                slots[v].append(i);owners[i]=v;return True
            for j in slots[v][:]:
                if aug(j,seen):
                    slots[v].remove(j);slots[v].append(i);owners[i]=v;return True
        return False
    for i in range(len(edges)):
        assert aug(i,set()),(edges,caps,i,owners)
    return dict(zip(edges,owners))

def check(H,A,S,e):
    n=len(H); u,v=e
    if u not in A:u,v=v,u
    assert u in A and v not in A
    root=tuple(sorted(e));ports={edge:n+i for i,edge in enumerate(sorted(S))}
    p=ports[root]
    N=[set() for _ in range(n+len(S))]
    def add(a,b):N[a].add(b);N[b].add(a)
    for a in range(n):
        for b in H[a]:
            if a>b:continue
            if (a,b) in S:
                q=ports[(a,b)];add(a,q);add(b,q)
            else:add(a,b)
    def ed(a,b):return tuple(sorted((a,b)))
    def sub(a,b):return ed(a,b) in S
    def same_components(red):
        unseen=set(range(len(N)));comps=[]
        while unseen:
            a=min(unseen);s=a in red;C={a};stack=[a]
            while stack:
                b=stack.pop();W={c for c in N[b] if (c in red)==s}
                assert len(W)<=2,(H,S,e,red,b,W)
                for c in W-C:C.add(c);stack.append(c)
            unseen-=C
            assert len(C)<=3 and sum(len(N[x]&C) for x in C)==2*(len(C)-1),(H,S,e,red,C)
            comps.append((s,C))
        return comps
    def verify(red,adjust,expected):
        comps=same_components(red)
        s=next(len(C) for _,C in comps if p in C)
        d=2*len(red)-len(N)
        h=sum(1 if color else -1 for color,C in comps if len(C)==3 and p not in C)
        for q in ports.values():
            if q==p:continue
            sg=1 if q in red else -1
            d-=sg
            if q in adjust:h-=sg
        assert (s,d,h)==expected,((s,d,h),expected,H,S,e,red,adjust)
    caps={i:2 for i in range(n)};caps[u]=0
    own=assign(S-{root},caps)
    red=set(A)|{p}|{ports[edge] for edge,a in own.items() if a in A}
    adjust=set()
    for color,C in same_components(red):
        if len(C)==3 and p not in C:adjust.add(min(C-set(range(n))))
    verify(red,adjust,(2,1,0))
    B=set(A)-{u}; U=H[u]-{v};k=sum(not sub(u,a) for a in U)
    caps={i:2 for i in range(n) if i!=u}
    for a in U:
        if not sub(u,a):caps[a]=0
    rest={edge for edge in S if u not in edge}
    own=assign(rest,caps)
    red=B|{p}|{ports[edge] for edge in S if u in edge}|{ports[edge] for edge,a in own.items() if a in B}
    adjust=set()
    for color,C in same_components(red):
        if len(C)==3 and p not in C and u not in C:adjust.add(min(C-set(range(n))))
    verify(red,adjust,(1,-1,-int(k==2)))
    w,z=sorted(U,key=lambda a:(sub(u,a),sum(not sub(a,b) for b in H[a]-{u}),a))
    Csign=B|{w};caps={i:2 for i in range(n) if i not in (u,w)}
    bans={a for a in H[w]-{u} if not sub(w,a)}
    for a in bans:caps[a]=0
    if not sub(u,z):caps[z]=1;assert len({a for a in bans if a in H[z] and sub(a,z)})<=1
    rest={edge for edge in S if u not in edge and w not in edge}
    own=assign(rest,caps)
    red=Csign|{p}|({ports[ed(u,z)]} if sub(u,z) else set())|{ports[edge] for edge,a in own.items() if a in Csign}
    adjust=set()
    for color,C in same_components(red):
        if len(C)==3 and p not in C and w not in C:adjust.add(min(C-set(range(n))))
    if len(bans)<2:
        a=next(a for a in H[w]-{u} if sub(w,a));adjust.add(ports[ed(w,a)])
    verify(red,adjust,(1,1,1))

def graph(n,edges):
    H=[set() for _ in range(n)]
    for u,v in edges:H[u].add(v);H[v].add(u)
    return H

if __name__=='__main__':
    rng=Random(31151215);count=0
    E=list(product(range(3),range(3,6)));H=graph(6,E)
    for mask in range(1,1<<len(E)):
        S={e for i,e in enumerate(E) if mask>>i&1}
        for e in S:check(H,set(range(3)),S,e);count+=1
    print('K3,3 all nonempty subdivision subsets and roots:',count)
    for m in range(3,61):
        for _ in range(100):
            E=[]
            for i in range(3):
                for attempt in range(100):
                    p=list(range(m));rng.shuffle(p)
                    if all((a,m+b) not in E for a,b in enumerate(p)):break
                else:break
                E+= [(a,m+b) for a,b in enumerate(p)]
            if len(E)!=3*m:continue
            H=graph(2*m,E);V={0};stack=[0]
            while stack:
                a=stack.pop()
                for b in H[a]-V:V.add(b);stack.append(b)
            if len(V)!=2*m:continue
            q=rng.random();S={e for e in E if rng.random()<q}
            if not S:continue
            for e in rng.sample(sorted(S),min(5,len(S))):check(H,set(range(m)),S,e);count+=1
    print('total exact constructed profile checks:',count)
    assert count==29764
