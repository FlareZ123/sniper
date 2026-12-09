#!/usr/bin/env python3
"""Literal BFS/interval diagnostics and finite local optimization checks.

Uses the sibling weighted-cube diagnostic's rank blocks and exact BFS/interval
checker. No third-party dependencies. The lower-bound proof is analytic;
this script tests the constructions and numerical optimization, not arbitrary
host graphs.
"""
from itertools import product
from math import prod
from collections import defaultdict
from random import Random
import argparse
from check_unrestricted_product110 import rank_factor, distances, actual_medicos


def forest_components(edges, ids):
    incident=defaultdict(list)
    for e in ids:
        u,v,w=edges[e]; incident[u].append(e); incident[v].append(e)
    todo=set(ids); cs=[]
    while todo:
        stack=[todo.pop()]; c=[]
        while stack:
            e=stack.pop(); c.append(e)
            for v in edges[e][:2]:
                for f in incident[v]:
                    if f in todo:
                        todo.remove(f); stack.append(f)
        cs.append(frozenset(c))
    return cs


def vertices(edges, ids):
    return {v for e in ids for v in edges[e][:2]}


def split_weights(edges):
    E2=frozenset(e for e,(_,_,w) in enumerate(edges) if w==2)
    E3=frozenset(e for e,(_,_,w) in enumerate(edges) if w>=3)
    return E2,E3


def B0(edges):
    return 1+sum(2*w-1 for _,_,w in edges)


def stats(edges,A):
    E2,E3=split_weights(edges)
    assert A<=E2|E3
    z=len(A&E2); g=len(A)
    c=len(forest_components(edges,A))
    c2=len(forest_components(edges,A&E2))
    return B0(edges)+len(E2-A)+2*len(E3-A), 5*g+c-z+c2


def canonical(edges):
    E2,E3=split_weights(edges)
    R=forest_components(edges,E2)
    V3=vertices(edges,E3)
    r=[len(vertices(edges,c)&V3) for c in R]
    return list(dict.fromkeys([frozenset(), E3,
        E3.union(*(c for c,k in zip(R,r) if k>=3)),
        E3.union(*(c for c,k in zip(R,r) if len(c)+k>=3)), E2|E3]))


def f(edges,p):
    E2,E3=split_weights(edges); b=B0(edges)
    if p<=2: return p*(b+len(E2)+2*len(E3))
    R=forest_components(edges,E2); V3=vertices(edges,E3)
    c3=len(forest_components(edges,E3))
    return p*b+5*len(E3)+c3+p*len(E2)+sum(
        min(0,(4-p)*len(c)+2-len(vertices(edges,c)&V3)) for c in R)


def all_heavy_subsets(edges):
    E2,E3=split_weights(edges); E=sorted(E2|E3)
    for bits in product((False,True),repeat=len(E)):
        yield frozenset(e for e,b in zip(E,bits) if b)


def check_local_optimizer(edges):
    exact=[stats(edges,A) for A in all_heavy_subsets(edges)]
    can=[stats(edges,A) for A in canonical(edges)]
    for p in (1,2,3,4,5,6,7,8,11,101):
        v1=min(p*h+l for h,l in exact)
        v2=min(p*h+l for h,l in can)
        assert v1==v2==f(edges,p), (edges,p,v1,v2,f(edges,p))
    return len(exact)


def local(edges,A):
    n=len(edges)+1
    links=[]; next_id=n; chains=[]
    prim=defaultdict(list); sec=defaultdict(list)
    for e,(u,v,w) in enumerate(edges):
        thin=e in A
        if w==1: t=0
        elif thin: t=0
        elif w==2: t=1
        else: t=2
        vs,es,tag_chains=rank_factor(w,t)
        labels={(0,0):u,(w-1,1):v}
        for p in vs:
            if p not in labels:
                labels[p]=next_id; next_id+=1
        links.extend((labels[a],labels[b]) for a,b in es)
        if thin:
            assert len(tag_chains)==2
            i=len(chains)
            chains.extend(tuple(labels[p] for p in c) for c in tag_chains)
            prim[u].append(i)
            if w==2:
                prim[v].append(i); sec[u].append(i+1); sec[v].append(i+1)
            else: prim[v].append(i+1)
        else: assert not tag_chains
    parent=list(range(len(chains)))
    def root(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]]; i=parent[i]
        return i
    for groups in (prim,sec):
        for inds in groups.values():
            for j in inds[1:]: parent[root(j)]=root(inds[0])
    fs=defaultdict(set)
    for i,c in enumerate(chains): fs[root(i)].update(c)
    fibers=list(fs.values())
    assert (next_id,sum(map(len,fibers)))==stats(edges,A)
    adj=[set() for _ in range(next_id)]
    for u,v in links: adj[u].add(v); adj[v].add(u)
    D=distances(adj)
    for F in fibers:
        assert sum(len(adj[v]&F) for v in F)==2*(len(F)-1)
        ids=sorted(F); ix={x:i for i,x in enumerate(ids)}
        fd=distances([{ix[v] for v in adj[u]&F} for u in ids])
        assert all(fd[i][j]==D[u][v] for i,u in enumerate(ids) for j,v in enumerate(ids))
    # Independently calculate the prescribed weighted tree metric.
    tadj=[[] for _ in range(n)]
    for u,v,w in edges: tadj[u].append((v,w)); tadj[v].append((u,w))
    TD=[]
    for v in range(n):
        d=[None]*n; d[v]=0; todo=[v]
        while todo:
            a=todo.pop()
            for b,w in tadj[a]:
                if d[b] is None: d[b]=d[a]+w; todo.append(b)
        assert None not in d; TD.append(d)
        assert d==D[v][:n]
    return adj, fibers, n, TD


