#!/usr/bin/env python3
"""Independent exact embedding oracle + constructive heavy-even exchange tests.

Each multiedge is a distinct edge ID; loops have two darts.  For degree <=3,
cyclic orders are enumerated literally.  Faces are cycles of rotation after
reversing a dart.  No Xuong theorem is used by the embedding oracle.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from random import Random
import argparse


def connected(vertices, edges):
    if not vertices:
        return False
    p = {v: v for v in vertices}
    def root(v):
        while p[v] != v:
            v = p[v]
        return v
    for a,b in edges:
        p[root(a)] = root(b)
    return len({root(v) for v in vertices}) == 1


def min_faces(vertices, edges):
    if not connected(vertices, edges):
        return None
    if not edges:
        return 1
    darts = defaultdict(list)
    for i,(a,b) in enumerate(edges):
        darts[a].append(2*i)
        darts[b].append(2*i+1)
    assert all(1 <= len(darts[v]) <= 3 for v in vertices)
    triples = [v for v in vertices if len(darts[v]) == 3]
    beta = len(edges)-len(vertices)+1
    lower = 1 + beta%2
    best = len(edges)+1
    for bits in range(1 << len(triples)):
        cyclic = [0]*(2*len(edges))
        flip = {v for j,v in enumerate(triples) if bits>>j&1}
        for v in vertices:
            ds = darts[v]
            if v in flip:
                ds = ds[::-1]
            for i,a in enumerate(ds):
                cyclic[a] = ds[(i+1)%len(ds)]
        unseen = set(range(2*len(edges)))
        faces = 0
        while unseen:
            a = next(iter(unseen))
            while a in unseen:
                unseen.remove(a)
                a = cyclic[a^1]
            faces += 1
        assert faces >= lower and faces % 2 == lower % 2
        best = min(best, faces)
        if best == lower:
            break
    return best


def cotree_components(n, edges, tree):
    p = list(range(n))
    def root(v):
        while p[v] != v:
            v = p[v]
        return v
    for i,(a,b) in enumerate(edges):
        if i not in tree:
            p[root(a)] = root(b)
    comps = defaultdict(list)
    for i,(a,b) in enumerate(edges):
        if i not in tree:
            comps[root(a)].append(i)
    return list(comps.values())


def spanning_trees(n,edges):
    for ids in combinations(range(len(edges)), n-1):
        if connected(range(n), [edges[i] for i in ids]):
            yield frozenset(ids)


def heavy_even_exchange(n, edges, tree, comp):
    """Explicit proof's exchange; returns new tree, path/cycle case label."""
    assert len(comp) >= 4 and len(comp)%2 == 0
    adj = defaultdict(list)
    for e in comp:
        a,b = edges[e]
        assert a != b
        adj[a].append((b,e)); adj[b].append((a,e))
    end = [v for v in adj if len(adj[v])==1]
    assert all(len(a) in (1,2) for a in adj.values())
    assert len(end) in (0,2)
    # Walk component in order (edge identities matter, including parallel edges).
    vs = [min(end) if end else min(adj)]
    es = []
    while len(es)<len(comp):
        opts = [(v,e) for v,e in adj[vs[-1]] if e not in es]
        assert opts
        v,e = min(opts)
        vs.append(v); es.append(e)
    ta = defaultdict(list)
    for e in tree:
        a,b = edges[e]
        ta[a].append((b,e)); ta[b].append((a,e))
    if end:
        assert len(ta[vs[2]])==1
        z,f = ta[vs[2]][0]
        if z == vs[0]:
            e = es[2]
            case = 'path-parent-at-first'
        else:
            assert z != vs[1]
            e = es[1]
            case = 'path-parent-elsewhere'
    else:
        assert vs[0]==vs[-1]
        assert all(len(ta[v])==1 for v in vs[:-1])
        for j,e in enumerate(es):
            u,v = vs[j:j+2]
            if ta[u][0][0] != ta[v][0][0]:
                break
        else:
            raise AssertionError('four or more leaves cannot have one parent in a cubic tree')
        # Unique tree path, choose an edge whose endpoints are outside K.
        prev = {u:None}; queue=[u]
        for x in queue:
            if x == v: break
            for y,h in ta[x]:
                if y not in prev:
                    prev[y] = (x,h); queue.append(y)
        x=v; path=[]
        while x!=u:
            y,h=prev[x]; path.append(h); x=y
        assert len(path)>=3
        f=path[1]
        assert not any(w in adj for w in edges[f])
        case='cycle-different-parents'
    assert e not in tree and f in tree
    new=(tree-{f})|{e}
    assert len(new)==n-1 and connected(range(n), [edges[i] for i in new])
    counts=[len(c) for c in cotree_components(n,edges,new)]
    assert sum(c%2 for c in counts)==2 and any(c>=3 and c%2 for c in counts), (edges,tree,comp,case,counts)
    return new,case


def removable_oracle(n,edges):
    for (u,v),num in Counter(edges).items():
        if u==v or num!=1:
            continue
        # Explicit bridge exclusion independent of the induced deletion.
        i=edges.index((u,v))
        if not connected(range(n),edges[:i]+edges[i+1:]):
            continue
        left=[w for w in range(n) if w not in (u,v)]
        ee=[e for e in edges if not any(w in (u,v) for w in e)]
        ff=min_faces(left,ee)
        if ff is not None and ff<=2:
            return True
    return False


