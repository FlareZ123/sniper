#!/usr/bin/env python3
"""Exact local and full score diagnostics for degree-five planar cubic hardness."""
from itertools import product, combinations
import numpy as np
import networkx as nx


def states(s):
    return [(r,b) for r in range(-1,s) for b in range(-1,s)
            if r < 0 or b < 0 or r != b]


def dbl(x):
    return x[0] >= 0 and x[1] >= 0


def conflict(x,y,S,T):
    return int((x[0] in S or y[0] in T) and (x[1] in S or y[1] in T))


def eq_or():
    return [(set(p),set(p)) for p in combinations(range(3),2)]


def relation(kind):
    return [({i},{j}) for i,j in product(range(3),repeat=2)
            if (i != j if kind=='eq' else i == j)]


def cost(x,y,W):
    return sum(conflict(x,y,S,T) for S,T in W)


def local_checks():
    n=0
    for x,y in product(states(3),repeat=2):
        c=cost(x,y,eq_or())
        if dbl(x) or dbl(y):
            assert c >= 1
        if dbl(x) and dbl(y):
            assert (c==1) == (x==y)
        n+=1
    for s,t in [(3,2),(2,2),(2,3)]:
        for x,y in product(states(s),states(t)):
            c=cost(x,y,[(set(range(s)),set(range(t)))])
            if dbl(x) or dbl(y): assert c==1
            n+=1
    for k in ('eq','neq'):
        for x,y in product(filter(dbl,states(3)),repeat=2):
            z=(x[0],y[1],x[1],y[0])
            assert (cost(x,y,relation(k))==0)==((z[0]==z[1] and z[2]==z[3]) if k=='eq' else (z[0]!=z[1] and z[2]!=z[3]))
            n+=1
    return n


def build(G):
    # Subdivide every edge with equality on one half and inequality on the other.
    H=nx.Graph(); H.add_nodes_from(G.nodes())
    for i,(u,v) in enumerate(G.edges()):
        z=('e',i); H.add_edge(u,z,kind='eq'); H.add_edge(z,v,kind='neq')
    planar,embedding=nx.check_planarity(H); assert planar
    T=nx.dfs_tree(H)
    tedges={frozenset((u,v)) for u,v in T.edges()}
    Q=nx.Graph(); act=nx.Graph(); ports={}
    def add(s):
        n=len(Q); Q.add_node(n,size=s); act.add_node(n); return n
    def edge(a,b,W,is_act=False):
        assert not Q.has_edge(a,b)
        Q.add_edge(a,b,w=W,order=(a,b))
        if is_act: act.add_edge(a,b)
    # The order of the two ports for each tree edge at its opposite ends is reversed,
    # realizing two parallel noncrossing strips in the rotation system.
    index={v:i for i,v in enumerate(H)}
    for v in H:
        kinds=[]
        for u in embedding.neighbors_cw_order(v):
            pair=[('c',u)]
            if frozenset((u,v)) in tedges:
                pair.append(('t',u))
                if index[u]<index[v]: pair.reverse()
            kinds.extend(pair)
        path=[]
        for j,(k,u) in enumerate(kinds):
            if j: path.append(add(3))
            p=add(3); path.append(p); ports[v,k,u]=p
        for a,b in zip(path,path[1:]): edge(a,b,eq_or(),True)
    for u,v,data in H.edges(data=True):
        edge(ports[u,'c',v],ports[v,'c',u],relation(data['kind']))
        if frozenset((u,v)) in tedges:
            a,b=add(2),add(2)
            path=[ports[u,'t',v],a,b,ports[v,'t',u]]
            for x,y in zip(path,path[1:]):
                edge(x,y,[(set(range(Q.nodes[x]['size'])),set(range(Q.nodes[y]['size'])))],True)
    assert nx.is_tree(act)
    assert nx.is_connected(Q) and nx.is_bipartite(Q) and nx.check_planarity(Q)[0]
    assert max(dict(Q.degree()).values()) <= 3
    assert len(Q)==4*H.number_of_edges()+5*len(H)-6
    bd={u:[Q.nodes[u]['size'] for i in range(Q.nodes[u]['size'])] for u in Q}
    for a,b,data in Q.edges(data=True):
        x,y=data['order']
        for S,U in data['w']:
            assert len(S)+len(U)<=5
            for i in S: bd[x][i]+=1
            for i in U: bd[y][i]+=1
    assert max(max(d) for d in bd.values())<=9
    return Q


def full_score(Q, cap=7_000_000):
    """Max-plus variable elimination over *all* red-blue states, conflicts allowed."""
    xs={v:states(Q.nodes[v]['size']) for v in Q}
    factors=[]
    for v in Q:
        factors.append(((v,),np.array([int(r>=0)+int(b>=0)-1 for r,b in xs[v]],dtype=np.int16)))
    for u,v,d in Q.edges(data=True):
        a,b=d['order']; W=d['w']
        factors.append(((a,b),np.array([[-cost(x,y,W) for y in xs[b]] for x in xs[a]],dtype=np.int16)))
    M=Q.copy(); maxsize=0
    while M:
        def key(u):
            N=list(M[u]); return (sum(not M.has_edge(v,w) for v,w in combinations(N,2)),len(N),u)
        v=min(M,key=key); N=list(M[v]); union=tuple(sorted([v]+N)); dims=[len(xs[u]) for u in union]
        sz=int(np.prod(dims,dtype=np.int64)); maxsize=max(maxsize,sz)
        if sz>cap: return None,maxsize
        tensor=np.zeros(dims,dtype=np.int16); keep=[]
        for scope,arr in factors:
            if v not in scope: keep.append((scope,arr)); continue
            positions=[union.index(u) for u in scope]; order=np.argsort(positions)
            shape=[1]*len(union)
            for u,p in zip(scope,positions): shape[p]=len(xs[u])
            tensor+=arr.transpose(order).reshape(shape)
        i=union.index(v); new_scope=union[:i]+union[i+1:]
        keep.append((new_scope,tensor.max(axis=i))); factors=keep
        M.add_edges_from(combinations(N,2)); M.remove_node(v)
    return sum(int(a) for scope,a in factors),maxsize


def colorable(G):
    V=sorted(G,key=lambda v:-G.degree(v)); X={}
    def visit(i):
        if i==len(V): return True
        v=V[i]
        for c in range(3):
            if all(X.get(w,-1)!=c for w in G[v]):
                X[v]=c
                if visit(i+1): return True
                del X[v]
        return False
    return visit(0)


def main():
    print('local state comparisons',local_checks())
    # All connected planar atlas graphs through order five, and further controls.
    graphs=[g for g in nx.graph_atlas_g() if 2<=len(g)<=5 and nx.is_connected(g) and nx.check_planarity(g)[0]]
    graphs += [nx.cycle_graph(8), nx.wheel_graph(6), nx.wheel_graph(7), nx.grid_2d_graph(3,3), nx.octahedral_graph(), nx.cubical_graph(), nx.icosahedral_graph()]
    passed=skips=sat=unsat=0; mx=0
    for G in graphs:
        Q=build(G); value,size=full_score(Q); mx=max(mx,size)
        if value is None: skips+=1; continue
        truth=colorable(G)
        assert value==int(truth),(G.edges(),value,truth)
        passed+=1; sat+=truth; unsat+=not truth
    print('quotient checks',len(graphs),'full exact gaps',passed,'yes',sat,'no',unsat,'tensor-cap skips',skips,'max considered tensor',mx)
    print('PASS')

if __name__=='__main__': main()
