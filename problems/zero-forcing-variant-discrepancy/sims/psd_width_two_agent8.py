#!/usr/bin/env python3
"""Independent diagnostic for the sharp ordinary-width-two PSD bound."""
from itertools import combinations
import argparse
import networkx as nx


def psd_time(g, seed):
    blue = set(seed)
    white = set(g) - blue
    rounds = 0
    while white:
        targets = set()
        for c in nx.connected_components(g.subgraph(white)):
            for v in set().union(*(set(g[u]) for u in c)) & blue:
                ns = set(g[v]) & c
                if len(ns) == 1:
                    targets.update(ns)
        if not targets:
            return None
        white -= targets
        blue |= targets
        rounds += 1
    return rounds


def ordinary_lanes(g, seed):
    white = set(g) - set(seed)
    paths = [[v] for v in seed]
    while white:
        for path in paths:
            ns = set(g[path[-1]]) & white
            if len(ns) == 1:
                v = ns.pop()
                path.append(v)
                white.remove(v)
                break
        else:
            return None
    return paths


def extrema(g):
    for p in (1, 2):
        lanes = next((x for s in combinations(g,p) if (x:=ordinary_lanes(g,s)) is not None), None)
        if lanes is not None:
            break
    else:
        return None
    for k in range(1,p+1):
        times = [(s,t) for s in combinations(g,k) if (t:=psd_time(g,s)) is not None]
        if times:
            return p,lanes,k,times
    raise AssertionError('ordinary implies PSD')


def family(t, duplicate=False):
    b = 4*t+2
    g = nx.cycle_graph(b)
    roots = [0,1,2*t+1,2*t+2] if not duplicate else [0,0,1,b-1]
    lengths = [t,t-1,t,t-1] if not duplicate else [t,t,t-1,t-1]
    ends=[]
    tails=[]
    for r,l in zip(roots,lengths):
        path=[r]
        for _ in range(l):
            v=len(g)
            g.add_edge(path[-1],v)
            path.append(v)
        ends.append(path[-1])
        tails.append(path)
    s=(0,2*t+1)
    # Starts at the adjacent ends of the two induced ordinary paths.
    ordinary=(ends[0],ends[1]) if not duplicate else (ends[0],ends[2])
    return g,s,ordinary


def check_family(max_t):
    ncases=0
    for t in range(1,max_t+1):
        for duplicate in (False,True):
            g,s,o=family(t,duplicate)
            assert len(g)==8*t
            assert ordinary_lanes(g,o) is not None
            assert psd_time(g,s)==t
            ncases+=1
    return ncases


def check_atlas():
    total=cases=cyclic=seed_cases=0
    for g in nx.graph_atlas_g():
        if not len(g):
            continue
        total+=1
        info=extrema(g)
        if info is None:
            continue
        p,lanes,k,times=info
        cases+=1
        for s,t in times:
            seed_cases+=1
            if t:
                assert len(g)<=8*t,(g.edges(),s,t)
        if not nx.is_connected(g) or nx.is_tree(g):
            continue
        cyclic+=1
        assert p==k==2
        blocks=[set(b) for b in nx.biconnected_components(g) if len(b)>=3]
        assert len(blocks)==1
        b=blocks[0]
        segments=[]
        slots=[]
        for lane in lanes:
            idx=[i for i,v in enumerate(lane) if v in b]
            assert idx and idx==list(range(idx[0],idx[-1]+1))
            seg=lane[idx[0]:idx[-1]+1]
            segments.append(seg)
            slots.extend([seg[0],seg[-1]])
        x,y=segments
        assert g.has_edge(x[0],y[0]) and g.has_edge(x[-1],y[-1])
        cycle=x+y[::-1]
        assert len(cycle)==len(b) and all(g.has_edge(cycle[i],cycle[(i+1)%len(cycle)]) for i in range(len(cycle)))
        for v in set(g)-b:
            assert g.degree(v)<=2
        # When both seeds are in B, all B forces must color cycle endpoints.
        for s,t in times:
            if not set(s)<=b:
                continue
            bg=g.subgraph(b)
            blue=set(s)
            while len(blue)<len(b):
                white=b-blue
                targets=set()
                for c in nx.connected_components(bg.subgraph(white)):
                    for u in blue:
                        ns=set(bg[u])&c
                        if len(ns)==1:
                            v=next(iter(ns))
                            i=cycle.index(v)
                            assert cycle[i-1] in blue or cycle[(i+1)%len(cycle)] in blue
                            targets.add(v)
                assert targets
                blue|=targets
    return total,cases,cyclic,seed_cases


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-t',type=int,default=80)
    ap.add_argument('--atlas',action='store_true')
    a=ap.parse_args()
    print('family schedules:',check_family(a.max_t),'PASS')
    if a.atlas:
        print('atlas total, width<=2, connected cyclic, successful minimum PSD seeds:',check_atlas(),'PASS')
