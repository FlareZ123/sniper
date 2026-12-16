#!/usr/bin/env python3
"""Independent structural checks for d<=4 compression; imports earlier exact oracle."""
import argparse
import importlib.util
import itertools as it
import pathlib
import random
from collections import Counter, defaultdict
import networkx as nx

p=pathlib.Path(__file__).with_name('three-terminal-cactus-agent8.py')
if not p.exists(): p=p.with_name('three_terminal_cactus_check.py')
spec=importlib.util.spec_from_file_location('prev',p)
prev=importlib.util.module_from_spec(spec);spec.loader.exec_module(prev)
o=prev.o


def low_shores(V,E,k):
    vs=sorted(V); ix={v:i for i,v in enumerate(vs)}; n=len(vs)
    occ=[(ix[u],ix[v]) for u,v,w in E for _ in range(min(k+1,w))]
    seen=set(); allv=(1<<n)-1
    for j in range(1,k+1):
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
                    seen.add(x);yield frozenset(v for i,v in enumerate(vs) if x>>i&1)


def cap(S,E): return sum(w for u,v,w in E if (u in S)!=(v in S))

def graph(V,E):
    g=nx.Graph();g.add_nodes_from(V);g.add_edges_from((u,v) for u,v,w in E);return g

def crossing(B,E):
    return [(u,v,w) if u not in B else (v,u,w) for u,v,w in E if (u in B)!=(v in B)]


