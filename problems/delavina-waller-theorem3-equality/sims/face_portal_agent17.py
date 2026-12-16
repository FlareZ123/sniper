#!/usr/bin/env python3
"""Literal degree-two pair-witness factors for the private-hole face portal reduction.
Run Python 3 + networkx + numpy. Exact max-plus elimination is independent of
activation/score proof; larger layout checks do not claim exhaustive optimization.
"""
from collections import defaultdict, deque
from itertools import product
import random
import networkx as nx
import numpy as np

class Model:
    def __init__(self):
        self.Q = nx.Graph()
        self.labels = {}
        self.double = {}
        self.links = {}
        self.private = {}
        self.short = {}
        self.long = {}
        self.face = {}
        self.data = {}
        self.wire = {}
    def add(self, v, labels, pairs=()):
        assert v not in self.labels and labels
        self.labels[v] = tuple(labels)
        self.double[v] = tuple(pairs)
        self.Q.add_node(v)
        return v
    def single(self, v, labels=(0,)):
        return self.add(v, labels)
    def active(self, v, tuples=(0,)):
        # Labels 2i,2i+1 represent P_i,Q_i. Exactly these pairs may double.
        t = tuple(tuples)
        return self.add(v, tuple((s,x) for x in t for s in (0,1)),
                        tuple((2*i,2*i+1) for i in range(len(t))))
    def link(self, u, v, pairs):
        assert u != v and not self.Q.has_edge(u,v)
        p = frozenset(pairs)
        assert p and all(0<=i<len(self.labels[u]) and 0<=j<len(self.labels[v]) for i,j in p)
        self.Q.add_edge(u,v)
        self.links[u,v] = p
    def full(self,u,v):
        self.link(u,v,product(range(len(self.labels[u])),range(len(self.labels[v]))))
    def data_active(self,c,l,r,tuples):
        tuples=tuple(tuples)
        self.active(c,tuples)
        self.data[c]=(l,r,tuples)
        self.link(l,c,((i,2*j+s) for i,x in enumerate(self.labels[l])
                       for j,(a,b) in enumerate(tuples) for s in (0,1)
                       if s==0 or x!=a))
        self.link(r,c,((i,2*j+s) for i,y in enumerate(self.labels[r])
                       for j,(a,b) in enumerate(tuples) for s in (0,1)
                       if s==1 or y!=b))
    def hole(self,c,parent=None,portal=None):
        assert c not in self.private and (parent is None) != (portal is None)
        e=self.single(('E',c)); self.private[c]=e; self.full(e,c)
        if parent is not None:
            self.full(e,parent); self.short[c]=parent
        else:
            l,r,_=self.data[portal]
            self.long[c]=portal
            for i,s in enumerate((l,r)):
                w=self.single(('W',c,i)); self.wire[w]=s
                self.full(s,w); self.full(w,e)
    def states(self,v):
        # states (red index or -1, blue index or -1)
        a=[(-1,-1)]
        for i in range(len(self.labels[v])):
            a.extend([(i,-1),(-1,i)])
        for i,j in self.double[v]:
            a.extend([(i,j),(j,i)])
        return a
    @staticmethod
    def score(s):
        return (s[0]>=0)+(s[1]>=0)-1
    def good(self,assign):
        assert set(assign)==set(self.Q)
        assert all(assign[v] in self.states(v) for v in self.Q)
        return all((assign[u][0],assign[v][1]) not in p and
                   (assign[u][1],assign[v][0]) not in p for (u,v),p in self.links.items())

