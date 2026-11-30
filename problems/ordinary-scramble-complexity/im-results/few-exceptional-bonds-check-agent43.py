"""Exact characterization check for few >=3-link cheap bonds. NetworkX 3.6.1.
Uses heavy-port oracle and bounded-block checker helpers. Not the FPT
enumeration/automaton implementation."""
from itertools import combinations,product
from random import Random
import networkx as nx
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
spec=spec_from_file_location("blocks",Path(__file__).with_name("bounded-block-quotient-check-agent43.py"))
blocks=module_from_spec(spec);spec.loader.exec_module(blocks)
threshold=blocks.threshold
allowed_test=blocks.allowed_test
generate=blocks.generate
shuffles=blocks.shuffles
def components(n,edges,omit=()):
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((u,v) for i,(u,v,w) in enumerate(edges) if i not in omit)
    return list(nx.connected_components(g))
def component(n,edges,t,omit=()):
    return next(s for s in components(n,edges,omit) if t in s)
def exceptional(bags,Q,k):
    q=len(bags);g=nx.Graph();g.add_nodes_from(range(q));g.add_edges_from((u,v) for u,v,w in Q)
    out=[]
    for mask in range(1,(1<<q)-1,2):
        S={i for i in range(q) if mask>>i&1};B=set(g)-S
        if not nx.is_connected(g.subgraph(S)) or not nx.is_connected(g.subgraph(B)):continue
        F=[w for u,v,w in Q if (u in S)!=(v in S)]
        if len(F)>=3 and sum(F)<k:out.append(sum(1<<v for i in S for v in bags[i]))
    return out
def reduced_cactus(bags,Q,k):
    q=len(bags);g=nx.Graph();g.add_nodes_from(range(q));g.add_weighted_edges_from([(u,v,1) for u,v,w in Q],weight='capacity')
    T=nx.gomory_hu_tree(g,capacity='capacity')
    T.remove_edges_from([(u,v) for u,v,d in T.edges(data=True) if d['weight']<3])
    parts=list(nx.connected_components(T));idx={x:i for i,P in enumerate(parts) for x in P}
    RB=[sum([bags[x] for x in P],[]) for P in parts];R=[(idx[u],idx[v],w) for u,v,w in Q if idx[u]!=idx[v]];r=len(RB)
    s=nx.Graph();s.add_nodes_from(range(r));s.add_edges_from((u,v) for u,v,w in R)
    cycles=[];bridges=[]
    for V in nx.biconnected_components(s):
        es=[i for i,(u,v,w) in enumerate(R) if u in V and v in V]
        if len(es)==1:bridges.extend(es)
        else:
            assert len(es)==len(V)
            assert all(sum(x in R[i][:2] for i in es)==2 for x in V)
            cycles.append(es)
    bad={i for i in bridges if R[i][2]>=k}
    for C in cycles:
        z=min(C,key=lambda i:(R[i][2],i))
        bad.update(i for i in C if i!=z and R[i][2]+R[z][2]>=k)
    h=nx.Graph();h.add_nodes_from(range(r));h.add_edges_from(R[i][:2] for i in bad)
    parts2=list(nx.connected_components(h));idx2={x:i for i,P in enumerate(parts2) for x in P}
    CB=[sum([RB[x] for x in P],[]) for P in parts2];C=[];newidx={}
    for i,(u,v,w) in enumerate(R):
        if idx2[u]!=idx2[v]:newidx[i]=len(C);C.append((idx2[u],idx2[v],w))
    Cy=[[newidx[i] for i in Z if i in newidx] for Z in cycles];Cy=[Z for Z in Cy if Z]
    assert all(len(Z)>=2 for Z in Cy)
    return CB,C,Cy