def compress(W,T,E,st):
    lows=list(prev.low_shores(W,E));sigs=defaultdict(set)
    for v in W:sigs[tuple(v in x for x in lows)].add(v)
    classes={i:C for i,C in enumerate(sigs.values())}; owner={v:i for i,C in classes.items() for v in C}
    q=nx.Graph();q.add_nodes_from(classes)
    for u,v,w in E:
        x,y=owner[u],owner[v]
        if x!=y:
            if q.has_edge(x,y):q[x][y]['w']+=w
            else:q.add_edge(x,y,w=w)
    assert nx.is_connected(q)
    rt={owner[t] for t in T}; blocks=list(nx.biconnected_components(q));J=nx.Graph();J.add_nodes_from(q)
    for j,B in enumerate(blocks):J.add_edges_from((('b',j),x) for x in B)
    assert nx.is_tree(J)
    root=min(rt);Kn=set().union(*(set(nx.shortest_path(J,root,z)) for z in rt))
    K=J.subgraph(Kn).copy(); bk={x for x in Kn if isinstance(x,tuple)}
    core=set().union(rt,*(blocks[b[1]] for b in bk))
    remainder=q.copy()
    for b in bk:remainder.remove_edges_from(q.subgraph(blocks[b[1]]).edges())
    regions={}; branchsets={}
    for C in nx.connected_components(remainder):
        U=set(C)&core;assert len(U)==1
        x=next(iter(U));regions[x]=set().union(*(classes[z] for z in C))
        branchsets[x]=[set().union(*(classes[z] for z in B)) for B in nx.connected_components(remainder.subgraph(set(C)-{x}))]
    assert set().union(*regions.values())==W
    br={b for b in bk if len(blocks[b[1]])==2 and q.edges[tuple(blocks[b[1]])]['w']==1}
    marks=rt|{v for v in K if K.degree(v)>=3};used=set();paths=[]
    for v in marks:
        for u in K[v]:
            if frozenset((v,u)) in used:continue
            path=[v,u];used.add(frozenset((v,u)))
            while path[-1] not in marks:
                z=next(x for x in K[path[-1]] if x!=path[-2]);used.add(frozenset((path[-1],z)));path.append(z)
            paths.append(path)
    assert len(paths)<=max(0,2*len(rt)-3)
    V=set(W);ed=list(E);removed=set();removed_blocks=set();superblocks=[]
    def addblock(kind,xs,I,ports):
        superblocks.append((kind,set(xs),set(I),set(ports)))
    # Bridge spans first, with all removed off-core branches included.
    for path in paths:
        ii=[i for i,x in enumerate(path) if x in br]
        if len(ii)>=2:
            i,j=ii[0],ii[-1];xs={x for x in path[i+1:j] if not isinstance(x,tuple)}
            for b in path[i+1:j]:
                if isinstance(b,tuple):xs.update(blocks[b[1]]);removed_blocks.add(b)
            removed_blocks.update((path[i],path[j]));assert not (xs&rt or xs&removed)
            B=set().union(*(regions[x] for x in xs));assert not B&T
            V,ed,g,anchors=prev.replace_unit(V,ed,B,st);removed.update(xs)
            addblock('bridge',{owner[a] for a in anchors},g-set(anchors),anchors);st['bridge_span']+=1
        elif len(ii)==1:
            b=path[ii[0]];x,y=blocks[b[1]]
            cross=[(u,v,w) for u,v,w in E if (u in regions[x] and v in regions[y]) or (v in regions[x] and u in regions[y])]
            assert len(cross)==1 and cross[0][2]==1
            addblock('bridge',{x,y},[],cross[0][:2])
    # Retain short cycle superblocks, compress all intervening arcs.
    for b in sorted(bk-removed_blocks-br):
        C=blocks[b[1]];ks=set(K[b]);assert len(ks)>=2 and not C&removed
        I=set();ports=set()
        if len(C)==2:
            x,y=C
            cross=[(u,v,w) for u,v,w in E if (u in regions[x] and v in regions[y]) or (v in regions[x] and u in regions[y])]
            assert sum(w for u,v,w in cross)==2
            ports.update(v for u,z,w in cross for v in (u,z))
        else:
            H=q.subgraph(C);start=min(ks);cyc=[start,next(iter(H[start]))]
            while True:
                v=next(x for x in H[cyc[-1]] if x!=cyc[-2])
                if v==start:break
                cyc.append(v)
            assert len(cyc)==len(C)
            inds=[i for i,x in enumerate(cyc) if x in ks];inds.append(len(cyc))
            for i,j in zip(inds,inds[1:]):
                xs=set(cyc[i+1:j]);left=cyc[i];right=cyc[j%len(cyc)]
                if not xs:
                    cross=[(u,v,w) for u,v,w in E if (u in regions[left] and v in regions[right]) or (v in regions[left] and u in regions[right])]
                    assert sum(w for u,v,w in cross)==1
                    ports.update(v for u,z,w in cross for v in (u,z));continue
                assert not xs&removed and not xs&rt
                B=set().union(*(regions[x] for x in xs));V,ed,g,anchors=prev.replace_unit(V,ed,B,st);removed.update(xs)
                I|=g-set(anchors);ports.update(anchors);st['cycle_arc']+=1
        addblock('cycle',ks,I,ports)
    kept={x:classes[x] for x in core-removed}; U={x:set(C) for x,C in kept.items()}; off={x:[] for x in kept}
    # Compress or prune every remaining off-core branch separately.
    for x in kept:
        for B in branchsets[x]:
            assert B<=V and not B&T
            cr=crossing(B,ed);assert sum(w for u,v,w in cr) in (1,2)
            anchors={u for u,v,w in cr};assert anchors<=kept[x]
            if len(anchors)==1:
                V-=B;ed=[(u,v,w) for u,v,w in ed if u not in B and v not in B];st['off_prune']+=1
            else:
                assert len(cr)==2 and len(anchors)==2
                V,ed,g,aa=prev.replace_unit(V,ed,B,st);inside=g-anchors
                U[x]|=inside;off[x].append((anchors,inside));st['off_replace']+=1
    S=nx.Graph();S.add_nodes_from(kept)
    for i,(kind,groups,I,ports) in enumerate(superblocks):
        S.add_edges_from((('s',i),x) for x in groups)
        assert ports<=set().union(*(kept[x] for x in groups))
        assert len(ports)<=2*len(groups) and len(I)<=3*len(groups)
    assert nx.is_tree(S)
    assert max(dict(S.degree()).values(),default=0)<=max(len(T),2)
    allpieces=list(U.values())+[b[2] for b in superblocks];assert set().union(*allpieces)==V and sum(map(len,allpieces))==len(V)
    assert nx.is_connected(graph(V,ed))
    return V,ed,kept,U,off,superblocks,S,owner