def construct(H, domains, relations):
    """H vertices are ints, relation keys sorted oriented edge tuples."""
    assert nx.is_connected(H) and H.number_of_edges() and max(dict(H.degree()).values())<=3
    planar,emb=nx.check_planarity(H)
    assert planar
    edges=sorted(tuple(sorted(e)) for e in H.edges())
    assert all(domains[v] for v in H) and all(relations[e] for e in edges)
    # Directed face walks and their halfedge index.
    marked=set(); faces=[]; faceof={}
    for u,v in emb.edges():
        if (u,v) in marked: continue
        walk=emb.traverse_face(u,v,mark_half_edges=marked)
        f=len(faces); faces.append(walk)
        for a,b in zip(walk,walk[1:]+walk[:1]):
            assert (a,b) not in faceof; faceof[a,b]=f
    assert len(faceof)==2*len(edges)
    assert len(faces)==len(edges)-len(H)+2
    dual=nx.Graph(); dual.add_nodes_from(range(len(faces)))
    for e in edges:
        u,v=e; a,b=faceof[u,v],faceof[v,u]
        if a!=b and not dual.has_edge(a,b): dual.add_edge(a,b,primal=e)
    assert nx.is_connected(dual)
    parent_e={}; portal_parent={}
    for a,b in nx.bfs_edges(dual,0):
        e=dual[a][b]['primal']; parent_e[b]=e; portal_parent[e]=a
    M=Model(); paths={}; assigned={}
    for v in H: M.single(('S',v),domains[v])
    for e in edges:
        u,v=e; rel=tuple(relations[e]); s=[('S',u)]+[M.single(('s',e,i),rel) for i in (1,2,3)]+[('S',v)]
        ts=[[(x,t) for t in rel for x,y in [t]],[(t,t) for t in rel],[(t,t) for t in rel],[(t,y) for t in rel for x,y in [t]]]
        cs=[]
        for i in range(4):
            c=('C',e,i+1); M.data_active(c,s[i],s[i+1],ts[i]); cs.append(c)
            assigned[c]=portal_parent[e] if i==1 and e in portal_parent else faceof[u,v]
        paths[e]=[x for p in zip(s,cs) for x in p]+[s[-1]]
    # Boundary order on expanded data subdivision, choosing first occurrence for bridges.
    roots={f:M.active(('F',f)) for f in range(len(faces))}
    M.root=roots[0]; M.face={}
    for f,walk in enumerate(faces):
        boundary=[]
        for a,b in zip(walk,walk[1:]+walk[:1]):
            path=paths[tuple(sorted((a,b)))]; boundary.extend((path if a<b else path[::-1])[:-1])
        if f:
            portal=('C',parent_e[f],2); idx=boundary.index(portal)
            boundary=boundary[idx+1:]+boundary[:idx+1]
        visits=list(dict.fromkeys(c for c in boundary if assigned.get(c)==f))
        M.face[roots[f]]=f
        cur=roots[f]
        for j,c in enumerate(visits):
            nxt=M.active(('J',f,j)); M.face[nxt]=f; M.face[c]=f
            M.hole(nxt,parent=cur); M.hole(c,parent=nxt); cur=nxt
        if f: M.hole(roots[f],portal=('C',parent_e[f],2))
    assert set(assigned)<=set(M.private)
    M.f=len(faces); M.H=H; M.paths=paths
    return M

def check_layout(M, *, planarity=True):
    Q=M.Q; H=M.H; f=M.f; v=len(H); e=H.number_of_edges()
    assert len(Q)==v+19*e+4*f-3
    assert nx.is_connected(Q) and nx.is_bipartite(Q) and max(dict(Q.degree()).values())<=3
    if planarity: assert nx.check_planarity(Q)[0]
    act={v for v in Q if M.double[v]}
    assert len(act)==8*e+f and set(M.private)==act-{M.root}
    assert len(set(M.private.values()))==len(act)-1
    assert len(M.long)==f-1 and len(M.wire)==2*(f-1)
    # Independent closure on actual witness graph: a full link to an active
    # double forces a hole empty; a hole with two known opposite wires also does.
    # Use sign equations forced by tag links, arbitrary orientations consistent
    # with data parity. No reliance on short/long activation parent metadata.
    E=set(M.private.values()); owner={h:c for c,h in M.private.items()}
    # For each edge classify full links; tag orientation forced by data metadata.
    full=nx.Graph(); full.add_nodes_from(Q)
    for (u,w),p in M.links.items():
        if len(p)==len(M.labels[u])*len(M.labels[w]): full.add_edge(u,w)
    active={M.root}; col={}; progress=True
    while progress:
        before=(len(active),len(col))
        for c in active & set(M.data):
            l,r,_=M.data[c]
            # Path color parity: original S red, internal index parity.
            col[l]=(l[-1]%2 if l[0]=='s' else 0)
            col[r]=(r[-1]%2 if r[0]=='s' else 0)
            assert col[l]!=col[r]
        for w,s in M.wire.items():
            if s in col and full.has_edge(s,w): col[w]=col[s]
        for h in E:
            ns=set(full[h])
            if ns&active or {col[x] for x in ns if x in col}=={0,1}:
                active.add(owner[h])
        progress=(len(active),len(col))!=before
    assert active==act
    # Every active selected twice, all E empty, remaining singles. H^+ removes
    # all edges incident to a nonempty double; wire links are monochromatic.
    sup=nx.Graph(); sup.add_nodes_from(Q)
    for u,w in Q.edges():
        if u in E or w in E or (u not in act and w not in act): sup.add_edge(u,w)
    q=sum(bool(set(c)&act) for c in nx.connected_components(sup))
    blocked=sum(sum(x in act for x in Q[h])==1 for h in E)
    assert q==f and blocked==f-1
    return len(Q)