def cubic_graphs(n):
    """All labelled cubic multigraphs, allowing one loop/vertex.

    Complete recursion on upper triangular multiplicity matrix.  A loop
    consumes two units of degree.  No isomorphism quotient.
    """
    rem=[3]*n; es=[]
    def fill(u):
        if u==n:
            assert not any(rem)
            if connected(range(n),es): yield tuple(es)
            return
        d=rem[u]
        for loop in range(d//2+1):
            if loop: es.append((u,u))
            def row(v,k):
                if v==n:
                    if k==0:
                        rem[u]=0
                        yield from fill(u+1)
                        rem[u]=d
                    return
                if k>sum(rem[v:]):return
                for m in range(min(k,rem[v])+1):
                    rem[v]-=m; es.extend([(u,v)]*m)
                    yield from row(v+1,k-m)
                    if m: del es[-m:]
                    rem[v]+=m
            yield from row(u+1,d-2*loop)
            if loop: es.pop()
    yield from fill(0)


def sample_graph(n,rng):
    while True:
        stubs=[v for v in range(n) for _ in range(3)]
        rng.shuffle(stubs)
        es=tuple(sorted(tuple(sorted(stubs[i:i+2])) for i in range(0,len(stubs),2)))
        if connected(range(n),es):return es


def check(n,edges,stats,full):
    deg=Counter(v for e in edges for v in e)
    assert list(sorted(deg))==list(range(n)) and all(d==3 for d in deg.values())
    stats['connected']+=1
    if min_faces(range(n),edges)!=1:
        return
    stats['oneface']+=1
    assert all(u!=v for u,v in edges)
    ample=removable_oracle(n,edges)
    stats['ample']+=ample
    hasI=hasII=False
    for t in spanning_trees(n,edges):
        comps=cotree_components(n,edges,t)
        odd=sum(len(c)%2 for c in comps)
        if odd==2 and any(len(c)>=3 and len(c)%2 for c in comps):hasII=True
        if odd==0:
            for comp in comps:
                if len(comp)>=4:
                    hasI=True
                    _,case=heavy_even_exchange(n,edges,t,comp)
                    stats[case]+=1
                    hasII=True
        # Complete search for tight graphs and for samples without witnesses.
        # Small census checks every heavy even Xuong-tree component.
        if not full and hasII and ample:break
    assert ample==hasII, (edges,ample,hasI,hasII)
    stats['typeI_seen']+=hasI
    stats['typeII']+=hasII


def explicit_exchange_cases(stats):
    # A cycle cotree with four leaves: a 4-cycle on leaf vertices of a
    # double-star tree, two leaves at each of its two cubic parents.
    es=((0,1),(1,2),(2,3),(0,3),(0,4),(1,4),(2,5),(3,5),(4,5))
    t=frozenset(range(4,9))
    _,case=heavy_even_exchange(6,es,t,list(range(4)))
    assert case=='cycle-different-parents'; stats[case]+=1
    # An even path 0-1-2-3-4 on five vertices of a cubic six-vertex graph.
    # Two parallel edges of the original graph are not co-chosen into T.
    es=((0,1),(1,2),(2,3),(3,4),(0,2),(0,5),(1,5),(3,4),(4,5))
    t=frozenset(range(4,9))
    assert all(v==3 for v in Counter(w for e in es for w in e).values())
    _,case=heavy_even_exchange(6,es,t,list(range(4)))
    assert case=='path-parent-at-first'; stats[case]+=1


def marked_core14():
    # A two-digon core; mark one port of each digon at opposite ordinary vertices.
    core=[(0,1),(0,2),(2,3),(2,3),(3,1),(0,4),(4,5),(4,5),(5,1)]
    marks={1,8}; es=[]; branches=[]
    for i,(u,v) in enumerate(core):
        if i not in marks:
            es.append((u,v));continue
        j=len(branches); s=6+j; a=8+3*j; b=a+1; c=a+2
        es.extend([(u,s),(s,v),(s,a),(a,b),(a,c),(b,c),(b,c)])
        branches.append(s)
    es=tuple(sorted(tuple(sorted(e)) for e in es))
    assert min_faces(range(14),es)==1 and removable_oracle(14,es)
    counts=Counter()
    for t in spanning_trees(14,es):
        cs=[len(c) for c in cotree_components(14,es,t)]
        d=sum(c%2 for c in cs)
        counts['trees']+=1
        counts['Xuong']+=d==0
        counts['I']+=d==0 and max(cs)>=4
        counts['II']+=d==2 and any(c>=3 and c%2 for c in cs)
    assert counts['Xuong']>0 and counts['I']==0 and counts['II']>0
    return counts


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--samples10',type=int,default=180);ap.add_argument('--samples14',type=int,default=48);args=ap.parse_args()
    rng=Random(471234)
    ex=Counter();explicit_exchange_cases(ex);print('explicit',dict(ex),flush=True)
    for n in (2,4,6):
        stats=Counter()
        for edges in cubic_graphs(n):check(n,edges,stats,True)
        print('exhaustive',n,dict(stats),flush=True)
    for n,s in ((10,args.samples10),(14,args.samples14)):
        stats=Counter();seen=set()
        while len(seen)<s:
            edges=sample_graph(n,rng)
            if edges in seen:continue
            seen.add(edges);check(n,edges,stats,False)
        print('sample',n,dict(stats),flush=True)
    print('marked core14',dict(marked_core14()),flush=True)
    print('PASS: independent direct rotation-system oracle and constructive exchanges',flush=True)


if __name__=='__main__':main()
