#!/usr/bin/env python3
"""Regression for unit-boundary replacement and three-terminal cactus compression.
Requires networkx; uses terminal_cut_width_check.py (repo: terminal-cut-width-agent8.py).
"""
import argparse
import importlib.util
import itertools as it
import pathlib
import random
from collections import Counter, defaultdict
import networkx as nx

p=pathlib.Path(__file__).with_name('terminal-cut-width-agent8.py')
if not p.exists(): p=p.with_name('terminal_cut_width_check.py')
spec=importlib.util.spec_from_file_location('oracle',p)
o=importlib.util.module_from_spec(spec);spec.loader.exec_module(o)


def exact(A, W, ae, we, r, h, roots):
    vs=sorted(A|W); n=len(vs); ids={v:i for i,v in enumerate(vs)}
    if h>len(roots) or h>n: return False
    ed=[(ids[u],ids[v],w) for u,v,w in ae+we]
    adj=[0]*n
    for u,v,w in ed: adj[u]|=1<<v;adj[v]|=1<<u
    V=(1<<n)-1;R=sum(1<<ids[v] for v in roots)
    ds=set()
    for deleted in it.combinations(range(n),h-1):
        H=sum(1<<i for i in deleted)
        ds.add(tuple(sorted(c for c in o.components(V^H,adj) if c&R)))
    if () in ds:return False
    cuts=[x for x in range(1,V,2) if o.capacity(x,ed)<r]
    signs={c:o.masks(c,cuts) for c in set(c for a in ds for c in a)}
    return o.solve(ds,signs) is not None


def replace_unit(vertices, edges, B, stats=None):
    """Return new vertex/edge sets and the new bounded gadget including anchors."""
    cross=[(u,v,w) if u not in B else (v,u,w) for u,v,w in edges if (u in B)!=(v in B)]
    assert len(cross)==2 and all(w==1 for u,v,w in cross)
    (a,b,_),(z,c,_)=cross;assert a!=z
    H=nx.Graph(); H.add_nodes_from(B)
    for u,v,w in edges:
        if u in B and v in B:
            if H.has_edge(u,v): H[u][v]['w']+=w
            else: H.add_edge(u,v,w=w)
    assert nx.is_connected(H)
    path=nx.shortest_path(H,b,c)
    bridges={frozenset(e) for e in nx.bridges(H)}
    triangle=any(frozenset((u,v)) not in bridges or H[u][v]['w']>1 for u,v in zip(path,path[1:]))
    rem=[(u,v,w) for u,v,w in edges if u not in B and v not in B]
    out=set(vertices)-B
    if triangle:
        x=max(vertices)+1;y=x+1;zz=x+2
        out.update((x,y,zz));rem.extend([(a,x,1),(x,y,1),(y,zz,1),(zz,x,1),(y,z,1)])
        if stats is not None:stats['triangle']+=1
        return out,rem,{a,z,x,y,zz},(a,z)
    rem.append((a,z,1))
    if stats is not None:stats['edge']+=1
    return out,rem,{a,z},(a,z)


def low_shores(vertices,edges):
    """All shores of capacity <=2, including both orientations; polynomial via deleting edge occurrences."""
    vs=sorted(vertices); ids={v:i for i,v in enumerate(vs)};n=len(vs)
    occ=[(ids[u],ids[v]) for u,v,w in edges for _ in range(min(3,w))]
    allv=(1<<n)-1; seen=set()
    for j in (0,1,2):
        for killed in it.combinations(range(len(occ)),j):
            kill=set(killed);adj=[0]*n
            for i,(u,v) in enumerate(occ):
                if i not in kill:adj[u]|=1<<v;adj[v]|=1<<u
            cc=list(o.components(allv,adj))
            if len(cc)<=1:continue
            for z in range(1,(1<<len(cc))-1):
                x=0
                for i,c in enumerate(cc):
                    if z>>i&1:x|=c
                if x not in seen:
                    seen.add(x)
                    yield frozenset(v for i,v in enumerate(vs) if x>>i&1)


