"""Independent exact small-instance checks of the analytic cactus theorem."""
import itertools
from fractions import Fraction as F
import networkx as nx

def eval_index(G):
    n=len(G)
    if n==1:return F(0)
    blocks=list(nx.biconnected_components(G))
    m=G.number_of_edges()
    result=F(0)
    for B in blocks:
        H=G.subgraph(B)
        k=len(B)
        assert k==2 or H.number_of_edges()==k and all(d==2 for v,d in H.degree())
        H0=G.copy();H0.remove_edges_from(H.edges)
        masses={v:sum(G.degree(u) for u in nx.node_connected_component(H0,v)) for v in B}
        assert sum(masses.values())==2*m
        distances=dict(nx.all_pairs_shortest_path_length(H))
        for u,v in itertools.combinations(B,2):
            d=distances[u][v]
            r=F(1) if k==2 else F(d*(k-d),k)
            result+=masses[u]*masses[v]*r
    return result

def chain(n,t,k=None):
    if k is None:k=t//2
    e=n-1-2*t
    word=[3]*k+[1]*e+[3]*(t-k)
    g=nx.Graph();g.add_node(0);u=0;j=1
    for a in word:
        if a==1:g.add_edge(u,j);u=j;j+=1
        else:g.add_edges_from([(u,j),(u,j+1),(j,j+1)]);u=j;j+=2
    assert len(g)==n
    return g

def predicted(n,t,k=None):
    if k is None:k=t//2
    e=n-1-2*t;m=n-1+t
    word=[3]*k+[1]*e+[3]*(t-k)
    s=0;f=F(0)
    for a in word:
        l=F(1) if a==1 else F(2,3)
        f+=l*s*(m-s-a);s+=a
    return e*(2*m-1)+t*(F(16,3)*m-8)+4*f

def random_cut_pair(k):
    def r(i,j):
        i,j=sorted((i,j))
        if j<=2:return F(2,3)
        if i>=2:return F(j-i)
        return F(j-2)+F(2,3)
    for d in range(1,k):
        avg=sum(r(i,(i+d)%k) for i in range(k))/k
        assert avg>F(d*(k-d),k),(k,d,avg)
    p=k-3
    g=chain(k,1,1)
    assert eval_index(g)==F(2,3)*p**3+6*p*p+F(17,3)*p+8

if __name__=='__main__':
    for k in range(4,101):random_cut_pair(k)
    count=0;classes=set()
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<1 or not nx.is_connected(G):continue
        blocks=list(nx.biconnected_components(G))
        if not all(len(B)==2 or G.subgraph(B).number_of_edges()==len(B) and all(d==2 for _,d in G.subgraph(B).degree()) for B in blocks):continue
        t=G.number_of_edges()-n+1; r=eval_index(G); p=predicted(n,t)
        assert r<=p,(n,t,r,p)
        assert eval_index(chain(n,t))==p
        if r==p:assert nx.is_isomorphic(G,chain(n,t)),(n,t,list(G.edges))
        count+=1;classes.add((n,t))
    for n in range(1,46):
        for t in range((n-1)//2+1):
            for k in range(t):
                assert predicted(n,t,k+1)-predicted(n,t,k)==28*(n-1-2*t)*(t-2*k-1)
    print('PASS: %d graph-atlas cacti in %d (n,t) classes; cut averages k=4..100; balanced order difference n<=45.'%(count,len(classes)))