def source_solution(H, domains, relations):
    vs=list(H); edges=[tuple(sorted(e)) for e in H.edges()]
    for vals in product(*(domains[v] for v in vs)):
        a=dict(zip(vs,vals))
        if all((a[u],a[v]) in relations[u,v] for u,v in edges): return a
    return None

def planted(M, a):
    sel={}
    colors={}
    for v in M.H: colors[('S',v)]=0; sel[('S',v)]=a[v]
    for e in M.paths:
        u,v=e; t=(a[u],a[v])
        for i in (1,2,3): colors[('s',e,i)]=i%2; sel[('s',e,i)]=t
    for w,s in M.wire.items(): colors[w]=colors[s]; sel[w]=0
    z={}
    for v in M.Q:
        if v in sel:
            i=M.labels[v].index(sel[v]); z[v]=(i,-1) if colors[v]==0 else (-1,i)
        elif v in M.private.values(): z[v]=(-1,-1)
        elif v in M.data:
            l,r,ts=M.data[v]; i=ts.index((sel[l],sel[r])); p,q=2*i,2*i+1
            z[v]=(p,q) if colors[l]==0 else (q,p)
        else: z[v]=(0,1)
    assert M.good(z) and sum(M.score(s) for s in z.values())==1
    return z

def optimize(M,cap=8_000_000):
    """Exact max-plus elimination of all local colored states, not forced-pattern search."""
    vs=list(M.Q); ids={v:i for i,v in enumerate(vs)}; states=[M.states(v) for v in vs]
    sizes=[len(s) for s in states]; factors=[]; NEG=-1_000_000
    for i,ss in enumerate(states): factors.append(((i,),np.array([M.score(s) for s in ss],dtype=np.int32)))
    for (u,v),p in M.links.items():
        i,j=ids[u],ids[v]; ar=np.empty((sizes[i],sizes[j]),dtype=np.int32)
        for a,(r,b) in enumerate(states[i]):
            for k,(rr,bb) in enumerate(states[j]): ar[a,k]=NEG if (r,bb) in p or (b,rr) in p else 0
        factors.append(((i,j),ar))
    remaining=set(range(len(vs))); peak=0
    while remaining:
        # Minimize dense tensor size, deterministic tie break.
        ns={v:{v} for v in remaining}
        for scope,_ in factors:
            for v in scope: ns[v].update(scope)
        def cells(v):
            out=1
            for x in ns[v]: out*=sizes[x]
            return out
        v=min(remaining,key=lambda x:(cells(x),len(ns[x]),x)); cost=cells(v); peak=max(peak,cost)
        if cost>cap: return None,peak
        hit=[(sc,a) for sc,a in factors if v in sc]; factors=[(sc,a) for sc,a in factors if v not in sc]
        union=tuple(sorted(ns[v])); pos={x:i for i,x in enumerate(union)}
        ar=np.zeros(tuple(sizes[x] for x in union),dtype=np.int32)
        for sc,a in hit:
            order=sorted(range(len(sc)),key=lambda i:pos[sc[i]])
            b=a.transpose(order) if order!=list(range(len(sc))) else a
            shape=[1]*len(union)
            for x in sc: shape[pos[x]]=sizes[x]
            ar+=b.reshape(shape)
        axis=pos[v]; ar=ar.max(axis=axis); new=tuple(x for x in union if x!=v)
        factors.append((new,ar)); remaining.remove(v)
    return sum(int(a) for sc,a in factors),peak

