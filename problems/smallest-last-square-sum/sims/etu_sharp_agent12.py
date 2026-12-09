from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
import networkx as nx
import random

def f(x):
    if x<=1:return x
    if x<=Q(3,2):return 1+Q(11,4)*(x-1)
    if x<=Q(15,8):return 3*x-Q(17,8)
    j=int(2*x+Q(1,2))
    return j*x-Q(j*j,4)

def R(x):
    return sum(Q(3,2*(j+1))*max(0,min(Q(1,4),x-Q(j,2)+Q(1,4))) for j in range(5,int(2*x)+2))

def cactus(G):
    return all(len(B)==2 or G.subgraph(B).number_of_edges()==len(B) and all(d==2 for _,d in G.subgraph(B).degree()) for B in nx.biconnected_components(G))

def special(G):
    return len(G) in (5,6) and G.number_of_edges()==len(G)+1 and cactus(G) and sum(1 for v,d in G.degree() if d==2)==4

def terminal(G):
    n=len(G);ds=set(dict(G.degree()).values());d=min(ds)
    if ds=={2} or special(G):return True
    if len(ds)>1:return False
    if d==3 and n==6:return True
    if d==4 and n<=15:return True
    if d>=3 and n==2*d:return True
    if d>=5 and n in (2*d+2,2*d+3):return True
    return False

def check(G):
    G=nx.convert_node_labels_to_integers(G);n=len(G);full=(1<<n)-1
    rows=[sum(1<<j for j in G[i]) for i in range(n)]
    def verts(S):
        while S:
            b=S&-S;yield b.bit_length()-1;S^=b
    @lru_cache(None)
    def edges(S):return sum((rows[i]&S).bit_count() for i in verts(S))//2
    @lru_cache(None)
    def loads(S):
        if not S:return (Q(0),)*n
        best=Q(n+1);W=0;T=S
        while T:
            l=Q(edges(S)-edges(S^T),T.bit_count())
            if l<best:best=l;W=T
            elif l==best:W|=T
            T=(T-1)&S
        l=list(loads(S^W))
        for i in verts(W):l[i]=best
        return tuple(l)
    @lru_cache(None)
    def psi(S):
        H=G.subgraph(list(verts(S)))
        C=sum(cactus(H.subgraph(K)) and not special(H.subgraph(K)) for K in nx.connected_components(H))
        return sum(f(l) for l in loads(S))+Q(3*C,4)
    @lru_cache(None)
    def exact(S):
        if not S:return 0,0
        ds={v:(rows[v]&S).bit_count() for v in verts(S)};d=min(ds.values())
        return min(j*j+exact(S^(1<<v))[0] for v,j in ds.items()),d*d+max(exact(S^(1<<v))[1] for v,j in ds.items() if j==d)
    O,D=exact(full);assert 3*D<=4*O,(n,list(G.edges()),O,D)
    checks=[0,0,0,0,0]
    for S in range(1,full+1):
        H=G.subgraph(list(verts(S)));ds=dict(H.degree());d=min(ds.values())
        if d<2 or not nx.is_connected(H):continue
        if terminal(H):checks[4]+=1;continue
        def test(T,cost,k):
            reserve=sum(R(loads(S)[i])-R(loads(T)[i]) for i in verts(T))
            assert psi(S)-psi(T)-reserve>=Q(3*cost,4),(list(H.edges()),list(verts(S^T)),cost,psi(S)-psi(T)-reserve,loads(S),loads(T))
            checks[k]+=1
        for v in ds:
            if ds[v]!=d:continue
            T=S^(1<<v)
            if d==2:
                c=4
                while T:
                    u=next((u for u in verts(T) if (rows[u]&T).bit_count()<=1),None)
                    if u is None:break
                    c+=(rows[u]&T).bit_count()**2;T^=1<<u
                test(T,c,0);continue
            ws=[w for w in verts(rows[v]&T) if ds[w]==d]
            if not ws:test(T,d*d,1);continue
            for w in ws:
                U=T^(1<<w);cs=[u for u in verts(rows[v]&rows[w]&U) if ds[u]==d]
                assert len(cs)<=1
                if cs:test(U^(1<<cs[0]),d*d+(d-1)**2+(d-2)**2,3)
                else:test(U,d*d+(d-1)**2,2)
    return checks

def four_table():
    out=[]
    for n in range(8,16):
        for k in (2,3):
            best=-1
            for s,a,b,c,e,z in product(range(n+1),repeat=6):
                if z==0 or 3*s+4*a+3*c>n-k-6:continue
                if k+s+2*a+2*b+3*c+3*e+3*z+max(0,b+e-z)>n:continue
                best=max(best,1+s+a+b+c+e+z)
            if best>=0:
                D=4*n+2*best+6
                assert Q(3*D,4)-4*n<=1
                out.append((n,k,best,D))
    return out

if __name__=='__main__':
    print('four_table',four_table(),flush=True)
    def etu(G):return all(len(set(G[u])&set(G[v]))<=1 for u,v in G.edges())
    graphs=[G for G in nx.graph_atlas_g() if len(G)>0 and etu(G)]
    rng=random.Random(121218)
    for _ in range(180):
        n=rng.randint(7,10);G=nx.gnp_random_graph(n,rng.uniform(.15,.55),seed=rng.randrange(1<<32))
        while not etu(G):
            es=[(u,v)for u,v in G.edges()if len(set(G[u])&set(G[v]))>1]
            G.remove_edge(*rng.choice(es))
        graphs.append(G)
    # Triangle replacement of K4: incidence vertices and matching across original edges.
    K=nx.complete_graph(4)
    G=nx.Graph()
    for v in K:
        ns=list(K[v])
        for i in range(3):
            for j in range(i+1,3):G.add_edge((v,ns[i]),(v,ns[j]))
    for u,v in K.edges():G.add_edge((u,v),(v,u))
    graphs.append(G)
    G=nx.line_graph(nx.cubical_graph())
    u,v=next((u,v)for u in G for v in G if nx.shortest_path_length(G,u,v)>=3)
    G.add_edge(u,v)
    assert etu(G)
    graphs.append(G)
    totals=[0]*5
    for G in graphs:
        t=check(G);totals=[x+y for x,y in zip(totals,t)]
    print('graphs',len(graphs),'checks',totals,'PASS')
