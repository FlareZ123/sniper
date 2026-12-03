"""Polynomial prescribed fully-serial PSD graph realization.
No external dependencies. A fast schedule can be imposed as edge constraints.
"""
from itertools import combinations
from collections import deque


def realize(n, seeds, order, allowed=None, required=(), *, connected=False,
            chosen_source=None):
    """Return (adjacency sets, chosen source per target), or None.

    Vertex labels 0..n-1. seeds and order partition vertices; order is
    prescribed one-target-per-round greedy PSD chronology. allowed is an
    iterable of undirected edges (None means all pairs); required a subset.
    chosen_source(target, source) optionally restricts the selected force
    witness (other simultaneous sources of the same target are harmless).
    """
    seeds=tuple(seeds);order=tuple(order);m=len(order)
    if n<1 or not m or len(seeds)+m!=n or set(seeds)|set(order)!=set(range(n)) or set(seeds)&set(order):
        raise ValueError('seeds and nonempty order must partition vertices')
    def canon(edges):
        out=set()
        for u,v in edges:
            if not (0<=u<n and 0<=v<n and u!=v): raise ValueError('invalid edge')
            out.add((min(u,v),max(u,v)))
        return out
    A=set(combinations(range(n),2)) if allowed is None else canon(allowed)
    M=canon(required)
    if not M<=A:return None
    birth=[0]*n
    for t,v in enumerate(order,1):birth[v]=t
    later=[set() for _ in range(n)];need=[set() for _ in range(n)]
    for u,v in A:
        if birth[u]<birth[v]:later[u].add(birth[v])
        if birth[v]<birth[u]:later[v].add(birth[u])
    for u,v in M:
        if birth[u]<birth[v]:need[u].add(birth[v])
        if birth[v]<birth[u]:need[v].add(birth[u])
    opts=[];domains=[[] for _ in range(m)]
    for v in range(n):
        lb=max(need[v],default=0)
        O=[t for t in sorted(later[v]) if t>=lb and
           (t==birth[v]+1 or t-1 in later[v])]
        if (need[v] or 0<birth[v]<m) and not O:return None
        opts.append(O)
        for t in O:
            if chosen_source is None or chosen_source(order[t-1],v):
                domains[t-1].append(v)
    # Full target matching. A source may force only its unique last future neighbor.
    match={}
    def augment(i):
        # BFS alternating paths, avoiding recursion depth dependence.
        q=deque([i]);seen={i};parent={}
        while q:
            j=q.popleft()
            for v in domains[j]:
                if v in parent:continue
                parent[v]=j
                if v not in match:
                    while True:
                        j=parent[v]
                        old=next((x for x in domains[j] if match.get(x)==j),None)
                        match[v]=j
                        if old is None:return True
                        v=old
                j2=match[v]
                if j2 not in seen:seen.add(j2);q.append(j2)
        return False
    for i in sorted(range(m),key=lambda j:len(domains[j])):
        if not augment(i):return None
    # Optional connectedness: collapse the nonempty connected white suffix to a node.
    if connected:
        root=n;C={v:set() for v in (*seeds,root)}
        for u,v in A:
            if not birth[u] and not birth[v]:C[u].add(v);C[v].add(u)
        for v in seeds:
            if opts[v]:C[v].add(root);C[root].add(v)
        reached={root};q=[root]
        for u in q:
            for v in C[u]-reached:reached.add(v);q.append(v)
        if len(reached)!=len(C):return None
    E=set(M)
    if connected:E.update((u,v) for u,v in A if birth[u]==birth[v]==0)
    for v in range(n):
        if v in match:t=match[v]+1
        elif need[v] or 0<birth[v]<m or (connected and not birth[v] and opts[v]):t=opts[v][0]
        else:continue
        E.add(tuple(sorted((v,order[t-1]))))
        if t>birth[v]+1:E.add(tuple(sorted((v,order[t-2]))))
    assert M<=E<=A
    G=[set() for _ in range(n)]
    for u,v in E:G[u].add(v);G[v].add(u)
    sources={order[j]:v for v,j in match.items()}
    return G,sources