def compress(W, T, edges, stats):
    # Quotient by 3-edge classes, computed here by all low-cut signatures.
    lows=list(low_shores(W,edges))
    sigs=defaultdict(set)
    for v in W:sigs[tuple(v in x for x in lows)].add(v)
    bags={i:c for i,c in enumerate(sigs.values())}; owner={v:i for i,c in bags.items() for v in c}
    q=nx.Graph();q.add_nodes_from(bags)
    for u,v,w in edges:
        x,y=owner[u],owner[v]
        if x!=y:
            if q.has_edge(x,y):q[x][y]['w']+=w
            else:q.add_edge(x,y,w=w)
    assert nx.is_connected(q)
    rt={owner[v] for v in T}
    if len(rt)==1:return W,edges,[],[set(W)],[]
    # Blocks are cycles or bridges. A double occurrence is a 2-cycle.
    blocks=list(nx.biconnected_components(q));J=nx.Graph()
    J.add_nodes_from(q)
    for j,B in enumerate(blocks):
        b=('b',j);J.add_edges_from((b,x) for x in B)
        sub=q.subgraph(B)
        if len(B)==2:assert next(iter(sub.edges(data=True)))[2]['w'] in (1,2)
        else:
            assert all(sub.degree(v)==2 for v in B) and all(w['w']==1 for u,v,w in sub.edges(data=True))
    assert nx.is_tree(J)
    mark=next(iter(rt));Knodes=set().union(*(set(nx.shortest_path(J,mark,z)) for z in rt))
    K=J.subgraph(Knodes).copy(); bk={x for x in Knodes if isinstance(x,tuple)}
    core=set().union(*(blocks[b[1]] for b in bk))
    remainder=q.copy()
    for b in bk:remainder.remove_edges_from(q.subgraph(blocks[b[1]]).edges())
    regions={}
    for C in nx.connected_components(remainder):
        U=set(C)&core;assert len(U)==1
        x=next(iter(U));regions[x]=set().union(*(bags[z] for z in C))
    assert set().union(*regions.values())==W
    assert sum(map(len,regions.values()))==len(W)
    bridge_blocks={b for b in bk if len(blocks[b[1]])==2 and q.edges[tuple(blocks[b[1]])]['w']==1}
    marks=rt|{v for v in K if K.degree(v)>=3}
    used=set();paths=[]
    for v in marks:
        for u in K[v]:
            if frozenset((v,u)) in used:continue
            path=[v,u];used.add(frozenset((v,u)))
            while path[-1] not in marks:
                z=next(x for x in K[path[-1]] if x!=path[-2]);used.add(frozenset((path[-1],z)));path.append(z)
            paths.append(path)
    assert len(paths)<=2*len(rt)-3
    removed=set();removed_blocks=set();gadgets=[];bridge_gadgets=[]
    V=set(W);ed=list(edges)
    # Work with disjoint original regions, selecting the first and last bridge on each serial segment.
    for path in paths:
        ii=[i for i,x in enumerate(path) if x in bridge_blocks]
        if len(ii)>=2:
            i,j=ii[0],ii[-1];xs={x for x in path[i+1:j] if not isinstance(x,tuple)}
            for b in path[i+1:j]:
                if isinstance(b,tuple):xs.update(blocks[b[1]]);removed_blocks.add(b)
            removed_blocks.update((path[i],path[j]));assert not (xs&rt or xs&removed)
            B=set().union(*(regions[x] for x in xs));assert not B&T
            V,ed,g,anchors=replace_unit(V,ed,B,stats);removed.update(xs)
            bridge_gadgets.append((g,anchors));stats['bridge_spans']+=1
        elif len(ii)==1:
            b=path[ii[0]];x,y=blocks[b[1]]
            cross=[(u,v) for u,v,w in edges if (u in regions[x] and v in regions[y]) or (v in regions[x] and u in regions[y])]
            assert len(cross)==1
            bridge_gadgets.append((set(cross[0]),cross[0]))
    cycle_gadgets=[]
    for b in sorted(bk-removed_blocks-bridge_blocks):
        C=blocks[b[1]]; terminals=set(K[b]);assert len(terminals)>=2
        assert not C&removed
        if len(C)==2:
            x,y=C
            cross=[(u,v,w) for u,v,w in edges if (u in regions[x] and v in regions[y]) or (v in regions[x] and u in regions[y])]
            # Both occurrences remain direct between groups. Track all boundary ports.
            assert sum(w for u,v,w in cross)==2
            cycle_gadgets.append((terminals,[],set().union(*(regions[x] for x in terminals))))
            continue
        H=q.subgraph(C)
        start=next(iter(terminals));cyc=[start,next(iter(H[start]))]
        while True:
            v=next(x for x in H[cyc[-1]] if x!=cyc[-2])
            if v==start:break
            cyc.append(v)
        assert len(cyc)==len(C)
        inds=[i for i,x in enumerate(cyc) if x in terminals];inds.append(len(cyc))
        local=[];internal=set()
        for i,j in zip(inds,inds[1:]):
            xs=set(cyc[i+1:j])
            if not xs:continue
            assert not xs&removed and not xs&rt
            B=set().union(*(regions[x] for x in xs))
            V,ed,g,anchors=replace_unit(V,ed,B,stats);removed.update(xs)
            local.append((g,anchors));internal|=g-set(anchors);stats['cycle_arcs']+=1
        cycle_gadgets.append((terminals,local,internal|set().union(*(regions[x] for x in terminals))))
    kept={x:regions[x] for x in regions if x not in removed}
    assert len(bridge_gadgets)<=2*len(rt)-3
    assert set().union(*kept.values())<=V
    # Every old retained boundary group is monochromatic in any tight low shore.
    H=nx.Graph();H.add_nodes_from(V);H.add_edges_from((u,v) for u,v,w in ed)
    fam=defaultdict(list); bytrace=defaultdict(list)
    for S in low_shores(V,ed):
        trace=frozenset(T&S)
        if not trace or trace==T:continue
        if any(not c&T for side in (S,V-S) for c in nx.connected_components(H.subgraph(side))):continue
        assert all(not (U&S) or U<=S for U in kept.values())
        active=[]
        for i,(terminals,local,allverts) in enumerate(cycle_gadgets):
            cols={bool(kept[x]&S) for x in terminals}
            if len(cols)==2:active.append(i)
            else:assert not (allverts&S) or allverts<=S
            for g,(a,z) in local:
                if (a in S)==(z in S):assert not (g&S) or g<=S
        ab=[]
        for i,(g,(a,z)) in enumerate(bridge_gadgets):
            if (a in S)!=(z in S):ab.append(i)
            else:assert not(g&S) or g<=S
        assert len(active)<=1 and (not active or not ab)
        assert active or ab
        bytrace[trace].append((S,active[0] if active else None));fam[trace].append(S)
    for trace,ss in bytrace.items():
        for (x,i),(y,j) in it.combinations(ss,2):
            if i is not None and j is not None and i!=j:
                assert x<=y or y<=x;stats['cross_block_nested']+=1
        counts=Counter(i for x,i in ss)
        assert counts.get(None,0)<=2**(5*len(bridge_gadgets))
        assert max((c for i,c in counts.items() if i is not None),default=0)<=2**(4*len(rt))
    stats['tight_shores']+=sum(map(len,fam.values()))
    stats['bridge_blocks']+=len(bridge_gadgets)
    return V,ed,bridge_gadgets,list(kept.values()),cycle_gadgets


