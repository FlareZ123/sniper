import networkx as nx
from itertools import combinations

def test(H):
    n=len(H); edges=list(H.edges()); m=len(edges); k=m-n+2
    darts=[(u,i) for i,(a,b) in enumerate(edges) for u in (a,b)]
    adj=[sum(1<<j for j,(w,f) in enumerate(darts) if j!=i and (u==w or e==f)) for i,(u,e) in enumerate(darts)]
    full=(1<<(2*m))-1
    def actual(S):
        while S!=full:
            add=0
            for i,A in enumerate(adj):
                if (S>>i)&1:
                    w=A&~S
                    if w and not w&(w-1): add|=w
            if not add: return False
            S|=add
        return True
    def predicted(S):
        T=nx.Graph(); T.add_nodes_from(H); chords=[]; special=[]; active=[]
        for i,(u,v) in enumerate(edges):
            c=(S>>(2*i))&3
            if c==0:T.add_edge(u,v)
            elif c==3:special.append((u,v))
            elif c==1:chords.append((u,v))
            else:chords.append((v,u))
        for u in H:
            if all((S>>i)&1 for i,(w,_) in enumerate(darts) if u==w):active.append(u)
        if len(special)==1 and not active and nx.is_tree(T):
            starts=set(special[0]); U=T
        elif not special and len(active)==1 and T.degree(active[0])==0:
            starts=set(active); U=T.subgraph(set(H)-starts)
            if not nx.is_tree(U):return False
        else:return False
        for root in U:
            D=nx.DiGraph();D.add_nodes_from(H);D.add_edges_from(chords)
            D.add_edges_from((v,u) for u,v in nx.bfs_edges(U,root))
            if nx.is_directed_acyclic_graph(D) and all(D.in_degree(u)>0 or u in starts for u in H):return True
        return False
    total=hits=0
    for ids in combinations(range(2*m),k):
        S=sum(1<<i for i in ids); a=actual(S); b=predicted(S);total+=1;hits+=a
        assert a==b,(edges,ids,a,b)
    return total,hits

if __name__=='__main__':
    total=hits=graphs=0
    for H in nx.graph_atlas_g():
        if len(H)<3 or len(H)>6 or H.number_of_edges()>9 or not nx.is_biconnected(H):continue
        t,h=test(H);total+=t;hits+=h;graphs+=1
    print(f'{graphs} graphs, {total} seed masks, {hits} minimum sets PASS')
