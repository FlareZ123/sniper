#!/usr/bin/env python3
"""Exact checks of the marked compatible-cycle / one-root reduction (Agent47).
Requires networkx and numpy.  Exhausts colorings after equality contractions;
also optimizes the original d-e-c score in all colored states on small cases.
The local turn gadget is a separate geometric lemma in the proof.
"""
import itertools as it
import random
from collections import defaultdict
import networkx as nx
import numpy as np


def allowed_cycle(H, turns, mark):
    s,t=mark
    # DFS path from t to s avoiding marked edge, test closing transitions.
    def go(path):
        u=path[-1]; prev=path[-2]
        if u==s:
            return frozenset((prev,t)) in turns[s]
        for v in H[u]:
            if v in path and v!=s: continue
            if frozenset((u,v))==frozenset(mark): continue
            if frozenset((prev,v)) not in turns[u]: continue
            if v==s and len(path)<3: continue
            if go(path+[v]):return True
        return False
    return go([s,t])


def construct(H, emb, turns, mark):
    """H simple biconnected, max degree 4, only consecutive forbidden turns.
    mark[0] has degree 2 with allowed turn (as in port gadget).
    Return unmodified triangulation dual Q0, active edges, label sets, root edge,
    actual quotient Q, domain sizes and literal cross pair-witness factors.
    """
    assert nx.is_biconnected(H) and nx.is_connected(H)
    assert max(dict(H.degree()).values())<=4
    assert H.degree(mark[0])==2 and len(turns[mark[0]])==1
    assert all(turns[v] for v in H)
    order={v:list(emb.neighbors_cw_order(v)) for v in H}
    for v,ne in order.items():
        consecutive={frozenset((a,b)) for a,b in zip(ne,ne[1:]+ne[:1])}
        assert all(p in turns[v] or p in consecutive for p in map(frozenset,it.combinations(ne,2)))
    # Choose one allowed wedge to split at every degree-two or degree-three vertex.
    # At degree 2 the pair occurs twice; split only its first occurrence.
    seen=set(); faces=[]
    for u,v in emb.edges():
        if (u,v) in seen:continue
        faces.append(emb.traverse_face(u,v,seen))
    assert all(len(f)>=3 and len(set(f))==len(f) for f in faces)
    split={}; tri=[]; incid=defaultdict(list); labels={}; active_keys=set()
    def half(u,v):return ('half',u,v)
    def add_triangle(edges, masks):
        i=len(tri);tri.append(tuple(edges));labels[i]=tuple(map(frozenset,masks))
        for e in edges:incid[e].append(i)
        return i
    for fi,f in enumerate(faces):
        for j,v in enumerate(f):
            a,b=f[j-1],f[(j+1)%len(f)]
            if H.degree(v) in (2,3) and v not in split and frozenset((a,b)) in turns[v]:split[v]=(fi,j)
    assert set(split)=={v for v in H if H.degree(v) in (2,3)}
    for fi,f in enumerate(faces):
        k=len(f)
        for j,v in enumerate(f):
            a,b=f[j-1],f[(j+1)%k]; ea,eb=half(v,a),half(v,b); active_keys.update([ea,eb]);
            ch=('ch',fi,j); sa=('spoke',fi,(j-1)%k); sb=('spoke',fi,j)
            if split.get(v)==(fi,j):
                x,y,z=(('in',fi,j,l) for l in range(3))
                add_triangle([ea,x,y],[[ea],[]]);add_triangle([eb,x,z],[[eb],[]]);add_triangle([ch,y,z],[[]])
            else:
                ok=frozenset((a,b)) in turns[v]
                add_triangle([ea,eb,ch],[[ea,eb],[]] if ok else [[ea],[eb]])
            add_triangle([ch,sa,sb],[[]])
    assert all(len(v)==2 for v in incid.values())
    Q0=nx.Graph();Q0.add_nodes_from(labels)
    edge_key={}; active={}
    for e,(u,v) in incid.items():
        assert u!=v and not Q0.has_edge(u,v),('not simple',e,u,v)
        Q0.add_edge(u,v,key=e);edge_key[frozenset((u,v))]=e
        if e in active_keys:active[e]=(u,v)
    assert len(tri)==len(labels) and all(Q0.degree(v)==3 for v in Q0)
    assert nx.is_connected(Q0) and nx.check_planarity(Q0)[0]
    me=half(*mark);u0,v0=active[me]
    X=nx.Graph();X.add_nodes_from(Q0);X.add_edges_from(uv for e,uv in active.items() if e!=me)
    assert nx.is_bipartite(X) and not nx.has_path(X,u0,v0)
    par=nx.bipartite.color(X)
    if par[u0]!=par[v0]:
        for v in nx.node_connected_component(X,v0):par[v]=1-par[v]
    assert par[u0]==par[v0]
    # Literal quotient and witnesses (degree 2); label 0/1 corresponds to masks.
    Q=nx.Graph();size={i:len(m) for i,m in labels.items()};Q.add_nodes_from(size);ws={}
    def new(n,p):
        v=len(size);size[v]=n;par[v]=p;Q.add_node(v);return v
    def edge(u,v,pairs):
        assert u!=v and not Q.has_edge(u,v) and par[u]!=par[v]
        pairs=list(pairs);assert pairs
        Q.add_edge(u,v);ws[u,v]=pairs
    def full(u,v):edge(u,v,it.product(range(size[u]),range(size[v])))
    root=new(2,1-par[u0]);
    for i,(u,c) in enumerate(((u0,0),(v0,1))):
        edge(root,u,[(c,j) for j in range(size[u])]+[(1-c,j) for j,m in enumerate(labels[u]) if me not in m])
    for u,v in Q0.edges():
        e=edge_key[frozenset((u,v))]
        if e==me:continue
        if e in active_keys:
            edge(u,v,[(i,j) for i,mu in enumerate(labels[u]) for j,mv in enumerate(labels[v]) if e not in mu or e not in mv])
        elif par[u]==par[v]:
            w=new(1,1-par[u]);full(u,w);full(w,v)
        else:full(u,v)
    assert nx.is_connected(Q) and nx.check_planarity(Q)[0] and nx.is_bipartite(Q)
    assert max(dict(Q.degree()).values())<=3 and max(size.values())<=2
    # All nonroot size-2 cliques get one internal witness; all B vertices private leaves.
    deg={v:[size[v]+int(v!=root and size[v]==2)]*size[v] for v in size}
    for (u,v),pairs in ws.items():
        for i,j in pairs:deg[u][i]+=1;deg[v][j]+=1
    assert min(min(x) for x in deg.values())>=2 and max(max(x) for x in deg.values())<=9
    return Q0,active,labels,me,Q,size,ws,root