def solve(bags,Q,n,G,k,X):
    CB,C,Cy=reduced_cactus(bags,Q,k);q=len(CB);full=(1<<n)-1
    assert max(map(len,CB)) <= (k-1)*2**len(X)
    omitted={min(Z,key=lambda i:(C[i][2],i)) for Z in Cy};allcy={i for Z in Cy for i in Z}
    bonds=[(i,) for i in range(len(C)) if i not in allcy]
    bonds += [(i,j) for Z in Cy for i,j in combinations(Z,2) if C[i][2]+C[j][2]<k]
    assert all(C[i][2]<k for i in range(len(C)))
    assert all(C[i][2]+C[next(j for j in Z if j in omitted)][2]<k for Z in Cy for i in Z if i not in omitted)
    g=nx.Graph();g.add_nodes_from(range(len(bags)));g.add_edges_from((u,v) for u,v,w in Q)
    cactus_sides=set()
    for F in bonds:
        S=component(q,C,0,F);m=sum(1<<v for j in S for v in CB[j]);cactus_sides|={m,full^m}
    for mask in range(1,(1<<len(bags))-1,2):
        S={i for i in range(len(bags)) if mask>>i&1};B=set(g)-S
        if not nx.is_connected(g.subgraph(S)) or not nx.is_connected(g.subgraph(B)):continue
        F=[w for u,v,w in Q if (u in S)!=(v in S)]
        if len(F)<=2 and sum(F)<k:assert sum(1<<v for i in S for v in bags[i]) in cactus_sides
    tgraph=nx.Graph();tgraph.add_nodes_from(range(q));tgraph.add_edges_from((u,v) for i,(u,v,w) in enumerate(C) if i not in omitted)
    assert nx.is_tree(tgraph)
    ids={frozenset((u,v)):i for i,(u,v,w) in enumerate(C) if i not in omitted}
    for t in range(q):
        special=[];which={}
        for Z in Cy:
            z=next(i for i in Z if i in omitted);u,v,w=C[z];verts={x for i in Z for x in C[i][:2]}
            if t not in verts or t in (u,v):continue
            p=nx.shortest_path(tgraph,t,u);A=[ids[frozenset(e)] for e in zip(p,p[1:])]
            p=nx.shortest_path(tgraph,t,v);B=[ids[frozenset(e)] for e in zip(p,p[1:])]
            j=len(special);special.append(list(shuffles(A,B[::-1])))
            for a in A:
                for b in B:which[frozenset((a,b))]=(j,a,b)
        cuts=[(sum(1<<v for x in component(q,C,t,F) for v in CB[x]),which.get(frozenset(F))) for F in bonds]
        for orders in product(*special):
            fixed=[]
            for s,info in cuts:
                if info:
                    j,a,b=info
                    if orders[j][a]<orders[j][b]:s=full^s
                fixed.append(s)
            if not allowed_test(n,G,k,fixed):continue
            for exc in product(*[(s,full^s) for s in X]):
                if allowed_test(n,G,k,fixed+list(exc)):return True,max(map(len,CB)),q
    return False,max(map(len,CB)),q
def main():
    rng=Random(43754);total=Y=R=large=multi=0;maxr=0
    templates=[[(0,'K4')],[(0,'diamond')],[(0,'K23')],[(0,'K4'),(0,'4')],[(0,'diamond'),(1,'K4')],[(0,'K23'),(0,'3'),(1,'bridge')],[(0,'4'),(1,'diamond'),(3,'3')],[(0,'oct')],[(0,'diamond'),(0,'diamond')]]
    for k in range(4,8):
        c=y=0
        for j,T in enumerate(templates):
            if k==4 and j==7:continue
            for i in range(10):
                bags,Q,n,G=generate(rng,k,T);X=exceptional(bags,Q,k)
                if len(X)>9:continue
                a=threshold(n,G,k);b,s,q=solve(bags,Q,n,G,k,X)
                assert a==b,(k,T,bags,Q,G,X,a,b)
                c+=1;y+=a;R+=bool(X);large+=s>=k;multi+=q>1 and bool(X);maxr=max(maxr,len(X))
        total+=c;Y+=y;print(k,c,y,flush=True)
    print('total',total,'yes',Y,'no',total-Y,'positive-exception-count',R,'large-central-superbags',large,'mixed-cactus-exceptions',multi,'maxr',maxr)
if __name__=='__main__':main()
