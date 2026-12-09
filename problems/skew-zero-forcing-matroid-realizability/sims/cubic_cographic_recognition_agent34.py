#!/usr/bin/env python3
"""Polynomial recognition of SZF-realizable simple 3-connected cubic cographic matroids.

The analytic characterization is in cubic-cographic-classification-agent34.md.
Requires NetworkX. The decomposition routine searches 3-cuts via bridges after
removing two edges; the path decision has six states per cut and is linear in
factor count. Input may be any hashable vertex labels (relabelled internally).
"""
import itertools
from collections import defaultdict
import networkx as nx


def cyclic_triad(g):
    """Return one nonstar 3-edge-cut bipartition, or None, for 3-edge-connected cubic g."""
    vs=list(g); ids={v:i for i,v in enumerate(vs)}
    es=list(g.edges()); n=len(vs); adj=[[] for _ in vs]
    for i,(u,v) in enumerate(es):
        u,v=ids[u],ids[v];adj[u].append((v,i));adj[v].append((u,i))
    for a,b in itertools.combinations(range(len(es)),2):
        disc=[-1]*n; low=[0]*n; order=[]; answer=None
        # G - {a,b} is connected. Each bridge closes a 3-edge cut.
        def dfs(u,parent):
            nonlocal answer
            disc[u]=low[u]=len(order);order.append(u)
            for v,e in adj[u]:
                if e in (a,b,parent):continue
                if disc[v]<0:
                    dfs(v,e)
                    if answer is not None:return
                    low[u]=min(low[u],low[v])
                    count=len(order)-disc[v]
                    if low[v]>disc[u] and 3<=count<=n-3:
                        answer=set(vs[j] for j in order[disc[v]:])
                        return
                else:low[u]=min(low[u],disc[v])
                if answer is not None:return
        dfs(0,-1)
        if answer is not None:return answer,set(g)-answer
    return None


def decompose(graph):
    """Return factors, tree with port data, original edge-id map."""
    g=nx.convert_node_labels_to_integers(graph)
    originals={i:tuple(sorted(e)) for i,e in enumerate(g.edges())}
    for i,e in originals.items():g.edges[e]['eid']=i
    parts=[]; cuts=[]; nextnode=len(g)
    def split(h):
        nonlocal nextnode
        result=cyclic_triad(h)
        if result is None:
            parts.append(h);return
        a,b=result; x,y=nextnode,nextnode+1;nextnode+=2
        hx=h.subgraph(a).copy();hy=h.subgraph(b).copy();hx.add_node(x);hy.add_node(y)
        for u,v in h.edges():
            if (u in a)==(v in a):continue
            if u not in a:u,v=v,u
            eid=h[u][v]['eid'];hx.add_edge(u,x,eid=eid);hy.add_edge(v,y,eid=eid)
        assert hx.degree(x)==hy.degree(y)==3
        cuts.append((x,y));split(hx);split(hy)
    split(g)
    owner={v:i for i,h in enumerate(parts) for v in h}
    t=nx.Graph();t.add_nodes_from(range(len(parts)))
    for x,y in cuts:
        i,j=owner[x],owner[y];t.add_edge(i,j,ports={i:x,j:y})
    assert nx.is_tree(t)
    return parts,t,originals


def perfect_matchings(g):
    def rec(remaining):
        if not remaining:yield ();return
        u=min(remaining)
        for v in sorted(set(g[u])&remaining):
            for suffix in rec(remaining-{u,v}):yield ((u,v),)+suffix
    yield from rec(set(g))


def matching_data(g, matching):
    p={u:v for e in matching for u,v in (e,e[::-1])}
    cycle={u:tuple(v for v in g[u] if v!=p[u]) for u in g}
    pe=frozenset(g[u][v]['eid'] for u,v in matching)
    return p,cycle,pe


def walk(cycle,left,right,start):
    prev=left; cur=start; path=[]
    while cur!=right:
        path.append(cur); nxt=next(v for v in cycle[cur] if v!=prev);prev,cur=cur,nxt
        assert len(path)<=len(cycle)
    return path,prev


def states_at_leaf(g,port):
    for matching in perfect_matchings(g):
        p,c,pe=matching_data(g,matching)
        a,b=c[port]
        for u,l in [(a,b),(b,a)]:
            yield (g[port][p[port]]['eid'],g[port][u]['eid'],g[port][l]['eid']),pe


