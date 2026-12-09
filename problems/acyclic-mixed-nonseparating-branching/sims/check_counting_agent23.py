"""Finite diagnostics for the two counting reductions (not the proof)."""
from itertools import combinations, product


def acyclic(n, edges):
    indeg = [0]*n
    out = [[] for _ in range(n)]
    for u,v in edges:
        indeg[v] += 1
        out[u].append(v)
    q = [v for v in range(n) if indeg[v] == 0]
    for v in q:
        for w in out[v]:
            indeg[w] -= 1
            if indeg[w] == 0:
                q.append(w)
    return len(q) == n


def conn(n, es, terminals):
    adj = [[] for _ in range(n)]
    for u,v in es:
        adj[u].append(v)
        adj[v].append(u)
    q = list(terminals)
    seen = set(q)
    for u in q:
        for v in adj[u]:
            if v not in seen:
                seen.add(v)
                q.append(v)
    return len(seen) == n


def instance(n, oriented, k):
    root=n
    total=n+1+2*n*k
    es=list(oriented)
    private=[]
    for v in range(n):
        for i in range(k):
            a=n+1+2*(v*k+i)
            b=a+1
            offset=len(es)
            es.extend([(root,a),(root,b),(a,b),(a,v),(b,v)])
            private.append((v,a,b,offset))
    incoming=[[] for _ in range(total)]
    for i,(_,v) in enumerate(es):
        incoming[v].append(i)
    return root,total,es,private,incoming


def literal(n, oriented,k):
    root,total,es,private,incoming=instance(n,oriented,k)
    valid=good=0
    for parents in product(*(incoming[v] for v in range(total) if v!=root)):
        selected=set(parents)
        if any(not conn(4, [edge for j,edge in enumerate([(0,1),(0,2),(1,2),(1,3),(2,3)]) if off+j not in selected], [0,3]) for _,_,_,off in private):
            continue
        valid+=1
        if conn(total,(e for i,e in enumerate(es) if i not in selected),[root]):
            good+=1
    return valid,good


def predicted(n,oriented,k):
    ds=[sum(v==w for _,w in oriented) for v in range(n)]
    from math import prod
    return prod((2**k*d+3*k*2**(k-1)) for d in ds)


def main():
    cases=0
    candidates=0
    for n in range(1,4):
        edges=list(combinations(range(n),2))
        for present in product([False,True],repeat=len(edges)):
            G=[e for e,p in zip(edges,present) if p]
            for orientations in product([False,True],repeat=len(G)):
                O=[(v,u) if flip else (u,v) for (u,v),flip in zip(G,orientations)]
                for k in (1,2):
                    root,total,es,private,_=instance(n,O,k)
                    assert acyclic(total,es)==acyclic(n,O)
                    if not acyclic(n,O):
                        continue
                    valid,good=literal(n,O,k)
                    assert valid==predicted(n,O,k),(n,O,k,valid,good)
                    if k>=2:
                        assert good>0
                    assert (valid-good)*2**(k-1)<=n*valid
                    cases+=1
                    candidates+=valid
    print(f'{cases} acyclic graph/orientation/k cases passed; {candidates} locally admissible candidate parent selections checked')

if __name__=='__main__':
    main()
