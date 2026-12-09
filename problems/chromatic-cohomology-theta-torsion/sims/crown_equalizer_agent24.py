#!/usr/bin/env python3
"""Exact elementary-collapse and orientation checks for crown equalizers."""
from itertools import combinations
from collections import Counter, defaultdict

PATCHES=[
 [(0,2,3,4,6,7),(0,1,4,5,6,9),(1,3,6,7,8),(0,1,2,7,9)],
 [(0,2,3,4,7,8),(1,3,4,5,6,8),(0,2,4,5,9),(1,2,5,7,8,9)],
 [(0,2,3,7,8,9),(0,3,4,5,6,9),(1,3,4,5,6,8),(1,2,5,7,8,9)]]
SPHERE=[tuple(map(int,t)) for t in
 "023 029 034 045 059 127 129 136 138 145 146 159 178 237 346 378".split()]

def simplices(F):
    return {sum(1<<v for v in x) for f in F for k in range(1,len(f)+1)
            for x in combinations(f,k)}

def collapse(F,target):
    K=simplices(F); S=simplices(target)
    assert S<=K
    n=max(v for f in F for v in f)+1
    steps=0
    while K!=S:
        M=[f for f in K if not any((f|(1<<i)) in K for i in range(n) if not f>>i&1)]
        choices=[]
        for f in M:
            if f in S: continue
            for i in range(n):
                if not f>>i&1: continue
                g=f^(1<<i)
                if not g or g in S: continue
                if sum((g&h)==g for h in M)==1: choices.append((f,g))
        assert choices, ("collapse stuck",len(K-S))
        f,g=max(choices,key=lambda x:(x[0].bit_count(),x[0],x[1]))
        assert g in K and f in K
        K.remove(f); K.remove(g);steps+=1
    return steps

def sphere_orientation(F):
    E=defaultdict(list)
    for i,t in enumerate(F):
        for j in range(3): E[t[:j]+t[j+1:]].append((i,(-1)**j))
    assert all(len(a)==2 for a in E.values())
    V={v for t in F for v in t}
    assert len(V)-len(E)+len(F)==2
    for v in V:
        D=defaultdict(set)
        for t in F:
            if v in t:
                a,b=(u for u in t if u!=v);D[a].add(b);D[b].add(a)
        assert all(len(a)==2 for a in D.values())
        seen={next(iter(D))};todo=list(seen)
        while todo:
            for u in D[todo.pop()]-seen: seen.add(u);todo.append(u)
        assert seen==set(D)
    adj=defaultdict(list)
    for (i,a),(j,b) in E.values():
        adj[i].append((j,-a*b));adj[j].append((i,-a*b))
    signs={0:1};todo=[0]
    while todo:
        i=todo.pop()
        for j,s in adj[i]:
            if j in signs: assert signs[j]==signs[i]*s
            else: signs[j]=signs[i]*s;todo.append(j)
    assert len(signs)==len(F)
    return signs

def check_small():
    F=[f for P in PATCHES for f in P];d=Counter(v for f in F for v in f)
    assert sorted(d.values())==[6]+[7]*9 and max(map(len,F))==6
    assert len(simplices(F))==300 and len(simplices(SPHERE))==50
    assert collapse(F,SPHERE)==125
    signs=sphere_orientation(SPHERE)
    for P,steps in zip(PATCHES,(54,68,78)):
        assert collapse(P,SPHERE)==steps
        A=list(map(set,P))
        L=[set.intersection(*(a for j,a in enumerate(A) if i!=j)) for i in range(4)]
        assert all(len(a)==1 for a in L)
        L=[next(iter(a)) for a in L]
        assert all((L[i] in A[j])==(i!=j) for i in range(4) for j in range(4))
        h={v:min(i for i in range(4) if v not in A[i]) for v in d}
        assert all(h[v]==i for i,v in enumerate(L))
        degree=0
        for i,t in enumerate(SPHERE):
            x=[h[v] for v in t]
            if set(x)=={1,2,3}:
                degree+=signs[i]*(-1)**sum(a>b for j,a in enumerate(x) for b in x[j+1:])
        assert abs(degree)==1
        print("port",L,"projection degree",degree,"relative collapses",steps)
    print("PASS 22-vertex equalizer, full relative collapse 125")

def chain(m):
    C=list(range(4));ports=[tuple(C)]
    E={(u,v) for i,u in enumerate(C) for j,v in enumerate(C) if i!=j}
    for t in range(m-1):
        for i in range(4):
            w=4*(t+1)+i
            E.update((w,C[j]) for j in range(4) if j!=i)
            E.update((C[j],w) for j in range(4) if j!=i)
            C[i]=w
        ports.append(tuple(C))
    d=Counter(u for u,v in E);e=Counter(v for u,v in E)
    assert len(d)==len(e)==4*m and len(E)==24*m-12
    assert max(max(d.values()),max(e.values()))<=6
    for i,P in enumerate(ports):
        assert all(((u,v) in E)==(u!=v) for u in P for v in P)
        D=[d[v] for v in P];R=[e[v] for v in P]
        expected=([3]*4 if m==1 else [3,4,5,6] if i==0 else [6,5,4,3] if i==m-1 else [6]*4)
        assert D==R==expected
    for w in range(4*m-1,3,-1):
        old=w-4
        assert {v for u,v in E if u==w}<={v for u,v in E if u==old}
        assert {u for u,v in E if v==w}<={u for u,v in E if v==old}
        E={(u,v) for u,v in E if u!=w and v!=w}
    assert E=={(i,j) for i in range(4) for j in range(4) if i!=j}

if __name__=="__main__":
    check_small()
    for m in range(1,101): chain(m)
    print("PASS 100 chain equalizers")