def unit_cases(rng,trials,stats):
    for i in range(trials):
        a=rng.randint(2,6);b=rng.randint(1,5);A=set(range(a));B=set(range(a,a+b));W=B|{0,1}
        E=[(j,rng.randrange(a,j),rng.choice([1,1,2,3])) for j in range(a+1,a+b)]
        for u,v in it.combinations(sorted(B),2):
            if rng.random()<.2:E.append((u,v,rng.choice([1,1,2])))
        E.extend([(0,rng.choice(sorted(B)),1),(1,rng.choice(sorted(B)),1)])
        F=[(u,v,rng.choice([0,1,1,2,3])) for u,v in it.combinations(range(a),2) if rng.random()<.37]
        q=sum(w==0 for u,v,w in F);r=rng.randint(1,4);h=r+q+rng.choice([0,0,1]);R=A if i%3 else set(rng.sample(sorted(A),rng.randint(1,a)))
        V2,E2,g,anchors=replace_unit(A|B,E,B,stats)
        ans=exact(A,W,F,E,r,h,R);ans2=exact(A,V2-(A-{0,1}),F,E2,r,h,R)
        assert ans==ans2,(A,W,F,E,r,h,R,ans,ans2)
        stats['unit_cases']+=1;stats['unit_yes']+=ans;stats['unit_zero']+=bool(q)


