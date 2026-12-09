"""Exact finite certificate for Agent50 cographic obstructions.
Requires networkx (unlabeled trees, graph connectivity); no solver or floats."""
import itertools as it
import networkx as nx

def basis(vs):
    p={}; B=[]
    for v in vs:
        x=v
        while x:
            j=x.bit_length()-1
            if j in p: x^=p[j]
            else: p[j]=x; B.append(v); break
    return B

def coords(v,B):
    d={0:0}
    for i,b in enumerate(B):
        d.update({x^b:y^(1<<i) for x,y in list(d.items())})
    return d[v]

def peripheral(H,es):
    ed={frozenset(e):i for i,e in enumerate(es)}
    vs=[]
    for k in range(3,len(H)-1):
        for S in it.combinations(H,k):
            J=H.subgraph(S)
            if nx.is_connected(J) and all(d==2 for _,d in J.degree()) and nx.is_connected(H.subgraph(set(H)-set(S))):
                vs.append(sum(1<<ed[frozenset(e)] for e in J.edges()))
    return vs

def canon(A):
    return min(tuple(sorted(x^a for x in A)) for a in A)

def atomsets(vs):
    B=basis(vs); r=len(B)
    cs=[coords(v,B) for v in vs if v not in B]
    sets=[[i for i in range(r) if c>>i&1] for c in cs]
    inc=[[j for j,s in enumerate(sets) if i in s] for i in range(r)]
    order=sorted(range(r),key=lambda i:-len(inc[i]))
    for T in nx.nonisomorphic_trees(r+1):
        E=list(T.edges())
        edgeix={frozenset(e):i for i,e in enumerate(E)}
        valid=set()
        for v,d in nx.all_pairs_shortest_path(T):
            for u,ps in d.items():
                if u>v:
                    valid.add(sum(1<<edgeix[frozenset(e)] for e in zip(ps,ps[1:])))
        masks=[0]*len(cs); counts=[len(s) for s in sets]; perm=[-1]*r
        def rec(k,used):
            if k==r:
                for i,e in enumerate(perm): T.edges[E[e]]['v']=B[i]
                sig={0:0}
                for u,v in nx.bfs_edges(T,0): sig[v]=sig[u]^T.edges[u,v]['v']
                yield canon(list(sig.values())); return
            i=order[k]
            for e in range(r):
                if used>>e&1: continue
                ok=True
                for j in inc[i]:
                    masks[j]|=1<<e; counts[j]-=1
                    if counts[j]==0 and masks[j] not in valid: ok=False
                perm[i]=e
                if ok: yield from rec(k+1,used|1<<e)
                for j in inc[i]: masks[j]^=1<<e; counts[j]+=1
        yield from rec(0,0)

def mst(A,w):
    edges=[]
    for i,j in it.combinations(range(len(A)),2):
        edges.append((sum(x for k,x in enumerate(w) if (A[i]^A[j])>>k&1),i,j))
    p=list(range(len(A))); cost=0
    def find(i):
        while p[i]!=i: i=p[i]
        return i
    for z,i,j in sorted(edges):
        i,j=find(i),find(j)
        if i!=j: p[i]=j; cost+=z
    return cost

W1=[0,0,1,0,0,1,0,0,1,2]
W2=[0,1,0,0,1,0,0,1,0,1,2]
W3=[0,1,0,0,1,0,0,1,0,1,2,1]
W4=[0,1,0,0,1,0,0,0,0,1,2,1]
W5=[0,0,0,0,0,0,0,0,0,1,1,1]
CERT={
1:[((0,45,325,515,565,901),W1,1)],
2:[((0,27,195,515,1029,1075,1411),W2,2),
   ((0,27,515,1029,1075,1411,1859),W2,6)],
3:[((0,27,195,515,1029,1075,1411,3075),W3,3),
   ((0,27,195,515,1029,1075,2371,3075),W3,18),
   ((0,27,515,1029,1075,1859,3075,3779),W4,18),
   ((0,27,515,1029,1075,2947,3075,3779),W4,9),
   ((0,27,515,1029,1411,1859,2091,3075),W3,18),
   ((0,27,515,1029,1859,2091,3075,3779),W5,36),
   ((0,515,1029,1565,2245,2565,3461,3629),W5,6)]}
for (a,b),expected in zip([(0,0),(0,1),(0,2),(0,3),(1,1),(1,2),(2,2)],[0,1,8,108,0,0,0]):
    H=nx.complete_bipartite_graph(3,3)
    H.add_edges_from(list(it.combinations(range(3),2))[:a])
    H.add_edges_from(list(it.combinations(range(3,6),2))[:b])
    es=list(H.edges())
    vs=peripheral(H,es)
    assert len(basis(vs))==len(es)-len(H)+1
    sols=set(atomsets(vs))
    assert len(sols)==expected,((a,b),len(sols))
    print((a,b),'atom sets',len(sols),flush=True)
    if a or not b: continue
    assert es==[(u,v) for u in range(3) for v in range(3,6)]+list(it.combinations(range(3,6),2))[:b]
    edgeix={frozenset(e):i for i,e in enumerate(es)}
    perms=[[edgeix[frozenset((p[u],p[v]))] for u,v in es] for p in nx.algorithms.isomorphism.GraphMatcher(H,H).isomorphisms_iter()]
    for A,w,n in CERT[b]:
        orbit={canon([sum(1<<p[i] for i in range(len(es)) if x>>i&1) for x in A]) for p in perms}
        assert len(orbit)==n and orbit<=sols
        sols-=orbit
        assert all(x>=0 for x in w) and sum(w)>0
        z=mst(A,w)
        assert z>=2*sum(w),(A,w,z)
        print('  orbit',n,'MST',z,'>=',2*sum(w))
    assert not sols
print('ALL EXACT CHECKS PASS')