def check(W,T,E,st,limit=None):
    V,ed,C,U,off,B,S,owner=compress(W,T,E,st);st['cases']+=1;st['vertices_before']+=len(W);st['vertices_after']+=len(V);st['strict']+=len(V)<len(W)
    H=graph(V,ed);br=[i for i,b in enumerate(B) if b[0]=='bridge'];assert len(br)<=max(0,2*len(T)-3)
    sb=S.copy();sb.remove_nodes_from(('s',i) for i in br); comps=list(nx.connected_components(sb));compof={v:i for i,Q in enumerate(comps) for v in Q}
    # A reduced low cut must extend to an original one on all retained class vertices.
    orig=graph(W,E)
    splitgroups=defaultdict(list);nosplit=defaultdict(list);n=0
    for X in low_shores(V,ed,3):
        trace=frozenset(T&X)
        if not trace or trace==T:continue
        if any(not c&T for side in (X,V-X) for c in nx.connected_components(H.subgraph(side))):continue
        n+=1;st['tight']+=1;c=cap(X,ed);assert c<=3
        split=[x for x,Q in C.items() if X&Q and not Q<=X];assert len(split)<=1
        for y,Q in U.items():
            if y not in split:assert not X&Q or Q<=X
        if not split:
            st['mono']+=1
            active=[i for i,(kind,groups,I,ports) in enumerate(B) if len({bool(C[x]&X) for x in groups})==2]
            for i,(kind,groups,I,ports) in enumerate(B):
                if i not in active:
                    col=bool(C[next(iter(groups))]&X);assert (I<=X if col else not I&X)
            cyc=[i for i in active if B[i][0]=='cycle'];assert len(cyc)<=1
            if cyc:
                i=cyc[0];j=compof[('s',i)];Q=comps[j]
                roots={owner[t] for t in T if owner[t] in Q}
                roots.update(x for k in br for x in B[k][1] if x in Q)
                pairs=[(u,v) for u in roots for v in roots if C[u]&X and not C[v]&X and ('s',i) in nx.shortest_path(S,u,v)]
                assert pairs;u,v=min(pairs)
                record=tuple(tuple(sorted((B[k][2]|B[k][3])&X)) for k in br)
                nosplit[(trace,record,j,u,v)].append((X,i));st['mono_cycle']+=1;st['mixed_cycle_bridge']+=any(k in active for k in br)
            continue
        x=split[0];st['split']+=1;assert c==3 and nx.is_connected(H.subgraph(X)) and nx.is_connected(H.subgraph(V-X))
        incident={i for i,b in enumerate(B) if x in b[1]}
        bound=(T&C[x])|set().union(*(B[i][3]&C[x] for i in incident))
        assert bound&X and bound-X
        # All other superblocks and off-core gadgets of monochromatic groups are monochromatic.
        for i,(kind,groups,I,ports) in enumerate(B):
            if i not in incident:
                vals={bool(C[y]&X) for y in groups};assert len(vals)==1
                col=next(iter(vals));assert (I<=X if col else not I&X)
        for anchors,I in off[x]:
            if anchors<=X:assert I<=X
            elif not anchors&X:assert not I&X
        ac=[(anchors,I) for anchors,I in off[x] if anchors&X and anchors-X];assert len(ac)<=3
        st['active_off']+=len(ac)
        u=owner[min(trace)];v=owner[min(T-trace)];path=nx.shortest_path(S,u,v)
        if u==v:assert x==u;proj=0
        elif x in path:proj=path.index(x)
        else:
            near=[i for i,y in enumerate(path) if S.has_edge(x,y)];assert len(near)==1;proj=near[0];assert isinstance(path[proj],tuple)
        rec=(tuple(sorted(bound&X)),tuple((i,tuple(sorted(B[i][2]&X)),tuple(sorted(y for y in B[i][1]-{x} if C[y]&X))) for i in sorted(incident)))
        splitgroups[trace].append((X,x,proj,rec));st['split_off_path']+=x not in path
    # Compare cuts in each proof subfamily, rather than only testing the enormous width bound.
    for k,ls in nosplit.items():
        for (X,i),(Y,j) in it.combinations(ls,2):
            if i!=j:assert X<=Y or Y<=X;st['mono_nested']+=1
    for trace,ls in splitgroups.items():
        for (X,x,i,r),(Y,y,j,s) in it.combinations(ls,2):
            if x!=y and abs(i-j)>=3:
                assert X<=Y or Y<=X;st['far_split_nested']+=1
            if x==y and r==s:
                x1=X&C[x];y1=Y&C[x];assert x1<=y1 or y1<=x1;st['class_nested']+=1
                if x1<=y1 and not X<=Y:
                    assert any((anchors&X and anchors-X and anchors&Y and anchors-Y and (I&X)-Y) for anchors,I in off[x]);st['lift_inversions']+=1
                if y1<=x1 and not Y<=X:
                    assert any((anchors&Y and anchors-Y and anchors&X and anchors-X and (I&Y)-X) for anchors,I in off[x]);st['lift_inversions']+=1
    return V,ed


