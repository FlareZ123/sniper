from itertools import product
import networkx as nx
WEIGHTS=(0,1,2,3,5)
def profile(G):
    nodes=list(G); n=len(nodes); ix={v:i for i,v in enumerate(nodes)}
    adj=[sum(1<<ix[u] for u in G[v]) for v in nodes]; best=[0]*6
    def visit(S,i):
        deg=[(adj[j]&S).bit_count() if S>>j&1 else 0 for j in range(n)]
        if any(deg[j]>1 and any(deg[k]>1 and (adj[j]>>k&1) for k in range(n)) for j in range(n)):return
        count=S.bit_count(); edges=sum(deg)//2; comps=count-edges
        if not edges:best[0]=max(best[0],count)
        for j,w in enumerate(WEIGHTS,1):best[j]=max(best[j],w*comps+edges)
        for j in range(i,n):visit(S|(1<<j),j+1)
    visit(0,0); return tuple(best)
def rooted(G,H,v):
    K=nx.Graph(); K.add_nodes_from(product(G,H)); K.add_edges_from(((g,u),(g,w)) for g in G for u,w in H.edges); K.add_edges_from(((g,v),(f,v)) for g,f in G.edges);return K
def delete(H,S):return H.subgraph(set(H)-set(S))
def closed(H,v):return set(H[v])|{v}
def main():
    gs=[g for g in nx.graph_atlas_g() if 0<len(g)<=3]; hs=[g for g in nx.graph_atlas_g() if 0<len(g)<=4]; tests=0
    for H in hs:
        r=profile(H)
        for v in H:
            a=profile(delete(H,{v}));d=profile(delete(H,closed(H,v)))
            for G in gs:
                g=profile(G); p=profile(rooted(G,H,v)); n=len(G)
                assert p[0]==n*a[0]+max(0,1+d[0]-a[0])*g[0]
                for k in range(2,len(p)):
                    assert p[k]==n*a[k]+(g[k] if d[k]==a[k] else (r[k]-a[k])*g[0]),(H.edges,v,G.edges,k,p,a,d,r,g)
                tests+=1
    print(f'{tests} rooted products: independence and all four positive weights passed')
    for H in hs:
        if len(H)!=3:continue
        for v in H:
            A=profile(delete(H,{v}));D=profile(delete(H,closed(H,v)));R=profile(H)
            G=nx.empty_graph(1);g=profile(G)
            for j in range(2):
                K=rooted(G,H,v);p=profile(K)
                for k in range(2,len(p)):
                    assert p[k]==len(G)*A[k]+(g[k] if D[k]==A[k] else (R[k]-A[k])*g[0])
                G,g=K,p
    print('two-stage 9-vertex tests passed')
if __name__=='__main__':main()
