"""Reproduce Agent 8's central-block and height-only component tests.
Python 3 + networkx (atlas checks). Cycle routine itself is dependency-free.
Run: python central_block_components.py
"""
from itertools import product

class UnionFind:
    def __init__(self,n):
        self.p=list(range(n)); self.s=[1]*n
    def find(self,x):
        while self.p[x]!=x:
            self.p[x]=self.p[self.p[x]]; x=self.p[x]
        return x
    def union(self,x,y):
        x,y=self.find(x),self.find(y)
        if x==y: return
        if self.s[x]<self.s[y]: x,y=y,x
        self.p[y]=x; self.s[x]+=self.s[y]
    def groups(self):
        d={}
        for x in range(len(self.p)): d.setdefault(self.find(x),set()).add(x)
        return {frozenset(s) for s in d.values()}

class MaxTree:
    def __init__(self,vals,g,uf):
        self.n=1<<(len(vals)-1).bit_length()
        self.m=[None]*(2*self.n); self.rep=[None]*(2*self.n)
        self.on=[False]*(2*self.n); self.uf=uf
        for j,v in enumerate(vals):
            self.m[self.n+j]=v; self.rep[self.n+j]=j%g
        for p in range(self.n-1,0,-1):
            c=max((q for q in (2*p,2*p+1) if self.m[q] is not None),
                  key=lambda q:self.m[q],default=None)
            if c is not None: self.m[p]=self.m[c]; self.rep[p]=self.rep[c]
    def cover(self,l,r):
        """Canonical nodes for a half-open interval."""
        l+=self.n; r+=self.n; out=[]
        while l<r:
            if l&1: out.append(l); l+=1
            if r&1: r-=1; out.append(r)
            l//=2; r//=2
        return out
    def activate(self,p):
        if self.on[p]: return
        self.on[p]=True
        if p>=self.n: return
        for q in (2*p,2*p+1):
            if self.m[q]==self.m[p]:
                self.activate(q); self.uf.union(self.rep[p],self.rep[q])

def cycle_components(h):
    g=len(h); assert g>=3
    k=g//2; uf=UnionFind(g)
    plus=MaxTree([h[j%g]+j for j in range(3*g)],g,uf)
    minus=MaxTree([h[j%g]-j for j in range(3*g)],g,uf)
    for i in range(g,2*g):
        x=plus.cover(i+1,i+k+1); y=minus.cover(i-k,i)
        H=max(max(plus.m[p] for p in x)-i,max(minus.m[p] for p in y)+i)
        for t,ns,offset in ((plus,x,-i),(minus,y,i)):
            for p in ns:
                if t.m[p]+offset==H:
                    t.activate(p); uf.union(i%g,t.rep[p])
    return uf.groups()

def cycle_direct(h):
    g=len(h); uf=UnionFind(g)
    for i in range(g):
        z=[(min((i-j)%g,(j-i)%g)+h[j],j) for j in range(g) if j!=i]
        m=max(v for v,j in z)
        for v,j in z:
            if v==m: uf.union(i,j)
    return uf.groups()

def ecc_components(G):
    import networkx as nx
    ds=dict(nx.all_pairs_shortest_path_length(G))
    ec={v:max(ds[v].values()) for v in G}
    E=nx.Graph(); E.add_nodes_from(G)
    E.add_edges_from((v,w) for v in G for w in G if v!=w and ds[v][w]==ec[v])
    return {frozenset(c) for c in nx.connected_components(E)},ds,ec

def block_test(G):
    import networkx as nx
    actual,ds,ec=ecc_components(G)
    a=max(ec,key=ec.get); b=max(ds[a],key=ds[a].get)
    p=nx.shortest_path(G,a,b); D=len(p)-1
    u,v=p[(D-1)//2:(D-1)//2+2]
    B=next(set(c) for c in nx.biconnected_components(G) if u in c and v in c)
    R=G.copy(); R.remove_edges_from(G.subgraph(B).edges)
    parts={}
    for c in nx.connected_components(R):
        roots=c&B; assert len(roots)==1
        parts[next(iter(roots))]=c
    h={i:max(ds[i][x] for x in parts[i]) for i in B}
    H={i:max(ds[i][j]+h[j] for j in B if j!=i) for i in B}
    assert all(h[i]<=H[i] for i in B)
    Q=nx.Graph(); Q.add_nodes_from(B)
    Q.add_edges_from((i,j) for i in B for j in B if i!=j and ds[i][j]+h[j]==H[i])
    expected={frozenset().union(*(parts[i] for i in c)) for c in nx.connected_components(Q)}
    assert actual==expected
    return len(actual)>1

def comp_weights(B,h):
    import networkx as nx
    ds=dict(nx.all_pairs_shortest_path_length(B))
    E=nx.Graph(); E.add_nodes_from(B)
    for i in B:
        m=max(ds[i][j]+h[j] for j in B if j!=i)
        E.add_edges_from((i,j) for j in B if j!=i and ds[i][j]+h[j]==m)
    return {frozenset(c) for c in nx.connected_components(E)}

def comp_diam2(B,h):
    import networkx as nx
    S={i for i in B if h[i]==max(h.values())}
    if len(S)==1 or any(not any(i!=j and not B.has_edge(i,j) for j in S) for i in B):
        return {frozenset(B)}
    E=nx.Graph(); E.add_nodes_from(B)
    E.add_edges_from((i,j) for i in B for j in S if i!=j and not B.has_edge(i,j))
    return {frozenset(c) for c in nx.connected_components(E)}

if __name__=='__main__':
    import networkx as nx
    ngraphs=nred=ndiam=nc=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G): continue
        nred+=block_test(G); ngraphs+=1
        if nx.diameter(G)>2: continue
        for bits in product(range(2),repeat=len(G)):
            h=dict(zip(G,bits))
            assert comp_weights(G,h)==comp_diam2(G,h)
            ndiam+=1
    for g in range(3,9):
        for h in product(range(3),repeat=g):
            assert cycle_components(h)==cycle_direct(h); nc+=1
    assert (ngraphs,nred,ndiam,nc)==(995,52,52292,9828)
    print(ngraphs,nred,ndiam,nc)
