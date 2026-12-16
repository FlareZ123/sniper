#!/usr/bin/env python3
"""Exact replay of maximum antineighborhood lemma and circuit construction."""
from itertools import combinations
from random import Random
from fractions import Fraction

def components(vertices, adjacency):
    todo=set(vertices); out=[]
    while todo:
        start=min(todo); todo.remove(start); seen={start}; queue=[start]
        for u in queue:
            new=todo & adjacency[u]; todo-=new; seen|=new; queue.extend(sorted(new))
        out.append(seen)
    return out

def check(n, edges, weights):
    N=[set() for _ in range(n)]
    for i,j in edges: N[i].add(j); N[j].add(i)
    if not edges: return 0
    allv=set(range(n)); bar=[allv-N[i]-{i} for i in range(n)]
    _,v,C=max((len(C),v,C) for v in range(n) for C in components(N[v],bar))
    A={a for a in allv-C if C<=N[a]}; B=allv-A-C
    assert v in A
    assert all(not (N[a]&B) for a in A)
    E=set(edges); G={e:set() for e in E}
    for u in range(n):
        for x,y in combinations(sorted(N[u]),2):
            if y not in N[x]:
                e=tuple(sorted((u,x))); f=tuple(sorted((u,y)))
                G[e].add(f);G[f].add(e)
    gc=components(E,G)
    if N[v]!=C:
        x=next(iter(N[v]-C)); assert x in A
        internal={e for e in E if set(e)<=A}
        assert tuple(sorted((v,x))) in internal
        assert all(G[e]<=internal for e in internal)
        assert len(gc)>1
    if len(gc)!=1: return 1
    assert N[v]==C
    incident={tuple(sorted((v,x))) for x in N[v]}
    assert len(components(incident,G))==1
    sign={e:(1 if e[0]==v else -1) for e in incident}
    queue=sorted(incident)
    for e in queue:
        for f in sorted(G[e]):
            if f in sign: continue
            u=next(iter(set(e)&set(f)))
            sign[f]=sign[e]*(1 if e[0]==u else -1)*(1 if f[0]==u else -1)
            queue.append(f)
    assert set(sign)==E
    lam=Fraction(1,sum(weights[i] for i in N[v]))
    co={e:lam*s for e,s in sign.items()}
    def out(u,e):return co[e] if e[0]==u else -co[e]
    L={e:set() for e in E}
    for e in E:
        for f in G[e]:
            u=next(iter(set(e)&set(f)))
            if out(u,e)==out(u,f): L[e].add(f)
    assert len(components(E,L))==1
    assert sum(weights[x]*out(v,tuple(sorted((v,x)))) for x in N[v])==1
    assert all(co.values())
    return 2

def main():
    counts=[0,0,0]; seeded=[0,0,0]
    for n in range(1,7):
        pairs=list(combinations(range(n),2)); w=[i*i+1 for i in range(n)]
        for mask in range(1<<len(pairs)):
            edges=[e for i,e in enumerate(pairs) if mask>>i&1]
            counts[check(n,edges,w)]+=1
    rng=Random(3012026)
    for n in range(7,21):
        for _ in range(120):
            p=rng.randrange(1,100); pairs=list(combinations(range(n),2))
            edges=[e for e in pairs if rng.randrange(100)<p]
            w=[rng.randrange(1,100) for _ in range(n)]
            seeded[check(n,edges,w)]+=1
    print('exhaustive n<=6 (edgeless, disconnected Gallai, connected Gallai):',counts)
    print('seeded n=7..20:',seeded)
    print('PASS')
if __name__=='__main__':main()
