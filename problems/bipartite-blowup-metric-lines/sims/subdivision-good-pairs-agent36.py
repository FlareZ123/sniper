import itertools as it
import random
import networkx as nx
from collections import Counter, defaultdict

def check(K,stats):
    n=len(K); edges=list(K.edges()); m=len(edges)
    H=nx.Graph(); H.add_nodes_from(range(n+m))
    e2t={frozenset(e):n+i for i,e in enumerate(edges)}
    for i,(a,b) in enumerate(edges):H.add_edges_from(((a,n+i),(b,n+i)))
    ds=dict(nx.all_pairs_shortest_path_length(H)); bridges={frozenset(e) for e in nx.bridges(K)}
    T=[n+i for i,e in enumerate(edges) if frozenset(e) not in bridges]
    def sink(x,y):return all(ds[r][y]==ds[x][y]-1 for r in H[x])
    def line(x,y):
        d=ds[x][y];return frozenset(z for z in H if ds[x][z]+ds[y][z]==d or abs(ds[x][z]-ds[y][z])==d)
    groups=defaultdict(list);good=set()
    for x,y in it.combinations(T,2):
        if ds[x][y]==4 and sink(x,y)==sink(y,x):
            good.add(frozenset((x,y))); groups[line(x,y)].append((x,y))
    for L, pairs in groups.items():
        assert len(pairs)<=5,(K.edges(),L,pairs)
        assert len(set(it.chain.from_iterable(pairs)))==2*len(pairs)
        for (x,y),(z,w) in it.combinations(pairs,2):
            assert (ds[x][z]==ds[y][z]==2 or ds[x][w]==ds[y][w]==2)
    # All simple length-three paths in bridge-free graph. Same C/C or X/Y as in proof.
    P=K.copy();P.remove_edges_from([tuple(b) for b in bridges]); counts=Counter()
    for b,c in P.edges():
        C=set(P[b])&set(P[c]);X=set(P[b])-C-{c};Y=set(P[c])-C-{b}
        local=0
        for a,d in it.chain(it.permutations(C,2),it.product(X,Y)):
            pair=frozenset((e2t[frozenset((a,b))],e2t[frozenset((c,d))]));assert pair in good
            counts[pair]+=1;local+=1
        assert local==len(C)*(len(C)-1)+len(X)*len(Y)
    assert max(counts.values(),default=0)<=4
    stats['graphs']+=1;stats['good_pairs']+=len(good);stats['lines']+=len(groups);stats['path_witnesses']+=sum(counts.values());stats['max_multiplicity']=max(stats['max_multiplicity'],max(map(len,groups.values()),default=0))
    if n and m>=32*n:
        assert len(groups)*2560*n*n>=m*m*m
        stats['dense_bound']+=1

rng=random.Random(20261201);stats=Counter()
for K in nx.graph_atlas_g():
    if len(K)>=2 and nx.is_connected(K):check(K,stats)
for i in range(100):
    n=rng.randrange(8,19); p=rng.choice([.12,.2,.3,.5,.75,.9]);K=nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32))
    if nx.is_connected(K):check(K,stats)
# Check the high-density algebra separately, without O(m^3) distance-line masks.
from fractions import Fraction
for s in range(2,200):
  for m in range(32*s,min(s*(s-1)//2,32*s+20)+1):
    d=Fraction(m,4*s);assert (d-1)*(d-3)/2 >= d*d/4
    stats['dense_arithmetic']+=1
print(dict(stats))
