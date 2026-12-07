import random
from fractions import Fraction
from itertools import product,combinations
import networkx as nx
from signed_cut85 import null_basis,rank2,cut_data,actual_mixed_rank,literal

def solve(rows,rhs,n):
    rows=[r|(((rhs>>i)&1)<<n) for i,r in enumerate(rows)]
    piv=[]
    for c in range(n):
        idx=next((i for i in range(len(piv),len(rows)) if rows[i]>>c&1),None)
        if idx is None:continue
        j=len(piv);rows[j],rows[idx]=rows[idx],rows[j]
        for i in range(len(rows)):
            if i!=j and rows[i]>>c&1: rows[i]^=rows[j]
        piv.append(c)
    if any((r&((1<<n)-1))==0 and r>>n&1 for r in rows):return None
    return sum(((rows[j]>>n)&1)<<p for j,p in enumerate(piv))

def parity(x):return x.bit_count()%2

def all_span(basis):
    xs=[0]
    for b in basis: xs += [x^b for x in xs]
    return xs

def averaged_data(G,S,p,O):
    S=set(S)
    assert all(len(S&J)%2==0 for J in O)
    assert all(len(J)%2==0 for J in O)
    R,z,data=cut_data(G,S,p)
    if data is None: return None,'odd-cycle',0
    D,P,f,P0,C,m,n=data
    comps=list(nx.connected_components(G.subgraph(S)))+list(nx.connected_components(G.subgraph(set(G)-S)))
    U={v for v,a in nx.bipartite.color(G.subgraph(S)).items() if a==1}
    q=len(O)
    Mt=[sum((len(I&J)%2)<<i for i,I in enumerate(comps)) for J in O]
    eta=sum(((len(S&J)//2+sum((G.degree(u)//2+p[u])%2 for u in S&J)+len(U&J))%2)<<j for j,J in enumerate(O))
    a0=solve(Mt,eta,n)
    if a0 is None:return None,'orientation-kernel',0
    def Dt(a):
        v=0
        for i,d in enumerate(D):
            if a>>i&1:v^=d
        return v
    ff=f^Dt(a0);CC=C^parity(a0&P)
    M=[sum(((r>>i)&1)<<j for j,r in enumerate(Mt)) for i in range(n)]
    L=[sum(parity(x&y)<<j for j,y in enumerate(D)) for x in D]
    B=[l|(r<<n) for l,r in zip(L,M)]+Mt
    R1=m-2*n+2+rank2(B,n+q)
    assert R1>=R and R1%2==0
    for a_b in null_basis(B,n+q):
        a=a_b&((1<<n)-1);b=Dt(a)
        assert b.bit_count()%2==0
        delta=(b.bit_count()//2+parity(a&P)+parity(b&ff))%2
        if delta:return None,'averaged-bicycle',R1
    # enumerate actual affine cut points once, without orientation multiplicity
    constraints=null_basis(Mt,n)
    rows=[Dt(a) for a in constraints]
    rhs=sum(parity(a&P)<<i for i,a in enumerate(constraints))
    base=solve(rows,rhs,m)
    assert base is not None
    return (base,null_basis(rows,m),ff,P0,CC),'nonzero',R1

def calc(data):
    if data is None:return Fraction(0)
    base,basis,f,P,C=data
    result=sum((-1)**((C+((base^x).bit_count()-P)//2+parity((base^x)&f))%2) for x in all_span(basis))
    return Fraction(result,1<<len(basis))

def literal_avg(G,S,p,O):
    Jm=[sum(1<<v for v in J) for J in O]
    allowed={sum(p[v]<<v for v in G)^x for x in all_span(Jm)}
    E=list(G.edges);value=0;count=0
    for x in range(1<<len(E)):
        r=[0]*len(G)
        for i,(u,v) in enumerate(E):
            if x>>i&1:r[u]+=1;r[v]+=1
        if sum((a%2)<<v for v,a in enumerate(r)) not in allowed:continue
        count+=1
        value+=(-1)**(sum((G.degree(v)+2*r[v])//4 for v in S)%2)
    assert count==1<<(len(E)-len(G)+1+len(O))
    return Fraction(value,count)

def check():
    rng=random.Random(851209);stats={};total=0
    for G in nx.graph_atlas_g():
        if not 2<=len(G)<=6 or not nx.is_connected(G) or G.number_of_edges()>11:continue
        H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,v) for u,v in G.edges if G.degree(u)%2==G.degree(v)%2)
        O0=[C for C in nx.connected_components(H) if len(C)%2==0]
        for _ in range(5):
            O=[J for J in O0 if rng.randrange(2)]
            S=set()
            for u,v in H.edges:
                if rng.randrange(2):S.symmetric_difference_update([u,v])
            p={v:rng.randrange(2) for v in G};p[0]^=sum(p.values())%2
            data,why,R=averaged_data(G,S,p,O)
            actual=literal_avg(G,S,p,O)
            assert actual==calc(data),(G.edges,S,p,O,why,actual)
            assert (data is None)==(actual==0)
            assert not actual or abs(actual)==Fraction(1,1<<(R//2))
            stats[why]=stats.get(why,0)+1;total+=1
    print('PASS averaged character checks',total,stats)

def example():
    G=nx.Graph([(0,7),(0,9),(0,10),(1,2),(1,9),(1,13),(2,8),(3,6),(3,13),(4,5),(4,10),(4,13),(5,11),(6,8),(6,10),(6,12),(6,13),(7,8),(7,9),(7,12),(8,10),(10,11)])
    H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,v) for u,v in G.edges if G.degree(u)%2==G.degree(v)%2)
    O=list(nx.connected_components(H));c=nx.bipartite.color(H);v=10;N=list(H[v])
    assert all(len(J)%2==0 for J in O) and sum(c.values())%2==0 and sum(d//2 for _,d in G.degree)%2==1
    p={u:(c[u]+G.degree(u)//2+(u==v))%2 for u in G}
    from signed_cut85 import bordered_rank
    old=new=Fraction(0);terms=[]
    for t in range(1,len(N)+1):
        for T in combinations(N,t):
            S=set(T)|({v} if t%2 else set())
            d,why,R=averaged_data(G,S,p,O);R=bordered_rank(G,S,O)
            w=Fraction(1,1<<(R//2));old+=w
            if d is not None:new+=w
            terms.append((T,why,R))
    assert old==Fraction(3,2) and new==Fraction(7,8) and any(x[1]=='orientation-kernel' for x in terms)
    print('PASS strict orientation support example',old,new,terms)

if __name__=='__main__':check();example()
