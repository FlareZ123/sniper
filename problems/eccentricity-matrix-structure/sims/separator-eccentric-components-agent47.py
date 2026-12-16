"""Exact separator/orthant eccentric-component algorithm and regression.
Python reference uses lazily instantiated canonical range-tree nodes.
"""
from collections import defaultdict
from itertools import combinations
import random
import networkx as nx

class RangeNode:
    def __init__(self, ids, coords, dim=0):
        self.coords=coords; self.dim=dim
        self.ids=tuple(sorted(ids,key=lambda x:coords[x][dim]))
        self.lo=coords[self.ids[0]][dim]; self.hi=coords[self.ids[-1]][dim]
        self.children=None; self.next=None; self.active=False
    def query(self, bounds):
        lo,hi=bounds[self.dim]
        if self.hi<lo or self.lo>hi:return
        if len(self.ids)==1:
            x=self.ids[0]
            if all(a<=v<=b for v,(a,b) in zip(self.coords[x],bounds)):
                yield self
            return
        if lo<=self.lo and self.hi<=hi:
            if self.dim+1==len(bounds):yield self
            else:
                if self.next is None:self.next=RangeNode(self.ids,self.coords,self.dim+1)
                yield from self.next.query(bounds)
        else:
            if self.children is None:
                m=len(self.ids)//2
                self.children=(RangeNode(self.ids[:m],self.coords,self.dim),RangeNode(self.ids[m:],self.coords,self.dim))
            for ch in self.children:yield from ch.query(bounds)

class ParityUF:
    def __init__(self,vs):
        self.p={x:x for x in vs};self.sz={x:1 for x in vs};self.c={x:0 for x in vs};self.bad={x:False for x in vs};self.forest=[]
    def find(self,x):
        if self.p[x]!=x:
            r,p=self.find(self.p[x]);self.c[x]^=p;self.p[x]=r
        return self.p[x],self.c[x]
    def edge(self,x,y):
        a,p=self.find(x);b,q=self.find(y)
        if a==b:
            if p==q:self.bad[a]=True
            return
        if self.sz[a]<self.sz[b]:a,b=b,a;p,q=q,p
        self.p[b]=a;self.c[b]=p^q^1;self.sz[a]+=self.sz[b];self.bad[a]|=self.bad[b]
        self.forest.append((x,y))
    def partition(self):
        d=defaultdict(set)
        for x in self.p:d[self.find(x)[0]].add(x)
        return {frozenset(s):not self.bad[a] for a,s in d.items()}

def centroid(T,U):
    root=next(iter(U));par={root:None};order=[root]
    for x in order:
        for y in T[x]:
            if y in U and y not in par:par[y]=x;order.append(y)
    sz={x:1 for x in order}
    for x in reversed(order[1:]):sz[par[x]]+=sz[x]
    N=len(U)
    return min(order,key=lambda x:max([N-sz[x]]+[sz[y] for y in T[x] if y in par and par[y]==x]))

def choose(T,U,external):
    c=centroid(T,U)
    if len(external)<2:return c
    a,b=[next(x for x in T[z] if x in U) for z in external]
    route=set(nx.shortest_path(T.subgraph(U),a,b))
    return next(x for x in nx.shortest_path(T.subgraph(U),c,a) if x in route)

def analyze(G,T,bags,audit=False):
    n=len(G); allD=dict(nx.all_pairs_shortest_path_length(G)) if audit else None
    if n==1:return {next(iter(G)):0},{frozenset(G):True},[],set(),[],0
    home={}
    for z,bag in bags.items():
        for x in bag:home[x]=z
    e={x:0 for x in G}; records=[]; pairs=set(); checks=0
    def recurse(U,X,external,Bdist,depth):
        nonlocal checks
        if not X:return
        assert len(external)<=2
        s=choose(T,U,external)
        parts=list(nx.connected_components(T.subgraph(U-{s})))
        group_of_bag={z:i+1 for i,P in enumerate(parts) for z in P}
        S=X & bags[s]
        B=set().union(*(bags[z] for z in external)) if external else set()
        assert not B&X and bags[s]<=X|B
        Q=tuple(sorted(B|S))
        groups={x:0 if x in S else group_of_bag[home[x]] for x in X}
        H=nx.Graph();H.add_nodes_from(X|B)
        for x in X:
            for y in G[x]:
                assert y in X|B
                H.add_edge(x,y,weight=1)
        for a,b in combinations(B,2):H.add_edge(a,b,weight=Bdist[a,b])
        ds={q:nx.single_source_dijkstra_path_length(H,q,weight='weight') for q in Q}
        if audit:
            for q in Q:
                for x in X|B:assert ds[q][x]==allD[q][x]
        if Q:
            coords={x:tuple(ds[q][x] for q in Q)+(groups[x],) for x in X}
            root=RangeNode(X,coords)
            def query(x,t):
                bounds=[(t-ds[q][x],n) for q in Q]
                ranges=[(0,len(parts))] if groups[x]==0 else [(0,groups[x]-1),(groups[x]+1,len(parts))]
                for ab in ranges:
                    if ab[0]<=ab[1]:yield from root.query(bounds+[ab])
            for x in X:
                lo,hi=0,n
                while hi-lo>1:
                    m=(lo+hi)//2
                    if next(query(x,m),None) is not None:lo=m
                    else:hi=m
                e[x]=max(e[x],lo)
                if audit:
                    targets=[y for y in X if groups[x]==0 or groups[y]!=groups[x]]
                    for y in targets:
                        if x!=y:
                            assert (x,y) not in pairs
                            pairs.add((x,y))
                            assert min(ds[q][x]+ds[q][y] for q in Q)==allD[x][y]
                            checks+=1
                    assert lo==max([allD[x][y] for y in targets]+[0])
            records.append((X,Q,groups,len(parts),ds,root))
        elif audit:
            assert all(groups[x]!=0 for x in X) and len(set(groups.values()))<=1
        for i,P in enumerate(parts,1):
            Y={x for x in X if groups[x]==i}
            if not Y:continue
            ext={z for z in external|{s} if any(y in P for y in T[z])}
            B2=set().union(*(bags[z] for z in ext))
            assert B2<=set(Q)
            distances={(a,b):ds[a][b] for a in B2 for b in B2}
            recurse(P,Y,ext,distances,depth+1)
    recurse(set(T),set(G),set(),{},0)
    if audit:assert checks==n*(n-1)
    uf=ParityUF(G); sparse=set(); bicliques=[]
    for X,Q,groups,p,ds,root in records:
        used=defaultdict(list); strict=defaultdict(list)
        strictroot=RangeNode(X,{y:tuple(ds[q][y] for q in Q)+(groups[y],e[y]) for y in X})
        for x in X:
            bounds=[(e[x]-ds[q][x],n) for q in Q]
            ranges=[(0,p)] if groups[x]==0 else [(0,groups[x]-1),(groups[x]+1,p)]
            for ab in ranges:
                if ab[0]>ab[1]:continue
                for node in strictroot.query(bounds+[ab,(e[x]+1,n)]):strict[node].append(x)
                for node in root.query(bounds+[ab]):
                    used[node].append(x)
                    if audit:assert all(y!=x and allD[x][y]==e[x] for y in node.ids)
                    if not node.active:
                        for y in node.ids:
                            uf.edge(x,y);sparse.add(tuple(sorted((x,y))))
                        node.active=True
                    else:
                        uf.edge(x,node.ids[0]);sparse.add(tuple(sorted((x,node.ids[0]))))
        bicliques.extend((tuple(src),node.ids,False) for node,src in used.items())
        bicliques.extend((tuple(src),node.ids,True) for node,src in strict.items())
    return e,uf.partition(),uf.forest,sparse,bicliques,checks

