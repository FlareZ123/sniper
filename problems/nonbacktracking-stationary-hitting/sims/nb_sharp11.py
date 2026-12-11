import networkx as nx
import sympy as S
Q=S.Rational

def check(G):
    n=len(G); d=dict(G.degree()); arcs=[(u,v) for u,v in G.edges for u,v in ((u,v),(v,u))]; m=len(arcs)//2; q=2*m
    A={e:i for i,e in enumerate(arcs)}
    P=S.zeros(q); proj=S.zeros(q)
    for i,(u,v) in enumerate(arcs):
        for w in G[v]:
            if w!=u:P[i,A[v,w]]=Q(1,d[v]-1)
        for w in G[u]:proj[i,A[u,w]]=Q(1,d[u])
    Z=(S.eye(q)-P+S.ones(q)/q).inv()
    edge=S.trace(Z)-1; tr=S.trace(proj*Z)-1
    hubs=[u for u in G if d[u]>2]; used=set(); paths=[]
    for u in hubs:
        for v in G[u]:
            if frozenset((u,v)) in used:continue
            p=[u,v]; used.add(frozenset((u,v)))
            while d[p[-1]]==2:
                w=next(w for w in G[p[-1]] if w!=p[-2]); used.add(frozenset((p[-1],w)));p.append(w)
            paths.append(p)
    assert len(used)==m
    idx={v:i for i,v in enumerate(hubs)}; h=len(hubs); Lap=S.zeros(h); data=[]
    for p in paths:
        u,v=p[0],p[-1]; ell=len(p)-1; r=1-Q(1,d[u])-Q(1,d[v]); f=Q(ell-1,2)+Q(d[u]-1,d[u]**2)+Q(d[v]-1,d[v]**2)
        a=S.zeros(h,1);a[idx[u]]+=1;a[idx[v]]-=1;Lap+=a*a.T/r;data.append((a,r,f))
    L=(Lap+S.ones(h)/h).inv()
    corr=sum(f/r*(1-(a.T*L*a)[0]/r) for a,r,f in data)
    predicted=q-2*n+sum(Q(1,v) for v in d.values())+corr
    assert predicted==edge-tr,(G.edges,edge-tr,predicted)
    assert 0<=predicted<=Q(7,2)*m
    return predicted

if __name__=='__main__':
    total=0
    for G in nx.graph_atlas_g():
        if 4<=len(G)<=6 and nx.is_connected(G) and min(dict(G.degree()).values())>=2 and max(dict(G.degree()).values())>2:
            check(G);total+=1
    print('Exact edge/trace identity:',total,'atlas graphs')
    for l in range(1,5):
        G=nx.barbell_graph(3,l-1);check(G)
    print('Four triangle barbells passed')
    for k in range(2,7):
        G=nx.disjoint_union_all([nx.complete_graph(4) for _ in range(k)])
        for i in range(k-1):G.add_edge(4*i+1,4*(i+1))
        d=dict(G.degree()); L=S.zeros(4*k)
        for u,v in G.edges:
            a=S.zeros(4*k,1);a[u]=1;a[v]=-1;r=1-Q(1,d[u])-Q(1,d[v]);L+=a*a.T/r
        a=S.zeros(4*k,1);a[0]=1;a[-3]=-1
        R=(a.T*(L+S.ones(4*k)/(4*k)).inv()*a)[0]
        if k==2:base=R
        assert R==base+(k-2)*Q(8,11),(k,R,base)
    print('K4 chain exact incremental resistance 8/11 verified')
