"""All cubic multigraphs with at most 42 cycles, including nonplanar.
Independent cycle-space computation and exact graph isomorphism buckets.
Ear theorem + suppression gives the two operations. No planarity pruning.
"""
from itertools import combinations
from collections import Counter, defaultdict
import networkx as nx

def key(n,es):return n,tuple(sorted(tuple(sorted(e)) for e in es))
def cycle_masks(n,es,cap=None):
    m=len(es);incident=[0]*n;adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(es):
        incident[u]|=1<<i;incident[v]|=1<<i
        adj[u].append((v,i));adj[v].append((u,i))
    path={0:0};tree=set();todo=[0]
    while todo:
        u=todo.pop()
        for v,i in adj[u]:
            if v not in path:
                path[v]=path[u]^(1<<i);tree.add(i);todo.append(v)
    assert len(path)==n
    space=[0]
    for i,(u,v) in enumerate(es):
        if i not in tree:
            z=path[u]^path[v]^(1<<i)
            space.extend([s^z for s in space])
    out=[]
    for s in space[1:]:
        used=[v for v,a in enumerate(incident) if a&s]
        if any((incident[v]&s).bit_count()!=2 for v in used):continue
        reached={used[0]};todo=[used[0]]
        while todo:
            for v,i in adj[todo.pop()]:
                if s>>i&1 and v not in reached:
                    reached.add(v);todo.append(v)
        if len(reached)==len(used):
            out.append(s)
            if cap is not None and len(out)>cap:return out
    return out

def children(n,es,allow_same=True):
    if allow_same:
        for i,(u,v) in enumerate(es):
            if i and es[i-1]==es[i]:continue
            yield key(n+2,es[:i]+es[i+1:]+((u,n),(n,n+1),(n,n+1),(n+1,v)))
    for i,j in combinations(range(len(es)),2):
        u,v=es[i];a,b=es[j]
        yield key(n+2,tuple(e for k,e in enumerate(es) if k not in (i,j))+((u,n),(v,n),(a,n+1),(b,n+1),(n,n+1)))

def nx_weighted(n,es):
    G=nx.Graph();G.add_nodes_from(range(n));G.add_weighted_edges_from((u,v,m) for (u,v),m in Counter(es).items());return G

def isobucket(G):
    return nx.weisfeiler_lehman_graph_hash(G,edge_attr='weight',iterations=3)

def add_iso(buckets,n,es):
    G=nx_weighted(n,es);b=buckets[isobucket(G)]
    if any(nx.is_isomorphic(G,H,edge_match=lambda a,b:a['weight']==b['weight']) for H,_ in b):return
    b.append((G,(n,es)))

def enumerate_all(cap):
    L=[key(2,((0,1),)*3)];simple={};levels=[]
    while L:
        levels.append(len(L));B=defaultdict(list);seen=set()
        for n,E in L:
            c=len(cycle_masks(n,E));assert c<=cap
            if len(E)==len(set(E)):simple.setdefault(c,[]).append((n,E))
            for h in children(n,E):
                if h in seen:continue
                seen.add(h)
                if len(cycle_masks(*h,cap))<=cap:add_iso(B,*h)
        nxt=[h for b in B.values() for _,h in b]
        print('n',L[0][0], 'all classes',len(L),'next',len(nxt),flush=True);L=nxt
    print('all levels',levels,'simple spectrum',sorted(simple),flush=True)
    for n,E in simple.get(42,[]):
        G=nx_weighted(n,E);ok,cert=nx.check_planarity(G,counterexample=True)
        print('42 simple:',n,E,'planar?',ok,'obstruction:',list(cert.edges()) if not ok else 'none',flush=True)
    return simple
if __name__=='__main__':
    A=enumerate_all(42)
    assert all(not nx.check_planarity(nx_weighted(n,E))[0] for n,E in A[42])