def check(G,T,bags):
    e,part,forest,sparse,bicliques,checks=analyze(G,T,bags,True)
    ds=dict(nx.all_pairs_shortest_path_length(G))
    assert e=={x:max(ds[x].values()) for x in G}
    E=nx.Graph();E.add_nodes_from(G)
    E.add_edges_from((x,y) for x,y in combinations(G,2) if ds[x][y]==min(e[x],e[y]))
    assert part=={frozenset(c):nx.is_bipartite(E.subgraph(c)) for c in nx.connected_components(E)}
    assert all(E.has_edge(x,y) for x,y in forest)
    assert len(forest)==len(G)-len(part)
    H=nx.Graph();H.add_nodes_from(G);H.add_edges_from(sparse)
    assert all(E.has_edge(x,y) for x,y in sparse)
    for x,y in E.edges():
        assert H.has_edge(x,y) or any(set(H[z]) & set(H[y]) for z in H[x])
    seen=[set(),set()];v={x:3*x-7 for x in G};out={x:0 for x in G}
    for src,tgt,strict in bicliques:
        for x in src:
            for y in tgt:
                assert (x,y) not in seen[strict]
                seen[strict].add((x,y))
        if strict:
            z=sum(e[x]*v[x] for x in src)
            for y in tgt:out[y]+=z
        else:
            z=sum(v[y] for y in tgt)
            for x in src:out[x]+=e[x]*z
    assert seen[0]=={(x,y) for x in G for y in G if ds[x][y]==e[x]}
    assert seen[1]=={(x,y) for x,y in seen[0] if e[x]<e[y]}
    assert out=={x:sum(ds[x][y]*v[y] for y in E[x]) for x in G}
    return checks

def make_partial_k_tree(n,k,rng):
    G=nx.complete_graph(k+1);T=nx.Graph();T.add_node(0);bags={0:set(G)}
    for v in range(k+1,n):
        p=rng.choice(list(T));clique=rng.sample(sorted(bags[p]),k)
        G.add_edges_from((v,u) for u in clique)
        z=len(T);T.add_edge(z,p);bags[z]=set(clique+[v])
    edges=list(G.edges());rng.shuffle(edges);F=nx.Graph();F.add_nodes_from(G)
    for a,b in edges:
        if not nx.has_path(F,a,b):F.add_edge(a,b)
    for a,b in edges:
        if rng.random()<0.5:F.add_edge(a,b)
    for _ in range(rng.randrange(8)):
        p=rng.choice(list(T));z=len(T);T.add_edge(p,z);bags[z]=set(rng.sample(sorted(bags[p]),rng.randrange(len(bags[p])+1)))
    return F,T,bags

def main():
    rng=random.Random(471202);total=0;atlas=0;randoms=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        _,T=nx.approximation.treewidth_min_fill_in(G)
        total+=check(G,T,{z:set(z) for z in T});atlas+=1
    for _ in range(250):
        k=rng.randrange(1,5);n=rng.randrange(k+2,35)
        total+=check(*make_partial_k_tree(n,k,rng));randoms+=1
    print(f'{atlas} atlas graphs, {randoms} seeded partial k-trees, {total} unique ordered separated pairs; all distances, eccentricities, partitions, bipartitions, forests, odd 3-spanners and exact matrix-vector products passed')
if __name__=='__main__':main()
