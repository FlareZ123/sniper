"""Constructive bound on local antimagic total weights under subdivision.

Pure Python 3, no dependencies. All graph vertices are 0,...,n-1.
A chain may begin and end at the same hub; the graph itself is simple.
Run as script for seeded property tests of both branches of the proof.
"""
from random import Random


def edge(u, v):
    return (min(u, v), max(u, v))


def construct(n, edges):
    es = [edge(*e) for e in edges]
    E = set(es)
    assert len(E) == len(es) and all(0 <= u < v < n for u,v in E)
    adj = [set() for _ in range(n)]
    for u,v in E:
        adj[u].add(v)
        adj[v].add(u)
    H = {v for v in range(n) if len(adj[v]) != 2}
    seen = set()
    comps = 0
    for a in range(n):
        if a in seen:
            continue
        comps += 1
        C = {a}
        queue = [a]
        for u in queue:
            for v in adj[u] - C:
                C.add(v)
                queue.append(v)
        seen.update(C)
        if C.isdisjoint(H):
            H.add(min(C))
    assert len(seen) == n
    # Every edge belongs to one maximal chain with internal degree-two
    # nonhubs. A chain can be a single edge or return to its starting hub.
    todo = E.copy()
    chains = []
    for a in sorted(H):
        for b in sorted(adj[a]):
            if edge(a,b) not in todo:
                continue
            walk = [a,b]
            todo.remove(edge(a,b))
            while walk[-1] not in H:
                prev, cur = walk[-2:]
                nxt, = adj[cur] - {prev}
                todo.remove(edge(cur,nxt))
                walk.append(nxt)
            chains.append(walk)
    assert not todo
    h,p,m = len(H),len(chains),len(E)
    D = max((len(a) for a in adj), default=0)
    assert m-p+h == n
    assert sorted(v for C in chains for v in C[1:-1]) == sorted(set(range(n))-H)
    # Path blocks.
    labels = {}
    elab = {}
    reservoirs = []
    K = 0
    for j,C in enumerate(chains):
        L = len(C)-1
        a = (L+1)//2
        for i in range(1,L+1):
            elab[edge(C[i-1],C[i])] = K + ((i+1)//2 if i%2 else a+i//2)
        for i in range(1,L):
            k = i-1 if i%2 == 0 else i+1 if i+1<L else i
            labels[C[i]] = K+2*L-k
        W = 3*K+2*L+a+1
        for i in range(2,L-2,2):
            reservoirs.append((C[i],j,W-1))
        assert len(range(2,L-2,2)) == max(0,(L-3)//2)
        K += 2*L-1
    for i,v in enumerate(sorted(H),1):
        labels[v]=K+i
    assert K+h==m+n
    assert set(labels)==set(range(n)) and set(elab)==E
    assert sorted(list(labels.values())+list(elab.values()))==list(range(1,n+m+1))
    s=[sum(elab[edge(v,u)] for u in adj[v]) for v in range(n)]
    wt=lambda v: labels[v]+s[v]
    assert all(wt(u)!=wt(v) for u,v in E if u not in H and v not in H)
    R={v for v,_,_ in reservoirs}
    assert len(R)==len(reservoirs) and not R&H
    assert all(adj[v].isdisjoint(R|H) for v in R)
    assert all(all(wt(u)==w for u in adj[v]) for v,_,w in reservoirs)
    assert len({(j,s[v]) for v,j,_ in reservoirs})==len(R)
    assert m<=2*len(R)+4*p
    # Long graph: one label exchange per hub with a distinct safe reservoir.
    use_repair = len(R)>=h+D+p
    if use_repair:
        for u in sorted(H):
            bad = {wt(v) for v in adj[u]}
            i=next((i for i,(r,j,w) in enumerate(reservoirs)
                    if labels[r]+s[u] not in bad and labels[u]+s[r]!=w),None)
            assert i is not None, (n,h,p,D,len(reservoirs))
            r,_,_=reservoirs.pop(i)
            labels[u],labels[r]=labels[r],labels[u]
            assert all(wt(u)!=wt(v) for v in adj[u])
            assert all(wt(r)!=wt(v) for v in adj[r])
        bound=3*p+2*h
    else:
        # Short graph: all vertex weights can simply be distinct.
        assert n < 3*h+2*D+5*p
        elab={e:i for i,e in enumerate(sorted(E),1)}
        s=[sum(elab[edge(v,u)] for u in adj[v]) for v in range(n)]
        labels={v:m+i for i,v in enumerate(sorted(range(n),key=lambda v:(s[v],v)),1)}
        bound=n
    assert sorted(list(labels.values())+list(elab.values()))==list(range(1,n+m+1))
    assert all(wt(u)!=wt(v) for u,v in E)
    t=len({wt(v) for v in range(n)})
    assert t<=bound
    if n:
        assert h>=1 and t<=3*h+2*D+5*p-1
        if min(map(len,adj))>=1:
            l=sum(len(a)==1 for a in adj)
            excess=m-n
            assert h<=2*excess+2*l+comps
            assert D<=2*excess+l+2
            assert t<=25*excess+18*l+8*comps+3
        if min(map(len,adj))>=2:
            excess=m-n
            assert excess>=0 and h<=2*excess+comps
            assert t<=25*excess+8*comps+3
            if all(len(a)%2==0 for a in adj):
                assert h<=excess+comps
                assert t<=17*excess+8*comps+3
    return labels,elab,t,use_repair


def subdivide(n,es,lengths):
    E=[]
    for (u,v),L in zip(es,lengths):
        for _ in range(L-1):
            E.append((u,n))
            u=n
            n+=1
        E.append((u,v))
    return n,E


def test():
    rng=Random(91)
    count=[0,0]
    # Exhaustive simple graphs through order 5, including isolates and trees.
    for n in range(6):
        es=[(u,v) for u in range(n) for v in range(u+1,n)]
        for mask in range(1<<len(es)):
            chosen=[e for i,e in enumerate(es) if mask>>i&1]
            *_,use=construct(n,chosen)
            count[use]+=1
    # Random sparse kernels, with random arbitrary length subdivisions.
    # Both direct hub edges and arbitrarily long chains occur.
    for _ in range(3000):
        n=rng.randrange(1,13)
        density=rng.random()*.75
        es=[(u,v) for u in range(n) for v in range(u+1,n) if rng.random()<density]
        scale=rng.choice([1,2,4,10,30,100])
        N,E=subdivide(n,es,[rng.randint(1,scale) for _ in es])
        *_,use=construct(N,E)
        count[use]+=1
    # Multiple cycle components, including odd/even and small/long ones.
    for _ in range(500):
        n=0; E=[]
        for _ in range(rng.randrange(1,9)):
            k=rng.randrange(3,151)
            E.extend((n+i,n+(i+1)%k) for i in range(k))
            n+=k
        *_,use=construct(n,E)
        count[use]+=1
    # Eulerian multigraph kernels realized by internally disjoint paths:
    # disjoint windmills of variable cycles, and arbitrary shared hubs.
    for _ in range(300):
        n=rng.randrange(1,9); E=[]
        for _ in range(rng.randrange(1,15)):
            u=rng.randrange(n)
            # New cycles based at u; original n includes possible isolates.
            k=rng.randrange(3,60)
            cyc=[u]+list(range(n,n+k-1))
            n+=k-1
            E.extend(zip(cyc,cyc[1:]+cyc[:1]))
        *_,use=construct(n,E)
        count[use]+=1
    print(f'PASS: short fallback {count[0]}, reservoir repair {count[1]}, total {sum(count)}')

if __name__=='__main__':
    test()