def cut_score(Q0,active,labels,me):
    u0,v0=active[me]
    I=Q0.copy();I.remove_edges_from(active.values());comps=list(nx.connected_components(I));idx={v:i for i,C in enumerate(comps) for v in C}
    if idx[u0]==idx[v0]:return False,0
    tested=0;ok=False
    for bits in it.product(range(2),repeat=len(comps)):
        if bits[idx[u0]]!=0 or bits[idx[v0]]!=1:continue
        tested+=1;cross=defaultdict(set)
        for e,(u,v) in active.items():
            if bits[idx[u]]!=bits[idx[v]]:cross[u].add(e);cross[v].add(e)
        if all(any(s<=m for m in labels[u]) for u,s in cross.items()):ok=True
    return ok,tested


def states(n):return [(r,b) for r in range(-1,n) for b in range(-1,n) if r!=b or r==-1]

def optimize(Q,size,ws,root,cap=4_000_000):
    dom={v:states(n) for v,n in size.items()}; fac=[]
    for v,ds in dom.items():
        fac.append(((v,),np.array([int(r>=0)+int(b>=0)-1-int(v!=root and r>=0 and b>=0) for r,b in ds],dtype=np.int16)))
    for (u,v),ps in ws.items():
        a=np.array([[-sum((s[0]==i and t[1]==j) or (s[1]==i and t[0]==j) for i,j in ps) for t in dom[v]] for s in dom[u]],dtype=np.int16)
        fac.append(((u,v),a))
    R=Q.copy(); const=0
    while R:
        def cost(v):
            N=list(R[v]);return (np.prod([len(dom[w]) for w in [v]+N],dtype=np.float64),sum(not R.has_edge(a,b) for a,b in it.combinations(N,2)))
        v=min(R,key=cost);rel=[(s,a) for s,a in fac if v in s];fac=[(s,a) for s,a in fac if v not in s]
        keys=(v,*sorted(set(w for s,a in rel for w in s if w!=v)))
        if np.prod([len(dom[w]) for w in keys],dtype=np.float64)>cap:return None
        Z=np.zeros([len(dom[w]) for w in keys],dtype=np.int16)
        for s,a in rel:
            order=sorted(range(len(s)),key=lambda j:keys.index(s[j]));a=a.transpose(order);shape=[1]*len(keys)
            for w in s:shape[keys.index(w)]=len(dom[w])
            Z+=a.reshape(shape)
        a=Z.max(axis=0)
        if len(keys)==1:const+=int(a)
        else:fac.append((keys[1:],a))
        R.add_edges_from(it.combinations(list(R[v]),2));R.remove_node(v)
    return const


def main():
    rng=random.Random(4792);graphs=[g for g in nx.graph_atlas_g() if 3<=len(g)<=6 and nx.is_biconnected(g) and max(dict(g.degree()).values())<=4 and nx.check_planarity(g)[0]]
    # Add several explicit planar 4-valent systems, including crossing-only nodes.
    graphs += [nx.octahedral_graph(),nx.cubical_graph(),nx.grid_2d_graph(3,3),nx.grid_2d_graph(4,4)]
    num=cnt=good=bad=exact=skip=0;maxq=0
    for g0 in graphs:
        G=nx.convert_node_labels_to_integers(g0);u,v=next(iter(G.edges()));w=len(G);G.remove_edge(u,v);G.add_edges_from([(u,w),(w,v)]);mark=(w,u)
        ok,emb=nx.check_planarity(G);assert ok
        for trial in range(12):
            turns={}
            for v in G:
                ne=list(emb.neighbors_cw_order(v));allp=set(map(frozenset,it.combinations(ne,2)));adj={frozenset((a,b)) for a,b in zip(ne,ne[1:]+ne[:1])}
                allowed={p for p in allp if p not in adj or rng.random() < [0.2,0.5,0.8,1.0][trial%4]}
                if not allowed:allowed={rng.choice(sorted(allp,key=lambda p:tuple(sorted(p))))}
                turns[v]=allowed
            result=construct(G,emb,turns,mark);Q0,active,labels,me,Q,size,ws,root=result
            got,k=cut_score(Q0,active,labels,me);want=allowed_cycle(G,turns,mark)
            assert got==want,(list(G.edges()),turns,mark,got,want)
            num+=1;cnt+=k;good+=int(want);bad+=int(not want);maxq=max(maxq,len(Q))
            if trial in (0,1,3) and len(g0)<=5:
                z=optimize(Q,size,ws,root)
                if z is None:skip+=1
                else:assert z==int(want),(z,want);exact+=1
    print('dual turn systems',num,'compatible',good,'incompatible',bad,'cut colorings',cnt,'max quotient order',maxq)
    print('full d-e-c optimizations',exact,'cap skips',skip)

if __name__=='__main__':main()
