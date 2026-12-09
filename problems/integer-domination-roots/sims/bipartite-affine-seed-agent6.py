import itertools
import networkx as nx
import sympy as sp
x=sp.Symbol('x')

def poly(G,marks=()):
    V=list(G); idx={v:i for i,v in enumerate(V)}
    nb=[sum(1<<idx[w] for w in set(G[v])|{v}) for v in V]
    need=sum(1<<idx[v] for v in V if v not in marks)
    out=[0]*(len(V)+1); cov=[0]*(1<<len(V))
    for mask in range(1<<len(V)):
        if mask:
            bit=mask&-mask;cov[mask]=cov[mask^bit]|nb[bit.bit_length()-1]
        if cov[mask]&need==need:out[mask.bit_count()]+=1
    return sum(c*x**i for i,c in enumerate(out))

def block(rows,b):
    G=nx.Graph(); A=list(range(len(rows))); B=list(range(len(rows),len(rows)+b));G.add_nodes_from(A+B)
    G.add_edges_from((i,B[j]) for i,r in enumerate(rows) for j in range(b) if r>>j&1)
    return G,A,B

def profiles(G,A,B):
    out=[]
    for C in (A,B):
        d={}
        for k in range(len(C)+1):
            for S in itertools.combinations(C,k):
                j=len(set().union(*(set(G[v]) for v in S)))
                d[k,j]=d.get((k,j),0)+1
        out.append(d)
    return out

def crossjoin(blocks):
    G=nx.Graph(); A=[];B=[]
    for i,(H,U,V) in enumerate(blocks):
        U1=[(i,u) for u in U];V1=[(i,v) for v in V]
        G.add_nodes_from(U1+V1); G.add_edges_from(((i,u),(i,v)) for u,v in H.edges())
        G.add_edges_from(itertools.product(A,V1));G.add_edges_from(itertools.product(U1,B))
        A+=U1; B+=V1
    return G,A,B

pairs=[((1,3,6),(1,6,6),3,x*x*((1+x)**2-2)),((3,13,30),(3,15,28),5,-x*x*(1+x))]
count=0
for u,v,b,delta in pairs:
    for j in range(3):
        H=block(u,b+j); K=block(v,b+j)
        assert profiles(*H)==profiles(*K)
        assert sp.expand(poly(K[0])-poly(H[0])-delta*x**j)==0
        for marks in (1,2):
            others=[block((0,),1),block((0,),1),block((0,),1),block((0,)*(marks+1),0)]
            G,A,B=crossjoin([H]+others);J,AA,BB=crossjoin([K]+others)
            M=A[-(marks+1):-1];N=AA[-(marks+1):-1]
            assert profiles(G,A,B)==profiles(J,AA,BB)
            assert nx.diameter(G)<=3 and nx.diameter(J)<=3
            assert nx.is_connected(G) and nx.is_connected(J)
            for p,q in [(poly(G),poly(J)),(poly(G,M),poly(J,N)),(poly(G.subgraph(set(G)-set(M))),poly(J.subgraph(set(J)-set(N))))]:
                assert sp.expand(q-p-delta*x**j)==0
            assert sp.expand(poly(G,M)-poly(G)-x**(len(A)-marks)*((1+x)**marks-x**marks))==0
            count+=1
print('Profile-identical block switches, cross-joins, marked/deleted triples:',count)
count=0
for H in [nx.path_graph(2),nx.path_graph(3),nx.cycle_graph(4),nx.star_graph(3)]:
    for marks in [set(),{0},{0,1}]:
        G=H.copy();n=len(H);q=2
        for v in H:
            center=(v,'c'); leaves=[(v,'l',i) for i in range(q)]
            G.add_edge(v,center);G.add_edges_from((center,w) for w in leaves)
        actual=poly(G,marks);w=1+x*((1+x)/x)**q
        expr=0
        for k in range(n+1):
            for S in itertools.combinations(H,k):
                covered=set(S).union(*(set(H[v]) for v in S))
                U=len(set(H)-covered-marks)
                expr+=x**k*w**(n-U)*(w-1)**U
        assert sp.cancel(actual-x**(q*n)*expr)==0
        assert actual.subs(x,-1)==poly(H,marks).subs(x,-1)
        count+=1
print('Exact star-decoration identities:',count)
G=nx.path_graph(4);A,B=nx.bipartite.sets(G);ports=[0,3]
for v in ports:
    for j in range(2):G.add_edge(v,(v,j))
J=G.copy();J.add_edge(0,3)
for M in [set(),{1},{1,3}]:assert poly(G,M)==poly(J,M)
print('Safe-support completion identities: 3')
