"""Check ordinary and reduced Sombor minima using exact radical sums."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"hafi-ahmad-farooq-dense-cactus-eso"/"sims"))
from cert import sqrt,Rad
from census import cactus_census
import networkx as nx

def bound(n,k,shift):
    E=2*k-2; M=(k+1)//2+1
    from fractions import Fraction
    c=sqrt(2)*Fraction(1,2)
    h=sqrt((3-shift)**2+(2-shift)**2)-c*(5-2*shift)
    return c*((4-2*shift)*n+(5-shift)*E)+2*h*M

def criterion(G,k):
    if any(d not in (2,3) for _,d in G.degree()):return False
    cyc=[c for c in nx.biconnected_components(G) if len(c)>=3]
    a=0
    for C in cyc:
        h=sum(G.degree[v]==3 for v in C)
        if h==len(C):a+=1
        elif sum(G.degree[u]!=G.degree[v] for u,v in G.subgraph(C).edges())!=2:return False
    return a==(k-2)//2 and all(G.degree[u]==G.degree[v] for u,v in nx.bridges(G))

def score(G,shift):
    return sum(sqrt((G.degree[u]-shift)**2+(G.degree[v]-shift)**2) for u,v in G.edges())

def make(n,k,quad=False):
    if quad:
        assert k==5 and n>=16
        T=nx.star_graph(4)
    else:
        T=nx.path_graph(2)
        for j in range((k-2)//2):
            v=next(v for v in T if T.degree[v]==1)
            m=len(T);T.add_edges_from([(v,m),(v,m+1)])
        if k%2:
            u,v=next(iter(T.edges()));m=len(T);T.remove_edge(u,v);T.add_edges_from([(u,m),(m,v)])
    leaf=next(v for v in T if T.degree[v]==1)
    G=nx.Graph();offset=0;slots={}
    for v in T:
        sz=(4 if quad and v==0 else 3)+(n-3*k-int(quad) if v==leaf else 0)
        vertices=list(range(offset,offset+sz));offset+=sz
        nx.add_cycle(G,vertices)
        for i,w in enumerate(T[v]):slots[v,w]=vertices[i]
    for u,v in T.edges():G.add_edge(slots[u,v],slots[v,u])
    assert len(G)==n
    return G

if __name__=='__main__':
    total=cases=ties=0
    for n,graphs in cactus_census(int(sys.argv[1]) if len(sys.argv)>1 else 12):
        local=0;found=set()
        for G in graphs:
            k=G.number_of_edges()-n+1
            if k<2 or n<3*k:continue
            eq=criterion(G,k)
            for shift in (0,1):
                b=bound(n,k,shift);z=score(G,shift)
                assert not z<b,(n,k,shift,z,b)
                assert (z==b)==eq,(n,k,shift,z,b,eq)
            total+=1;local+=1
            if eq:ties+=1;found.add(k)
        assert found==set(range(2,n//3+1)),(n,found)
        cases+=len(found)
        print(n,len(graphs),local,total,cases,ties,flush=True)
    examples=0
    for k in range(2,31):
        for n in range(3*k,3*k+6):
            G=make(n,k)
            assert criterion(G,k)
            assert all(score(G,h)==bound(n,k,h) for h in (0,1))
            examples+=1
    G=make(16,5,True)
    assert criterion(G,5) and all(score(G,h)==bound(16,5,h) for h in (0,1))
    print('PASS',total,'cacti,',2*total,'exact index checks;',cases,'classes,',ties,'extremal graphs;',examples,'constructed witnesses + quadrilateral witness')
