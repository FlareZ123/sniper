import networkx as nx
from fractions import Fraction as F
from itertools import combinations
import random

def inverse(M):
    n=len(M); T=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        a=next(j for j in range(i,n) if T[j][i]); T[i],T[a]=T[a],T[i]
        v=T[i][i]; T[i]=[x/v for x in T[i]]
        for j in range(n):
            if j!=i and T[j][i]:
                v=T[j][i];T[j]=[x-v*y for x,y in zip(T[j],T[i])]
    return [r[n:] for r in T]
def values(G):
    G=nx.convert_node_labels_to_integers(G);n=len(G);q=2*G.number_of_edges();d=[G.degree(i) for i in range(n)];
    M=[[d[i] if i==j else -int(G.has_edge(i,j)) for j in range(n-1)] for i in range(n-1)];
    H=inverse(M);H=[r+[F(0)] for r in H]+[[F(0)]*n]
    mu=[sum(H[i][j]*d[j] for j in range(n))/q for i in range(n)];c=sum(mu[i]*d[i] for i in range(n))/q
    FF=[H[i][i]-2*mu[i]+c for i in range(n)]
    for x,y in combinations(range(n),2):
        p=[H[i][x]-H[i][y] for i in range(n)];avg=sum(a*b for a,b in zip(p,d))/q
        V=sum(di*(pi-avg)**2 for di,pi in zip(d,p));yield x,y,FF[x]+FF[y]-V

def Lvalue(n,a):
    b=n-a;q=a*(a-1)+2*b
    B=b-F(2*b*b,q)+F(b*(4*b*b-1),3*q*q)
    return 2*B+F(2*(a-1)**3,q*q)-2+F(3,q)

def check(G):
    n=len(G);bound=max(Lvalue(n,a) for a in range(1,n))
    vals=list(values(G));assert max(v for _,_,v in vals)<=bound,(G.edges(),vals,bound)
    for x,y,D in vals:
        if not G.has_edge(x,y):
            path=nx.shortest_path(G,x,y);ds={(i,j):z for i,j,z in vals};
            for i,j in zip(path,path[1:]):assert D<ds[tuple(sorted((i,j)))],(G.edges(),x,y,i,j)
    return len(vals)

rng=random.Random(82); cases=pairs=0
for G in nx.graph_atlas_g():
    if len(G)<2 or not nx.is_connected(G):continue
    if any(G.subgraph(B).number_of_edges()!=len(B)*(len(B)-1)//2 for B in nx.biconnected_components(G)):continue
    cases+=1;pairs+=check(G)
for _ in range(200):
    G=nx.Graph();G.add_node(0)
    for _ in range(rng.randint(1,6)):
        k=rng.randint(2,5);a=rng.randrange(len(G));B=[a]+list(range(len(G),len(G)+k-1));G.add_edges_from(combinations(B,2))
    cases+=1;pairs+=check(G)
print('PASS',cases,'block graphs,',pairs,'pairs')
