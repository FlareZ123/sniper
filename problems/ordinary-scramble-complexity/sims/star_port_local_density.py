#!/usr/bin/env python3
"""Finite diagnostics of local weight-two certificates and residual block density."""
from itertools import combinations, product
from random import Random
import json

def certified(n,edges,q):
    out=set()
    for r in range(2,min(q,n)+1):
        for vs in combinations(range(n),r):
            vset=set(vs)
            ee={e:w for e,w in edges.items() if w>=2 and set(e)<=vset}
            while True:
                adj={v:set() for v in vs}
                for a,b in ee: adj[a].add(b); adj[b].add(a)
                kill=[(a,b) for (a,b),w in ee.items() if w==2 and len(adj[a]&adj[b])<2]
                if not kill: break
                for e in kill: del ee[e]
            out.update(ee)
    return out

def check(n,E,q,F,cols):
    H={e:w for e,w in E.items() if e not in F}
    C=certified(n,H,q)
    Good={e:w for e,w in H.items() if w>=3 or e in C}
    orig=certified(n,E,q)
    marked=set().union(*(set(e) for e,w in E.items() if w<=2 and e not in orig))
    near=set().union(*(set(e) for e in F))
    for _ in range(q):
        near |= {b for a,b in E if a in near}|{a for a,b in E if b in near}
    marked |= near
    assert all(set(e)<=marked for e in H if e not in Good)
    checked=0
    for col in cols:
        cross={e:w for e,w in Good.items() if col[e[0]]!=col[e[1]]}
        unseen=set().union(*(set(e) for e in cross))
        while unseen:
            todo=[unseen.pop()]; comp=set(todo)
            while todo:
                v=todo.pop()
                for a,b in cross:
                    u=b if a==v else a if b==v else None
                    if u in unseen: unseen.remove(u);comp.add(u);todo.append(u)
            mass=sum(w for e,w in cross.items() if set(e)<=comp)
            assert 3*len(comp)<=2*mass,(n,E,q,F,col,comp,mass)
        checked+=1
    return checked

def main():
    rng=Random(2412026); graphs=states=partitions=0
    for n in range(2,5):
        pairs=list(combinations(range(n),2))
        for weights in product((0,2,3),repeat=len(pairs)):
            E={e:w for e,w in zip(pairs,weights) if w}
            graphs+=1
            for F in [set()]+[{e} for e in E]:
                states+=1
                partitions+=check(n,E,4,F,product(range(3),repeat=n))
    for _ in range(240):
        n=rng.randrange(5,9); E={e:rng.choice((1,2,2,3,4)) for e in combinations(range(n),2) if rng.random()<.65}
        q=rng.randrange(4,min(n,6)+1); F=set(rng.sample(list(E),min(len(E),rng.randrange(4))))
        graphs+=1;states+=1
        partitions+=check(n,E,q,F,[tuple(rng.randrange(3) for _ in range(n)) for _ in range(64)])
    print(json.dumps(dict(graphs=graphs,residual_states=states,partitions=partitions),sort_keys=True))
if __name__=='__main__':main()