def cactus_graph(rng,n,p,large=False):
    # Assemble an occurrence cactus by attaching bridges, double links and cycles.
    Q=nx.Graph();Q.add_node(0);edges=[];N=1
    while N<n:
        x=rng.randrange(N)
        if n-N>=2 and rng.random()<.45:
            m=rng.randint(2,min(n-N,8 if large else 4));C=[x]+list(range(N,N+m));N+=m
            edges.extend((u,v,1) for u,v in zip(C,C[1:]+C[:1]))
        else:
            edges.append((x,N,rng.choice([1,1,2])));N+=1
    # Expand some quotient vertices to heavy connected bags with independently selected ports.
    sizes=[rng.choice([1,1,1,2,3]) if not large else rng.choice([1,1,2]) for _ in range(n)]
    starts=list(it.accumulate([0]+sizes));bags=[list(range(starts[i],starts[i+1])) for i in range(n)]
    E=[]
    for bag in bags:
        E.extend((u,v,3) for u,v in zip(bag,bag[1:]))
    for x,y,w in edges:
        E.extend((rng.choice(bags[x]),rng.choice(bags[y]),1) for _ in range(w))
    T={rng.choice(bags[x]) for x in rng.sample(range(n),p)}
    return set(range(starts[-1])),T,E


def cactus_cases(rng,trials,stats):
    for i in range(trials):
        if i%5==0:
            W,T,E=cactus_graph(rng,rng.randint(15,35),3,True)
        elif i%3==0:
            W,T,E=cactus_graph(rng,rng.randint(3,6),rng.choice([2,3]))
        else:
            n=rng.randint(3,9);W=set(range(n));T=set(rng.sample(range(n),rng.choice([2,3])))
            E=[(j,rng.randrange(j),rng.choice([1,1,1,2,3])) for j in range(1,n)]
            E.extend((u,v,rng.choice([1,1,2])) for u,v in it.combinations(range(n),2) if rng.random()<.17)
        V2,E2,bs,groups,cs=compress(W,T,E,stats)
        stats['cactus_cases']+=1;stats['cactus_strict']+=len(V2)<len(W);stats['cactus_vertices_removed']+=max(0,len(W)-len(V2))
        if len(W)>13 or len(V2)>13:continue
        A=T|set(range(max(W|V2)+1,max(W|V2)+1+rng.randint(1,4)))
        F=[(u,v,rng.choice([0,1,1,2,3])) for u,v in it.combinations(sorted(A),2) if rng.random()<.35]
        q=sum(w==0 for u,v,w in F);r=rng.randint(2,5);h=r+q;R=A
        ans=exact(A,W,F,E,r,h,R);ans2=exact(A,V2,F,E2,r,h,R)
        assert ans==ans2,(W,T,E,A,F,r,h,ans,ans2)
        stats['cactus_exact']+=1;stats['cactus_yes']+=ans


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=801543);ap.add_argument('--unit',type=int,default=500);ap.add_argument('--cactus',type=int,default=160);a=ap.parse_args()
    rng=random.Random(a.seed);s=Counter();unit_cases(rng,a.unit,s);print('UNIT',dict(s),flush=True);cactus_cases(rng,a.cactus,s);print('ALL',dict(s),flush=True)
if __name__=='__main__':main()