def split_grid(k):
    H=nx.Graph()
    for i in range(k):
        for j in range(k):
            v=i*k+j; H.add_node(v)
            if i: H.add_edge(v,v-k)
            if j: H.add_edge(v,v-1)
    nxt=k*k
    for i in range(1,k-1):
        for j in range(1,k-1):
            v=i*k+j; w=nxt; nxt+=1; H.add_node(w); H.add_edge(v,w)
            # south/west incidences moved to adjacent copy; preserves embedding.
            # A neighbor already split may now use its own new port, so identify
            # original adjacency via the maintained port map instead (below).
    # Rebuild with explicit ports, avoiding neighbor mutations.
    G=nx.Graph(); port={}; nxt=k*k
    for i in range(k):
        for j in range(k):
            v=i*k+j; G.add_node(v); port[v]={d:v for d in 'NESW'}
            if 0<i<k-1 and 0<j<k-1:
                w=nxt;nxt+=1;G.add_edge(v,w);port[v]['S']=w;port[v]['W']=w
    for i in range(k):
        for j in range(k):
            v=i*k+j
            if i+1<k: G.add_edge(port[v]['S'],port[v+k]['N'])
            if j+1<k: G.add_edge(port[v]['E'],port[v+1]['W'])
    return G

def main():
    rng=random.Random(17302); count=0; max_m=0; max_faces=0
    # Vary face geometry, including bridges and degree-three vertices.
    atlas=[g for g in nx.graph_atlas_g() if 2<=len(g)<=7 and nx.is_connected(g)
           and max(dict(g.degree()).values())<=3 and nx.check_planarity(g)[0]]
    for H in atlas+[split_grid(k) for k in range(2,15)]:
        domains={v:[0] for v in H}; rel={tuple(sorted(e)):[(0,0)] for e in H.edges()}
        M=construct(H,domains,rel); max_m=max(max_m,check_layout(M)); max_faces=max(max_faces,M.f)
        planted(M,{v:0 for v in H}); count+=1
    print(f'layout + activation + planted gap + sharp support checks: {count}; max m={max_m}; max faces={max_faces}',flush=True)
    cases=[]
    H=nx.path_graph(2)
    for mask in range(1,16):
        pairs=[(x,y) for i,(x,y) in enumerate(product(range(2),repeat=2)) if mask>>i&1]
        cases.append((H,{0:[0,1],1:[0,1]},{(0,1):pairs}))
    # Contradictory nonempty relations, not merely empty-relation early exits.
    cases.extend([(nx.path_graph(3),{i:[0,1] for i in range(3)},
                   {(0,1):[(0,0)],(1,2):[(1,0)]}),
                  (nx.cycle_graph(3),{i:[0,1] for i in range(3)},
                   {tuple(sorted(e)):[(0,1),(1,0)] for e in nx.cycle_graph(3).edges()})])
    for H in [nx.path_graph(3),nx.path_graph(4),nx.star_graph(3),nx.cycle_graph(3),nx.cycle_graph(4),nx.complete_graph(4),split_grid(2)]:
        for trial in range(8):
            dom={v:[0,1] for v in H}; rel={}
            for e in H.edges():
                mask=rng.randrange(1,16); rel[tuple(sorted(e))]=[t for i,t in enumerate(product(range(2),repeat=2)) if mask>>i&1]
            cases.append((H,dom,rel))
    yes=no=skip=0; peak=0
    for H,dom,rel in cases:
        a=source_solution(H,dom,rel); M=construct(H,dom,rel); check_layout(M)
        if a is not None: planted(M,a)
        z,p=optimize(M); peak=max(peak,p if z is not None else 0)
        if z is None: skip+=1; continue
        assert z==int(a is not None),(H.edges(),dom,rel,z,a,p)
        yes+=int(a is not None);no+=int(a is None)
    print(f'exact full colored-state optima: {yes+no} ({yes} yes, {no} no), cap skips={skip}; peak tensor cells={peak}',flush=True)
    assert yes>0 and no>0
    print('PASS',flush=True)
if __name__=='__main__': main()