def transitions(g,left,right,state,want):
    peid,ueid,leid=state
    for matching in perfect_matchings(g):
        p,c,pe=matching_data(g,matching)
        if g[left][p[left]]['eid']!=peid:continue
        if g.has_edge(left,right) and p[left]!=right:continue
        u=next(v for v in c[left] if g[left][v]['eid']==ueid)
        l=next(v for v in c[left] if g[left][v]['eid']==leid)
        up,ulast=walk(c,left,right,u);lo,llast=walk(c,left,right,l)
        assert set(up).isdisjoint(lo) and len(up)+len(lo)==4
        # Private P edge from upper to lower path. Its upper index is 0 or 1.
        for i,v in enumerate(up):
            if i==want and p[v] in lo:
                fid=g[v][p[v]]['eid']
                out=(g[right][p[right]]['eid'],g[right][ulast]['eid'],g[right][llast]['eid'])
                yield out,pe,fid


def finish(g,left,state,want):
    peid,ueid,leid=state
    for matching in perfect_matchings(g):
        p,c,pe=matching_data(g,matching)
        if g[left][p[left]]['eid']!=peid:continue
        u=next(v for v in c[left] if g[left][v]['eid']==ueid)
        path,last=walk(c,left,left,u)
        assert len(path)==5 and g[left][last]['eid']==leid
        if p[path[want]]==path[want+3]:
            yield pe,g[path[want]][path[want+3]]['eid']


def path_dp(parts,t):
    """Return a compatible matching edge-id set and private representatives, or None.
    Called only on a path with one K4 end and all other factors K3,3.
    """
    start=next(i for i,h in enumerate(parts) if len(h)==4)
    path=nx.shortest_path(t,start,next(i for i in t if i!=start and t.degree(i)==1))
    k=len(path)-1
    left=[None]+[t[path[i-1]][path[i]]['ports'][path[i]] for i in range(1,k+1)]
    right=[t[path[i]][path[i+1]]['ports'][path[i]] for i in range(k)]+[None]
    tau=[int(parts[path[i]].has_edge(left[i],right[i])) for i in range(1,k)]
    for first in (0,1):
        u=[first]
        for i in range(k-1):u.append(u[-1]^tau[i]^tau[k-2-i])
        assert u==u[::-1]
        v=[u[i]^tau[i] for i in range(k-1)];assert v==v[::-1]
        dp={state:(None,pe,None) for state,pe in states_at_leaf(parts[path[0]],right[0])}
        # Store predecessor records instead of copying growing witnesses.
        layers=[dp]
        for i in range(1,k):
            nxt={}
            for state in dp:
                for out,pe,fid in transitions(parts[path[i]],left[i],right[i],state,u[i-1]):
                    nxt.setdefault(out,(state,pe,fid))
            dp=nxt;layers.append(dp)
        for state in dp:
            for pe,fid in finish(parts[path[k]],left[k],state,u[k-1]):
                matched=set(pe); selected=[fid]; cur=state
                for layer in reversed(layers):
                    prev,local,private=layer[cur];matched.update(local)
                    if private is not None:selected.append(private)
                    cur=prev
                return matched,selected[::-1]
    return None


def recognize(graph, return_witness=False):
    if len(graph)<4 or graph.is_multigraph() or graph.is_directed() or nx.number_of_selfloops(graph):return False
    if any(d!=3 for _,d in graph.degree()) or nx.node_connectivity(graph)<3:return False
    parts,t,originals=decompose(graph)
    if not all(len(h)==4 or (len(h)==6 and nx.is_bipartite(h)) for h in parts):return False
    if len(parts)<=2:return (True,None) if return_witness else True
    ks=[i for i,h in enumerate(parts) if len(h)==4]
    if len(ks)!=1 or t.degree(ks[0])!=1 or any(d>2 for _,d in t.degree()):return False
    witness=path_dp(parts,t)
    if return_witness and witness is not None:
        return True,(frozenset(originals[e] for e in witness[0]),frozenset(originals[e] for e in witness[1]))
    return witness is not None


if __name__=='__main__':
    import sys
    for line in sys.stdin.buffer:
        g=nx.from_graph6_bytes(line.strip())
        print(int(recognize(g)))
