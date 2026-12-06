#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the grounded-L treewidth construction."""
from collections import deque
from itertools import combinations

def base(B,a,m):
    return {(s,j):(2*(B*j+a)*B**s,2*((B*j+a)*B**s+B**(s+1))+1,2*(s*B**m+(B*j+a)*B**s)) for s in range(m) for j in range(B**(m-s-1))}

def literal(S):
    order=sorted(S,key=lambda u:S[u][0]); E=set()
    assert len({S[u][0] for u in order})==len(order)
    assert len({S[u][2] for u in order})==len(order)
    for i,u in enumerate(order):
        x,r,h=S[u]
        for v in order[i+1:]:
            X,R,H=S[v]
            if X>=r:break
            if h<H:E.add(frozenset((u,v)))
    return E

def adjacency(V,E):
    adj={u:set() for u in V}
    for u,v in E:adj[u].add(v);adj[v].add(u)
    return adj

def clique_minor(adj,groups):
    allv=set();owner={}
    for i,g in enumerate(groups):
        assert g and not(allv&g)
        allv.update(g)
        for u in g:owner[u]=i
        seen={next(iter(g))};todo=list(seen)
        while todo:
            u=todo.pop();new=(adj[u]&g)-seen;seen.update(new);todo.extend(new)
        assert seen==g
    links={frozenset((owner[u],owner[v])) for u in owner for v in adj[u] if v in owner and owner[u]!=owner[v]}
    assert len(links)==len(groups)*(len(groups)-1)//2

def girth_at_least(adj,g):
    for s in adj:
        dist={s:0};parent={s:None};Q=deque([s])
        while Q:
            u=Q.popleft()
            if 2*dist[u]+1>=g:continue
            for v in adj[u]:
                if v not in dist:dist[v]=dist[u]+1;parent[v]=u;Q.append(v)
                elif parent[u]!=v and parent[v]!=u:assert dist[u]+dist[v]+1>=g

def check(B,a,m,q):
    S=base(B,a,m);E=literal(S);adj=adjacency(S,E);predicted=set()
    for s,j in S:
        if (s,j+1) in S:predicted.add(frozenset(((s,j),(s,j+1))))
        y=(j+1)*B**(s+1)
        for t in range(s+1,m):
            if y%B**t==0:
                z=y//B**t-a
                if z>=0 and z%B==0 and (t,z//B) in S:predicted.add(frozenset(((s,j),(t,z//B))))
    assert E==predicted
    assert all((u[1]-v[1])%2 for u,v in E)
    assert all(sum(v>u for v in adj[u])<=2 for u in S)
    clique_minor(adj,[{u for u in S if u[0]==s} for s in range(m)])
    g=min(a,B-a)+3;g+=g%2;girth_at_least(adj,g)
    pairs=set()
    for u in S:
        for v,w in combinations(adj[u],2):
            p=frozenset((v,w));assert p not in pairs;pairs.add(p)
    M=4*q+4
    T={(s,j,b):(M*x+b,M*r,M*h+q-b) for (s,j),(x,r,h) in S.items() for b in range(q)}
    F=literal(T);expected={frozenset(((*u,b),(*v,c))) for u,v in E for b in range(q) for c in range(q)}
    assert F==expected
    adj2=adjacency(T,F)
    assert all(sum(v[:2]>u[:2] for v in adj2[u])<=2*q for u in T)
    clique_minor(adj2,[{u for u in T if u[0] in (2*i,2*i+1) and u[2]==b} for i in range(m//2) for b in range(q)])
    return len(S),len(E),len(T),len(F)

if __name__=='__main__':
    totals=[0]*4;cases=0
    for B in (5,7,9,13,17):
        for a in range(2,B-1,2):
            for m in (2,3,4):
                if (B**m-1)//(B-1)>1000:continue
                for q in (1,2,3,5):
                    for i,x in enumerate(check(B,a,m,q)):totals[i]+=x
                    cases+=1
    print('PASS',cases,'base/blow-up cases; totals (base vertices, base edges, clone vertices, clone edges)=',totals)
