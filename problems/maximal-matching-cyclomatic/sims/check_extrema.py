from fractions import Fraction
from collections import Counter
import random
import networkx as nx

def maximal_matchings(G):
    n=len(G); assert set(G)==set(range(n))
    a=[sum(1<<j for j in G[i]) for i in range(n)]
    def rec(U,Z,M):
        if not U:
            yield M; return
        x=(U&-U).bit_length()-1
        W=U^(1<<x)
        if not (a[x]&Z):
            yield from rec(W,Z|(1<<x),M)
        C=a[x]&W
        while C:
            b=C&-C; C^=b; y=b.bit_length()-1
            yield from rec(W^b,Z,M+((x,y),))
    yield from rec((1<<n)-1,0,())

def check(G):
    G=nx.convert_node_labels_to_integers(G)
    n=len(G); c=G.number_of_edges()-n+1; r=n//2
    counts=Counter(map(len,maximal_matchings(G)))
    avg=Fraction(sum(k*v for k,v in counts.items()),sum(counts.values()))
    if n%2==0 and r>c:
        bound=r-1+Fraction(1,r-c)
        assert avg<=bound, (list(G.edges()),avg,bound)
        bridges=list(nx.bridges(G)); H=G.copy(); H.remove_edges_from(bridges)
        cycles=[set(K) for K in nx.connected_components(H) if len(K)>1]
        ok=len(cycles)==c and all(len(K)==4 and H.subgraph(K).number_of_edges()==4 and all(H.degree(v)==2 for v in K) for K in cycles)
        if ok:
            used=set().union(*cycles) if cycles else set()
            R=G.subgraph(set(G)-used)
            if len(R)%2: ok=False
            else:
                for P in maximal_matchings(nx.convert_node_labels_to_integers(R)):
                    if 2*len(P)!=len(R): continue
                    nodes=list(R); matching={frozenset((nodes[a],nodes[b])) for a,b in P}
                    other=[set(e) for e in bridges if frozenset(e) not in matching]
                    if not other or set.intersection(*other): break
                else: ok=False
        assert (avg==bound)==ok, (list(G.edges()),avg,bound,ok)
    if c>=2 and n>=c+2:
        bound=2-Fraction(1,1+c*(n-3))
        assert avg>=bound
        book=nx.Graph();book.add_nodes_from(range(n));book.add_edges_from((0,j) for j in range(1,n));book.add_edges_from((1,j) for j in range(2,c+2))
        assert (avg==bound)==nx.is_isomorphic(G,book)
    return avg

if __name__=='__main__':
    count=0
    for G in nx.graph_atlas_g():
        if len(G) and nx.is_connected(G): check(G);count+=1
    print('atlas connected:',count)
    rng=random.Random(243104)
    for i in range(1500):
        n=rng.randrange(4,17); G=nx.random_labeled_tree(n,seed=rng.randrange(2**32)); C=list(nx.non_edges(G)); c=rng.randrange(min(7,len(C))+1); G.add_edges_from(rng.sample(C,c));check(G)
    print('random sparse:',1500)
    for c in range(1,7):
        for p in range(4):
            G=nx.disjoint_union_all([nx.cycle_graph(4)]*c+[nx.path_graph(2)]*p)
            starts=[4*i for i in range(c)]+[4*c+2*i for i in range(p)]
            for center in [0]+([4*c] if p else []):
                H=G.copy();H.add_edges_from((center,x) for x in starts if x!=center)
                r=len(H)//2
                assert check(H)==r-1+Fraction(1,r-c)
    print('structured equality: 42')
