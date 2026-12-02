#!/usr/bin/env python3
"""Exact diagnostics for endpoint-free PSD potential, using c=11/4.

No numerical approximations are used in transition or charging assertions.
NetworkX supplies the atlas and component decomposition, not the proof.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
import argparse
import random
import networkx as nx

C = Q(11, 4)
A = 2 - 1/C
B = 2*C - 1
LAM = (C+1)/(C-1)


def ordinary(g, seeds):
    paths = [[v] for v in seeds]
    white = set(g)-set(seeds)
    birth = dict.fromkeys(seeds, 0)
    end = {}
    t = 0
    while white:
        for path in paths:
            src = path[-1]
            ns = set(g[src]) & white
            if len(ns) == 1:
                v = ns.pop()
                t += 1
                end[src] = birth[v] = t
                path.append(v)
                white.remove(v)
                break
        else:
            return None
    for path in paths:
        end[path[-1]] = t+1
    intervals = {v: (birth[v],end[v]) for v in g}
    for u,v in g.edges:
        assert max(birth[u],birth[v]) <= min(end[u],end[v])
    return paths, intervals, t+1


def psd_tree(g, seeds):
    white = set(g)-set(seeds)
    root = {'vertices':set(g),'children':[], 'targets':set(seeds), 'pool':set(seeds), 'r':0}
    for c in nx.connected_components(g.subgraph(white)):
        root['children'].append({'vertices':set(c),'pool':set(seeds),'r':1})
    pending = root['children'][:]
    while pending:
        node = pending.pop()
        c, pool = node['vertices'], node['pool']
        boundary = set().union(*(set(g[v])-c for v in c))
        assert boundary <= pool
        targets = {}
        for u in sorted(boundary):
            ns = set(g[u]) & c
            if len(ns) == 1:
                v = next(iter(ns))
                targets.setdefault(v, u)
        if not targets:
            return None
        assert len(set(targets.values()))==len(targets)
        node['boundary']=boundary
        node['targets']=set(targets)
        node['sources']=set(targets.values())
        node['children']=[]
        childpool=(pool-node['sources'])|node['targets']
        for d in nx.connected_components(g.subgraph(c-node['targets'])):
            child={'vertices':set(d),'pool':childpool,'r':node['r']+1}
            node['children'].append(child)
            pending.append(child)
    return root


def fragments(path, vertices):
    idx=[i for i,v in enumerate(path) if v in vertices]
    return sum(j==0 or idx[j-1]+1!=i for j,i in enumerate(idx))


def count_gaps(paths, pool):
    return sum(max(0,len(set(path)&pool)-1) for path in paths)


def cells(vertices, interval, stop):
    pts=sorted({0,stop}|{x for v in vertices for x in interval[v]})
    return list(zip(pts,pts[1:]))


def covers(v, interval, a,b):
    x,y=interval[v]
    return x<=a and b<=y


def meets(v, interval, a,b):
    x,y=interval[v]
    return x<b and a<y


def white_lanes(paths, vertices, interval, a,b):
    occupied=[]
    for i,path in enumerate(paths):
        active={v for v in path if meets(v,interval,a,b)}
        if active & vertices:
            assert active <= vertices,(path,active,vertices,a,b)
            occupied.append(i)
    return set(occupied)


def aa(r,w):
    from math import comb
    if w==0:
        return 1
    return sum(2**j*comb(r,j)*comb(w-1,j-1) for j in range(1,min(r,w)+1))


def local_check(g, paths, interval, stop, start, k, stats):
    # Re-root on actual boundary B0, ignoring all other ancestor vertices.
    B0=start['boundary']
    assert len(B0)<=k
    assert not (start['vertices'] & {v for p in paths for v in (p[0],p[-1])})
    width=sum(bool(set(p)&start['vertices']) for p in paths)
    assert width<=k//2
    initial=Q(0)
    initial_count=0
    for a,b in cells(B0,interval,stop):
        w=len(white_lanes(paths,start['vertices'],interval,a,b))
        if not w:
            continue
        q=sum(covers(v,interval,a,b) for v in B0)
        assert q+2*w<=len(B0)
        assert (A**q * B**w)**2<=B**len(B0)
        initial+=A**q*B**w
        initial_count+=1
        stats['initial_cells']+=1
    assert initial_count<=2*len(B0)+1
    assert initial**2 <= (2*len(B0)+1)**2 * B**len(B0)
    levels=Counter()
    births=Counter()
    max_depth=0

    def height(node):
        return 1+max((height(ch) for ch in node['children']),default=0)

    def visit(node, ancestor, pool, depth):
        nonlocal max_depth
        max_depth=max(max_depth,depth)
        vertices=node['vertices']
        targets=node['targets']
        sources=node['sources']
        assert node['boundary']<=pool<=ancestor
        assert sources<=pool and len(pool)<=len(B0)
        child_pool=(pool-sources)|targets
        child_ancestor=ancestor|targets
        births[depth]+=len(targets)
        fs=sum(fragments(p,vertices) for p in paths)
        ws=sum(bool(set(p)&vertices) for p in paths)
        assert fs+ws<=len(node['boundary'])<=k
        if k%2==0 and ws==k//2:
            assert fs==ws
            for child in node['children']:
                for path in paths:
                    assert fragments(path,child['vertices'])<=1
            for path in paths:
                assert sum(bool(set(path)&child['vertices']) for child in node['children'])<=1
            stats['full_width_nodes']+=1
        for a,b in cells(ancestor,interval,stop):
            white=white_lanes(paths,vertices,interval,a,b)
            w=len(white)
            if not w:
                continue
            q=sum(covers(v,interval,a,b) for v in pool)
            H=A**q*B**w
            levels[depth-1]+=H
            m=sum(a<interval[v][0]<interval[v][1]<b for v in targets)
            assert m<=q
            ends=sorted({a,b}|{x for v in targets for x in interval[v] if a<x<b})
            subtotal=Q(0)
            scalarsum=Q(0)
            rr=height(node)
            by_lane=Counter()
            for x,y in zip(ends,ends[1:]):
                d=sum(covers(v,interval,x,y) for v in targets)
                qp=sum(covers(v,interval,x,y) for v in child_pool)
                assert d<=qp<=q-m+d
                child_lanes=[white_lanes(paths,child['vertices'],interval,x,y) for child in node['children']]
                widths=[len(z) for z in child_lanes if z]
                for lanes in child_lanes:
                    if lanes:
                        for li in lanes:
                            by_lane[li]+=2**(qp+len(lanes)-1)*aa(rr-1,len(lanes))
                assert sum(widths)==w-d
                hchild=sum(A**qp*B**z for z in widths) if widths else A**d
                assert hchild>=d
                assert hchild<=H*A**(-m)*C**(-d)
                subtotal+=hchild
                scalarsum+=C**(-d)
                stats['subcells']+=1
            assert scalarsum<=LAM+m*(1+1/C)
            assert subtotal<=LAM*H
            # Charge all targets whose intervals meet this cell via refined cells.
            assert sum(sum(covers(v,interval,x,y) for v in targets) for x,y in zip(ends,ends[1:]))>=sum(meets(v,interval,a,b) for v in targets)
            for li in white:
                lane=set(paths[li])
                now=sum(meets(v,interval,a,b) for v in targets & lane)
                total=sum(meets(v,interval,a,b) for v in vertices & lane)
                poly=2**(q+w-1)*aa(rr,w)
                assert now+by_lane[li]<=poly
                assert total<=poly
                stats['distinguished_lanes']+=1
            stats['parent_cells']+=1
        for child in node['children']:
            visit(child,child_ancestor,child_pool,depth+1)
    visit(start,B0,B0,1)
    assert sum(births.values())==len(start['vertices'])
    for j in range(max_depth):
        assert levels[j]<=initial*LAM**j
    assert len(start['vertices'])<=initial*sum(LAM**j for j in range(1,max_depth+1))
    polybound=width*(2*k+1)*2**(min(len(paths),k+width)-1)*aa(max_depth,width)
    assert len(start['vertices'])<=polybound
    stats['unmarked_roots']+=1
    return max_depth


def check(g, ordinary_data, seed, tree, stats):
    paths,interval,stop=ordinary_data
    p,k=len(paths),len(seed)
    endpoints={v for path in paths for v in (path[0],path[-1])}
    marked_by_round=Counter()
    marked_births=0
    roots=[]
    stack=list(tree['children'])
    t=0
    for node in tree['children']:
        if not node['vertices'] & endpoints:
            roots.append(node)
    initial_count=len(roots)
    assert initial_count<=count_gaps(paths,set(seed))<=k-1
    while stack:
        node=stack.pop()
        t=max(t,node['r'])
        marked=bool(node['vertices']&endpoints)
        if marked:
            marked_by_round[node['r']]+=1
            marked_births+=len(node['targets'])
            free=[ch for ch in node['children'] if not ch['vertices']&endpoints]
            pool=(node['pool']-node['sources'])|node['targets']
            assert len(free)<=count_gaps(paths,pool)<=k-1
            roots.extend(free)
        stack.extend(node['children'])
    assert all(x<=2*p for x in marked_by_round.values())
    assert marked_births<=2*p*k*t
    assert len(roots)<=(k-1)*(1+2*p*t)
    assert len(g)==k+marked_births+sum(len(node['vertices']) for node in roots)
    for start in roots:
        local_check(g,paths,interval,stop,start,k,stats)
    # Rational-base bound: B^(k/2) <= LAM^k.
    assert B<=LAM**2
    assert len(g)<=k+2*p*k*t+(k-1)*(1+2*p*t)*(2*k+1)*LAM**k*sum(LAM**j for j in range(1,t+1))
    stats['seeds']+=1


def smallest_ordinary(g):
    for p in range(1,len(g)+1):
        for s in combinations(g,p):
            o=ordinary(g,s)
            if o is not None:
                return o
    raise AssertionError('all vertices suffice')


def min_psd(g, p):
    for k in range(1,p+1):
        good=[]
        for s in combinations(g,k):
            tr=psd_tree(g,s)
            if tr is not None:
                good.append((s,tr))
        if good:
            return good
    raise AssertionError('ordinary seeds suffice')


def lane_graph(rng):
    p=rng.randrange(2,8)
    sizes=[rng.randrange(2,10) for _ in range(p)]
    paths=[]
    offset=0
    for n in sizes:
        paths.append(list(range(offset,offset+n)))
        offset+=n
    g=nx.Graph()
    g.add_nodes_from(range(offset))
    for path in paths:
        g.add_edges_from(zip(path,path[1:]))
    pos=[0]*p
    birth={path[0]:0 for path in paths}
    end={}
    t=0
    while (avail:=[i for i in range(p) if pos[i]+1<sizes[i]]):
        i=rng.choice(avail)
        u,v=paths[i][pos[i]:pos[i]+2]
        t+=1
        end[u]=birth[v]=t
        pos[i]+=1
    for path in paths:
        end[path[-1]]=t+1
    prob=rng.choice([.08,.2,.4,.7])
    for i,j in combinations(range(p),2):
        for u in paths[i]:
            for v in paths[j]:
                if max(birth[u],birth[v])<min(end[u],end[v]) and rng.random()<prob:
                    g.add_edge(u,v)
    interval={v:(birth[v],end[v]) for v in g}
    return g,(paths,interval,t+1)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--atlas',action='store_true')
    ap.add_argument('--random',type=int,default=200)
    ap.add_argument('--seed',type=int,default=1809)
    ap.add_argument('--lanes',type=int,default=200)
    args=ap.parse_args()
    rng=random.Random(args.seed)
    stats=Counter()
    gs=[]
    if args.atlas:
        gs += [g for g in nx.graph_atlas_g() if len(g)]
    for j in range(args.random):
        n=rng.randrange(8,12)
        prob=rng.choice([.08,.16,.25,.4,.6,.8])
        gs.append(nx.gnp_random_graph(n,prob,seed=rng.randrange(2**32)))
    for i,g in enumerate(gs):
        o=smallest_ordinary(g)
        for s,tr in min_psd(g,len(o[0])):
            check(g,o,s,tr,stats)
        stats['graphs']+=1
        if (i+1)%200==0:
            print('progress',i+1,dict(stats),flush=True)
    for j in range(args.lanes):
        g,o=lane_graph(rng)
        seeds=[tuple(path[0] for path in o[0])]
        for _ in range(10):
            k=rng.randrange(1,min(len(g),len(o[0])+2)+1)
            seeds.append(tuple(rng.sample(list(g),k)))
        for s in seeds:
            tr=psd_tree(g,s)
            if tr is not None:
                check(g,o,s,tr,stats)
        stats['lane_graphs']+=1
    print('PASS',dict(stats))


if __name__=='__main__':
    main()
