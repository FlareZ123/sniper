#!/usr/bin/env python3
"""Finite direct-BFS checks for the subcubic block-deck entropy construction.
Standard library only. Exact tree and graph rooted encodings, no hashing assumptions.
This is a regression test, not the proof of the asymptotic result.
"""
from collections import Counter, defaultdict, deque
from itertools import product

def construct(k, clusters, assignments, padding=0):
    g = []
    sites = []
    marked = set()
    def vertex():
        g.append(set())
        return len(g)-1
    def edge(u, v):
        g[u].add(v)
        g[v].add(u)
    def module(u, mask):
        for i in range(k):
            x, y = vertex(), vertex()
            edge(u, x)
            edge(u, y)
            if mask >> i & 1:
                edge(x, y)
                marked.add(u)
            if i+1 < k:
                u = vertex()
                edge(y, u)
    def cluster(parent, h, masks):
        u = vertex()
        edge(parent, u)
        if h == 0:
            sites.append(u)
            module(u, next(masks))
        else:
            cluster(u, h-1, masks)
            cluster(u, h-1, masks)
    spine = [vertex() for _ in clusters]
    for u,v in zip(spine,spine[1:]):
        edge(u,v)
    for u,h,masks in zip(spine,clusters,assignments):
        cluster(u,h,iter(masks))
    u = spine[-1]
    for _ in range(padding):
        v = vertex()
        edge(u,v)
        u = v
    assert len(g) == (3*k+1)*sum(2**h for h in clusters)+padding
    assert all(len(a)<=3 for a in g)
    return g, marked, sites

def bearing(g, root):
    n = len(g)
    dist = [-1]*n
    parent = [-1]*n
    ch = [[] for _ in g]
    dist[root] = 0
    queue=deque([root])
    while queue:
        u=queue.popleft()
        for v in g[u]:
            if dist[v] < 0:
                dist[v]=dist[u]+1
                parent[v]=u
                ch[u].append(v)
                queue.append(v)
            elif dist[v]==dist[u]+1:
                assert parent[v]==u, ('nongeodetic',root,u,v)
    assert min(dist)>=0
    return ch

def tree_code(ch,u,marked=None):
    mark = int(u in marked) if marked is not None else 0
    return '('+str(mark)+''.join(sorted(tree_code(ch,v,marked) for v in ch[u]))+')'

def cluster_code(h, masks):
    if h == 0:
        return str(masks[0])
    m=len(masks)//2
    return '('+'|'.join(sorted((cluster_code(h-1,masks[:m]),cluster_code(h-1,masks[m:]))))+')'

def check(k, hs, pad):
    K=2**k
    n_assign=K**sum(2**h for h in hs)
    hist_deck={}
    predicted_to_root={}
    root_to_predicted={}
    deck_to_codes=defaultdict(set)
    skeleton=None
    for a in product(range(K), repeat=sum(2**h for h in hs)):
        parts=[]
        i=0
        for h in hs:
            parts.append(a[i:i+2**h]);i+=2**h
        g,mark,_=construct(k,hs,parts,pad)
        ch=bearing(g,0)
        bare=tree_code(ch,0)
        if skeleton is None:skeleton=bare
        assert bare==skeleton
        eligible=[u for u in range(len(g)) if len(ch[u])==2 and all(len(ch[v])<=1 for v in ch[u])]
        triples=[{u,*ch[u]} for u in eligible]
        assert len(set.union(set(),*triples))==3*len(triples)
        assert mark<=set(eligible)
        tedges={tuple(sorted((u,v))) for u in range(len(g)) for v in ch[u]}
        gedges={(u,v) for u in range(len(g)) for v in g[u] if u<v}
        assert gedges-tedges=={tuple(sorted(ch[u])) for u in mark}
        hist=tuple(tuple(sorted(Counter(p).items())) for p in parts)
        deck=tuple(sorted(tree_code(bearing(g,v),v) for v in range(len(g))))
        if hist in hist_deck: assert hist_deck[hist]==deck
        else:hist_deck[hist]=deck
        rooted=tree_code(ch,0,mark)
        predicted=tuple(cluster_code(h,p) for h,p in zip(hs,parts))
        if predicted in predicted_to_root: assert predicted_to_root[predicted]==rooted
        if rooted in root_to_predicted: assert root_to_predicted[rooted]==predicted
        predicted_to_root[predicted]=rooted
        root_to_predicted[rooted]=predicted
        deck_to_codes[deck].add(rooted)
    print(f'k={k} heights={hs} padding={pad} n={len(g)} assignments={n_assign} histograms={len(hist_deck)} rooted_types={len(root_to_predicted)} decks={len(deck_to_codes)} largest_rooted_fiber={max(map(len,deck_to_codes.values()))} PASS')

if __name__=='__main__':
    for k,hs,pad in [(1,[2],0),(1,[0,1],3),(2,[2],0),(2,[0,1],2),(3,[1],7),(2,[0],6)]:
        check(k,hs,pad)
