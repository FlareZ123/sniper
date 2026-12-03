#!/usr/bin/env python3
"""Exact max-plus check of degree-four singleton-relay construction (Agent47)."""
import itertools as it
import networkx as nx
import numpy as np


def states(n):
    return [(r,b) for r in range(-1,n) for b in range(-1,n) if r != b or r == -1]


def conflict(s,t,p,q):
    return (s[0] in p or t[0] in q) and (s[1] in p or t[1] in q)


def construct(G):
    """Connected planar G with at least two vertices; one-subdivide it."""
    H=nx.Graph(); H.add_nodes_from(G.nodes)
    for i,(u,v) in enumerate(G.edges):
        w=('sub',i); H.add_edge(u,w,eq=True); H.add_edge(w,v,eq=False)
    ok,emb=nx.check_planarity(H); assert ok
    side=nx.bipartite.color(H)
    F={frozenset(e) for e in nx.minimum_spanning_tree(H).edges}
    Q=nx.Graph(); T=nx.Graph(); size={}; parity={}; port={}; factors={}
    def vertex(n,p):
        k=len(size); size[k]=n; parity[k]=p; Q.add_node(k)
        if n==3:T.add_node(k)
        return k
    def edge(u,v,ws):
        assert u!=v and not Q.has_edge(u,v)
        Q.add_edge(u,v); factors[(u,v)]=ws
    for v in H:
        ports=[]
        for w in emb.neighbors_cw_order(v):
            c=vertex(3,side[v]); port[v,w,'c']=c; ports.append(c)
            if frozenset((v,w)) in F:
                a=vertex(3,0); port[v,w,'a']=a; ports.append(a)
        for a,b in zip(ports,ports[1:]):
            path=[a,b] if parity[a]!=parity[b] else [a,vertex(3,1-parity[a]),b]
            for u,w in zip(path,path[1:]):
                ps=[frozenset(p) for p in it.combinations(range(3),2)]
                edge(u,w,[(p,p) for p in ps]); T.add_edge(u,w)
    for u,v in H.edges:
        a,b=port[u,v,'c'],port[v,u,'c']; eq=H[u][v]['eq']
        edge(a,b,[({x},{y}) for x in range(3) for y in range(3) if (x!=y if eq else x==y)])
        if frozenset((u,v)) in F:
            a,b=port[u,v,'a'],port[v,u,'a']; s=vertex(1,1)
            for w in (a,b): edge(w,s,[({x},{0}) for x in range(3)])
            T.add_edge(a,b)
    assert nx.is_tree(T) and nx.is_connected(Q) and nx.check_planarity(Q)[0]
    assert max(dict(Q.degree).values())<=3 and all(parity[u]!=parity[v] for u,v in Q.edges)
    deg={v:[size[v]]*size[v] for v in size}  # clique neighbors + private leaf
    for (u,v),ws in factors.items():
        for p,q in ws:
            assert len(p)+len(q)<=4
            for i in p: deg[u][i]+=1
            for i in q: deg[v][i]+=1
    assert max(max(d) for d in deg.values())<=9
    return Q,size,factors


def optimize(Q,size,ws,cap=6_000_000):
    """No forced-state assumptions: maximize d-e-c over every colored state."""
    dom={v:states(n) for v,n in size.items()}; fac=[]
    for v,ds in dom.items():
        fac.append(((v,),np.array([int(r>=0)+int(b>=0)-1 for r,b in ds],dtype=np.int16)))
    for (u,v),ps in ws.items():
        a=np.array([[-sum(conflict(s,t,p,q) for p,q in ps) for t in dom[v]] for s in dom[u]],dtype=np.int16)
        fac.append(((u,v),a))
    R=Q.copy(); const=0
    while R:
        def cost(v):
            N=list(R[v]); return (np.prod([len(dom[w]) for w in [v]+N],dtype=np.float64),sum(not R.has_edge(a,b) for a,b in it.combinations(N,2)))
        v=min(R,key=cost); rel=[(s,a) for s,a in fac if v in s]; fac=[(s,a) for s,a in fac if v not in s]
        keys=(v,*sorted(set(w for s,a in rel for w in s if w!=v)))
        if np.prod([len(dom[w]) for w in keys],dtype=np.float64)>cap:return None
        Z=np.zeros([len(dom[w]) for w in keys],dtype=np.int16)
        for s,a in rel:
            order=sorted(range(len(s)),key=lambda j:keys.index(s[j])); a=a.transpose(order)
            shape=[1]*len(keys)
            for w in s:shape[keys.index(w)]=len(dom[w])
            Z+=a.reshape(shape)
        a=Z.max(axis=0)
        if len(keys)==1:const+=int(a)
        else:fac.append((keys[1:],a))
        R.add_edges_from(it.combinations(list(R[v]),2));R.remove_node(v)
    return const


def three_color(G):
    order=sorted(G,key=G.degree,reverse=True); c={}
    def rec(k):
        if k==len(order):return True
        v=order[k]
        for a in range(3):
            if all(c.get(w)!=a for w in G[v]):
                c[v]=a
                if rec(k+1):return True
                del c[v]
        return False
    return rec(0)


def local():
    tests=0
    for n in range(3,7):
        D=states(n); ps=[(set(p),set(p)) for p in it.combinations(range(n),2)]
        for s,t in it.product(D,repeat=2):
            c=sum(conflict(s,t,p,q) for p,q in ps)
            sd=-1 not in s; td=-1 not in t
            if sd or td:assert c>=1
            if sd and td:assert (c==1)==(s==t)
            tests+=1
        for s,t,z in it.product(D,D,states(1)):
            c=sum(conflict(s,z,{x},{0})+conflict(t,z,{x},{0}) for x in range(n))
            penalty=c+int(z==(-1,-1)); ds=int(-1 not in s)+int(-1 not in t)
            if ds:assert penalty>=1
            if ds==2:assert (penalty==1)==(z==(-1,-1))
            tests+=1
    return tests


def main():
    print('local exact comparisons',local())
    graphs=[g for g in nx.graph_atlas_g() if 2<=len(g)<=5 and nx.is_connected(g) and nx.check_planarity(g)[0]]
    graphs += [nx.wheel_graph(6),nx.wheel_graph(7),nx.octahedral_graph(),nx.cubical_graph(),nx.complete_graph(4),nx.icosahedral_graph()]
    count=good=bad=skip=0
    for g in graphs:
        Q,n,ws=construct(g); count+=1
        got=optimize(Q,n,ws)
        if got is None:skip+=1;continue
        want=int(three_color(g));assert got==want,(len(g),list(g.edges),got,want)
        good+=want;bad+=1-want
    print('planar bipartite cubic layouts',count,'exact gap tests',good+bad,'yes',good,'no',bad,'tensor cap skips',skip)

if __name__=='__main__':main()