def planted(rng,i):
    # Disconnected original 3-edge classes with many off-core two-unit branches;
    # two-port heavy chains with odd cuts inside bags; long low-cactus cycles.
    if i%3==0:
        # Two class vertices connected by 3 theta branches; each has a detour cycle,
        # so splitting the class gives independent minimum extension choices.
        W={0,1};E=[];n=2
        for j in range(3):
            x,y,z=n,n+1,n+2;n+=3;W.update((x,y,z));E.extend([(0,x,1),(x,y,1),(y,z,1),(z,x,1),(y,1,1)])
        # Terminal-bearing core branches on the class endpoints.
        for u in (0,1):W.add(n);E.append((u,n,1));n+=1
        T={0,1,n-1,n-2} if i%2 else {0,1}
        return W,T,E
    if i%3==1:
        m=rng.randint(3,9);W=set(range(2*m));E=[(2*j,2*j+1,3) for j in range(m)]
        E.extend((2*j+1,2*j+2,2) for j in range(m-1))
        T={0,2*m-1}|set(rng.sample(list(range(1,2*m-1)),2));return W,T,E
    n=rng.randint(5,15);return prev.cactus_graph(rng,n,4,True)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=801544);ap.add_argument('--trials',type=int,default=180);a=ap.parse_args();rng=random.Random(a.seed);st=Counter()
    for i in range(a.trials):
        if i%5==0:W,T,E=planted(rng,i//5)
        elif i%3==0:W,T,E=prev.cactus_graph(rng,rng.randint(4,8),rng.choice([3,4]))
        else:
            n=rng.randint(4,10);W=set(range(n));T=set(rng.sample(range(n),rng.choice([2,3,4])));E=[(j,rng.randrange(j),rng.choice([1,1,1,2,3,4])) for j in range(1,n)]
            E.extend((u,v,rng.choice([1,1,2,3])) for u,v in it.combinations(range(n),2) if rng.random()<.2)
        V,ed=check(W,T,E,st)
        if max(len(W),len(V))<=13:
            A=T|set(range(max(W|V)+1,max(W|V)+1+rng.randint(1,3)))
            ae=[(u,v,rng.choice([0,1,1,2,3])) for u,v in it.combinations(sorted(A),2) if rng.random()<.35];q=sum(w==0 for u,v,w in ae);r=rng.randint(3,6);h=r+q
            ans=prev.exact(A,W,ae,E,r,h,A);ans2=prev.exact(A,V,ae,ed,r,h,A);assert ans==ans2,(W,T,E,V,ed,A,ae,r,h,ans,ans2);st['exact']+=1;st['yes']+=ans
        if (i+1)%30==0:print('PROGRESS',i+1,dict(st),flush=True)
    # Off-path split in a three-group cycle (ports in one 3-edge class).
    W={0,1,2,3};T=set(W);E=[(2,3,2),(2,0,1),(0,1,1),(1,3,1)]
    check(W,T,E,st)
    # Long 3-inseparable class with distinct nested shores and active off-core lifts.
    W=set(range(7));T={0,6};E=[];n=7
    for u in range(6):
        x,y,z=n,n+1,n+2;n+=3;W.update((x,y,z));E.extend([(u,u+1,2),(u,x,1),(x,y,1),(y,z,1),(z,x,1),(y,u+1,1)])
    check(W,T,E,st)
    print('PASS',dict(st),flush=True)
if __name__=='__main__':main()
