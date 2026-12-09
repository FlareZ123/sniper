import networkx as nx
from itertools import combinations
from random import Random

def invariants(g):
    g=nx.convert_node_labels_to_integers(g); n=len(g)
    adj=[sum(1<<j for j in g[i]) for i in range(n)]
    allmask=(1<<n)-1
    ind=[]; a=0; v=n; pe=0
    for s in range(1<<n):
        if any(s>>i&1 and adj[i]&s for i in range(n)): continue
        k=s.bit_count(); a=max(a,k); pe+=(-1)**k; ind.append(s)
        N=0
        for i in range(n):
            if s>>i&1: N|=adj[i]
        rem=allmask^N
        if not any(rem>>i&1 and adj[i]&rem for i in range(n)): v=min(v,k)
    return g, a, v, pe, [s for s in ind if s.bit_count()==a]

def shape(g, mask):
    M={i for i in g if mask>>i&1}; C=set(g)-M
    if len(C)<3: return False,False
    leaf={c:0 for c in C}; P=nx.Graph(); P.add_nodes_from(C)
    for m in M:
        nbr=list(g[m])
        if len(nbr)==1: leaf[nbr[0]]+=1
        elif len(nbr)==2: P.add_edge(*nbr)
        else: return False,False
    E=list(g.subgraph(C).edges()); supp={c for c in C if P.degree(c)}
    if len(E)==0 and supp==C:
        if len(C)==3 and P.number_of_edges()==3:
            return True,sum(leaf[c]==0 for c in C)!=1
        for h in C:
            if set(P[h])==C-{h} and P.number_of_edges()==len(C)-1:
                z=sum(leaf[c]==0 for c in C-{h})
                if z<=1: return True,(z==0 and leaf[h]>0) or (z==1 and leaf[h]==0)
        return False,False
    if len(E)==1:
        for h,u in [E[0],E[0][::-1]]:
            if supp==C-{u} and set(P[h])==C-{h,u} and P.number_of_edges()==len(C)-2 and all(leaf[c]>0 for c in C-{h}):
                return True,leaf[h]==0
    return False,False

def check(g):
    g,a,v,pe,ms=invariants(g); b=len(g)-a
    if b<3: return
    for m in ms:
        eq, top=shape(g,m)
        assert eq==(v==b-1),(g.edges(),m,a,v,eq)
        assert top==(v==b-1 and pe!=0),(g.edges(),m,a,v,pe,top)

def make(p, kind, t, l):
    g=nx.Graph(); g.add_nodes_from(range(p+1)); idx=p+1
    if kind=='triangle': pairs=[(0,1),(1,2),(0,2)]
    elif kind=='edge': pairs=[(0,i) for i in range(1,p)]; g.add_edge(0,p)
    else: pairs=[(0,i) for i in range(1,p+1)]
    for (a,b),k in zip(pairs,t):
        for _ in range(k): g.add_edges_from([(a,idx),(b,idx)]);idx+=1
    for c,k in enumerate(l):
        for _ in range(k): g.add_edge(c,idx);idx+=1
    return g

if __name__=='__main__':
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g) and nx.is_bipartite(g)]
    for g in atlas: check(g)
    r=Random(70); count=0
    for n in range(8,15):
        for _ in range(30):
            a=r.randrange(1,n); g=nx.Graph(); g.add_nodes_from(range(n));g.add_edges_from((i,j) for i in range(a) for j in range(a,n) if r.random()<0.45)
            if nx.is_connected(g): check(g); count+=1
    k=0
    for p in range(2,5):
        for kind in ['star','edge']+(['triangle'] if p==2 else []):
            for _ in range(30):
                t=[r.randrange(1,3) for _ in range(3 if kind=='triangle' else p-(kind=='edge'))]; l=[r.randrange(0,3) for _ in range(p+1)]
                if kind=='edge': l[p]=max(1,l[p])
                g=make(p,kind,t,l)
                if len(g)<=17 and nx.is_connected(g): check(g);k+=1
    print('PASS atlas',len(atlas),'random',count,'template',k)