def fast_constraints(n, fast_seeds, rounds, *, allowed=None, required=()):
    """Turn a prescribed legal (not necessarily greedy) fast PSD schedule into
    allowed/required edges. Each round is a pair (blocks, forces), where
    blocks partition current whites and forces are (source,target) pairs.
    Every target is distinct, all sources were blue before the round, and
    at most one force per source per block is possible. Blocks need not
    actually be connected: actual white components may refine them.
    The schedule must color every vertex by its end.
    """
    U=set(range(n));B=set(fast_seeds)
    if not B<=U:raise ValueError('bad seed')
    A=set(combinations(range(n),2)) if allowed is None else {tuple(sorted(e)) for e in allowed}
    M={tuple(sorted(e)) for e in required}
    for blocks,forces in rounds:
        blocks=[set(C) for C in blocks];which={v:i for i,C in enumerate(blocks) for v in C}
        if sum(map(len,blocks))!=len(which) or set(which)!=U-B:raise ValueError('bad partition')
        for u,v in combinations(which,2):
            if which[u]!=which[v]:A.discard(tuple(sorted((u,v))))
        targets=set()
        for u,v in forces:
            if u not in B or v not in which or v in targets:raise ValueError('bad force')
            targets.add(v);M.add(tuple(sorted((u,v))))
            for w in blocks[which[v]]-{v}:A.discard(tuple(sorted((u,w))))
        B|=targets
    if B!=U:raise ValueError('incomplete fast schedule')
    return A,M


def greedy(G,seeds):
    W=set(range(len(G)))-set(seeds);hist=[]
    while W:
        rem=set(W);tar=set();ct=0
        while rem:
            C={rem.pop()};q=list(C)
            for u in q:
                for v in G[u]&rem:rem.remove(v);C.add(v);q.append(v)
            ct+=1
            for u in set().union(*(G[v] for v in C))-W:
                T=G[u]&C
                if len(T)==1:tar.update(T)
        if not tar:return None
        hist.append((ct,tuple(sorted(tar))));W-=tar
    return hist


def is_connected(G):
    seen={0};q=[0]
    for u in q:
        for v in G[u]-seen:seen.add(v);q.append(v)
    return len(seen)==len(G)


def selftest():
    import random
    rng=random.Random(1809)
    tests=0;feasible=0
    for n in range(2,7):
        allE=list(combinations(range(n),2))
        # Exhaustive candidate edge subsets for independent feasibility oracle.
        # Limit allowed-edge counts to 11 so local test stays small.
        for _ in range(400):
            k=rng.randrange(1,n);S=list(range(k));O=list(range(k,n));rng.shuffle(O)
            A={e for e in allE if rng.random()<.66}
            if len(A)>11:continue
            M={e for e in A if rng.random()<.23}
            conn=rng.choice([False,True]);exp=[(1,(v,)) for v in O]
            # Some trials restrict selected forcing sources by a random predicate.
            forbidden={(v,u) for v in O for u in range(n) if rng.random()<.12}
            pred=lambda v,u:(v,u) not in forbidden
            def chosen_ok(G):
                B=set(S);W=set(O)
                for v in O:
                    if not any(pred(v,u) and G[u]&W=={v} for u in B):return False
                    B.add(v);W.remove(v)
                return True
            optional=sorted(A-M);exists=False
            for mask in range(1<<len(optional)):
                E=M|{e for i,e in enumerate(optional) if mask>>i&1}
                G=[set() for _ in range(n)]
                for u,v in E:G[u].add(v);G[v].add(u)
                if (not conn or is_connected(G)) and greedy(G,S)==exp and chosen_ok(G):
                    exists=True;break
            R=realize(n,S,O,A,M,connected=conn,chosen_source=pred)
            assert (R is not None)==exists,(n,S,O,A,M,conn,forbidden)
            if R:
                G,src=R
                assert greedy(G,S)==exp and chosen_ok(G)
                assert not conn or is_connected(G)
                E={(u,v) for u in range(n) for v in G[u] if u<v}
                assert M<=E<=A and len(set(src.values()))==len(O)
                B=set(S);W=set(O)
                for v in O:
                    assert src[v] in B and pred(v,src[v]) and G[src[v]]&W=={v}
                    B.add(v);W.remove(v)
                feasible+=1
            tests+=1
    # Impose fast one-round schedules, then replay slow prescribed orders.
    A,M=fast_constraints(4,[0,1],[([{2},{3}],[(0,2),(1,3)])],required=[(0,1)])
    R=realize(4,[2,3],[0,1],A,M,connected=True)
    if R:
        G,_=R;assert greedy(G,[0,1])==[(2,(2,3))]
    print(f'PASS {tests} exact graph-realization oracle cases ({feasible} feasible)')


if __name__=='__main__':selftest()