def make_host(ts, As, rng):
    data=[local(T,A) for T,A in zip(ts,As)]
    H=list(product(*(range(len(adj)) for adj,_,_,_ in data)))
    labels=[(p,0) for p in H]; links=[]
    for p in H:
        for i,(adj,_,_,_) in enumerate(data):
            for w in adj[p[i]]:
                if w>p[i]: links.append(((p,0),(p[:i]+(w,)+p[i+1:],0)))
    tag=0
    for i,(adj,fs,_,_) in enumerate(data):
        for F in fs:
            tag+=1
            fixed=tuple(rng.randrange(len(a)) for a,_,_,_ in data)
            def pt(v): return fixed[:i]+(v,)+fixed[i+1:]
            for u in F:
                p=pt(u); labels.append((p,tag)); links.append(((p,0),(p,tag)))
                for v in adj[u]&F:
                    if v>u: links.append(((p,tag),(pt(v),tag)))
    ix={x:i for i,x in enumerate(labels)}; assert len(ix)==len(labels)
    adj=[set() for _ in labels]
    for a,b in links:
        u,v=ix[a],ix[b]; adj[u].add(v); adj[v].add(u)
    roots={ix[(p,0)] for p in product(*(range(n) for _,_,n,_ in data))}
    counts=[stats(T,A) for T,A in zip(ts,As)]
    assert len(adj)==prod(h for h,_ in counts)+sum(l for _,l in counts)
    D=distances(adj)
    assert actual_medicos(D)==roots, (ts,As,len(adj),roots,actual_medicos(D))
    for u in roots:
        p=labels[u][0]
        for v in roots:
            q=labels[v][0]
            assert D[u][v]==sum(TD[a][b] for (_,_,_,TD),a,b in zip(data,p,q))
    return len(adj)


def random_tree(rng,n,ws):
    return tuple((rng.randrange(v),v,rng.choice(ws)) for v in range(1,n))


def global_value(ts):
    pairs=[tuple(stats(T,A) for A in canonical(T)) for T in ts]
    return min(prod(h for h,l in x)+sum(l for h,l in x) for x in product(*pairs))


def evaluation(ts):
    ts=tuple(T for T in ts if T)
    k=len(ts)
    if k==0: return 1
    if k==1: return f(ts[0],1)
    b=[B0(T) for T in ts]
    if k>=4 or all(prod(b[:i]+b[i+1:])>=6 for i in range(k)):
        return prod(b)+sum(stats(T, frozenset.union(*split_weights(T)))[1] for T in ts)
    if k==3:
        i=max(range(k),key=lambda j:b[j]); assert all(b[j]==2 for j in range(k) if j!=i)
        return f(ts[i],4)
    i=min(range(k),key=lambda j:b[j]); assert b[i]<=5
    E2,E3=split_weights(ts[i]); assert not E3
    if not E2: return f(ts[1-i],b[i])
    assert len(E2)==1
    return min(f(ts[1-i],b[i])+6, f(ts[1-i],b[i]+1))


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--shards',type=int,default=1); ap.add_argument('--shard',type=int,default=0)
    a=ap.parse_args(); assert 0<=a.shard<a.shards
    rng=Random(11020261209)
    # Exhaustive recursive trees to four vertices, plus fixed-seed larger samples.
    trees=[()]
    for n in range(2,5):
        for par in product(*(range(i) for i in range(1,n))):
            for ws in product((1,2,3,4),repeat=n-1):
                trees.append(tuple((p,i,w) for i,(p,w) in enumerate(zip(par,ws),1)))
    trees.extend(random_tree(rng,rng.randrange(5,9),(1,2,2,3,4,5)) for _ in range(300))
    # A full weight-two component touching three distinct higher-weight components.
    trees.append(((0,1,2),(1,2,2),(0,3,3),(1,4,3),(2,5,3)))
    instances=0; profiles=0; hosts=0; vertices_count=0; tuples=0
    for T in trees[a.shard::a.shards]:
        instances+=1; profiles+=check_local_optimizer(T)
        for A in canonical(T):
            vertices_count+=make_host((T,),(A,),rng); hosts+=1
    # Random full products and exhaustive canonical-profile search for each
    # small sampled product. Construct every minimum and one random other profile
    # if its host is not too large, and still check the numerical formula for all.
    rng=Random(11020261210)
    tests=[tuple(random_tree(rng,rng.randrange(1,5),(1,2,3)) for _ in range(rng.choice((2,2,3,3,4)))) for _ in range(400)]
    # Target nontrivial contact behavior with two light factors (P=4).
    tests.append((trees[-1],((0,1,1),),((0,1,1),)))
    for ts in tests[a.shard::a.shards]:
        val=global_value(ts); assert val==evaluation(ts),(ts,val,evaluation(ts))
        tuples+=1
        choices=list(product(*(canonical(T) for T in ts)))
        valid=[]
        for As in choices:
            costs=[stats(T,A) for T,A in zip(ts,As)]
            n=prod(h for h,l in costs)+sum(l for h,l in costs)
            if n==val and n<=500: valid.append(As)
        if valid:
            As=rng.choice(valid); vertices_count+=make_host(ts,As,rng); hosts+=1
        As=rng.choice(choices); costs=[stats(T,A) for T,A in zip(ts,As)]
        if prod(h for h,l in costs)+sum(l for h,l in costs)<=300 and As not in valid:
            vertices_count+=make_host(ts,As,rng); hosts+=1
    print(f'PASS shard={a.shard}/{a.shards} trees={instances} enumerated_profiles={profiles} product_tuples={tuples} literal_hosts={hosts} vertices={vertices_count}',flush=True)

if __name__=='__main__': main()
