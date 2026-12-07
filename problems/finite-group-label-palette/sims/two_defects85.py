import itertools as it
import random
from fractions import Fraction
import networkx as nx
from signed_cut85 import rank2,null_basis
from averaged_support85 import parity,all_span,averaged_data,calc

def space_basis(G,O):
    E=list(G.edges);m=len(E);q=len(O)
    D=[sum(1<<i for i,e in enumerate(E) if u in e) for u in G]
    equations=[d|sum((u in J)<<(m+j) for j,J in enumerate(O)) for u,d in zip(G,D)]
    return [v&((1<<m)-1) for v in null_basis(equations,m+q)]

def polar_rows(G,S,basis):
    E=list(G.edges);k=len(basis)
    cut=sum(1<<i for i,(u,v) in enumerate(E) if (u in S)!=(v in S))
    # S intersects each orientation set evenly, so extra vertex-incidence polar term cancels.
    return [sum(parity(x&y&cut)<<j for j,y in enumerate(basis)) for x in basis]

def restrict_nonzero(rows,subbasis):
    def apply(x):
        return sum(parity(r&x)<<i for i,r in enumerate(rows))
    return any(parity(apply(x)&y) for x in subbasis for y in subbasis)

def check_flat_condition(B):
    d=len(B[0]);ranks=[rank2(b,d) for b in B]
    if min(ranks)<2:return False,ranks
    for i,b in enumerate(B):
        if ranks[i]==2 and not restrict_nonzero(B[(i+1)%3],null_basis(b,d)):
            return False,ranks
    return True,ranks

def quadratic_checks():
    # Exhaustive all Boolean quadratics in dimension <=3: exact forbidden target,
    # rank-two flat and restriction characterization.
    checks=forbidden=flat=0
    for d in range(1,4):
        masks=[0]+[1<<i for i in range(d)]+[(1<<i)|(1<<j) for i in range(d) for j in range(i+1,d)]
        monom=[sum((x&mask==mask)<<x for x in range(1<<d)) for mask in masks]
        tables=all_span(monom)
        full=(1<<(1<<d))-1
        for f,g in it.product(tables,repeat=2):
            hs=[f,g,full^f^g];no=(f&g)==0
            zero=any(h==0 for h in hs)
            small=any(h.bit_count()*4==1<<d and (h&hs[(i+1)%3])==0 for i,h in enumerate(hs))
            assert no==(zero or small)
            if no:
                forbidden+=1;flat+=not zero
            checks+=1
    print('PASS two-quadratic exact obstruction',checks,'forbidden',forbidden,'nontrivial-flat',flat)

def example():
    G0=nx.Graph([(0,1),(0,3),(0,6),(1,5),(1,7),(2,4),(2,6),(3,4),(3,5),(3,7),(6,7)])
    for pairs in range(6):
        G=G0.copy()
        for i in range(2*pairs):
            a,b=8+2*i,9+2*i;G.add_edges_from([(0,a),(a,b),(b,0)])
        H=nx.Graph();H.add_nodes_from(G);H.add_edges_from((u,v) for u,v in G.edges if G.degree(u)%2==G.degree(v)%2)
        O=list(nx.connected_components(H));c=nx.bipartite.color(H);v=0;N=list(H[v])
        assert len(N)==2 and all(len(J)%2==0 for J in O) and sum(c.values())%2==0 and sum(d//2 for _,d in G.degree)%2==1
        p={u:(c[u]+G.degree(u)//2+(u==v))%2 for u in G}
        basis=space_basis(G,O);S=[{v,N[0]},{v,N[1]},set(N)]
        B=[polar_rows(G,s,basis) for s in S];good,ranks=check_flat_condition(B)
        assert good and ranks==[2,2,4]
        if pairs==0:
            coeff=[calc(averaged_data(G,s,p,O)[0]) for s in S]
            assert coeff==[Fraction(1,2),Fraction(1,2),Fraction(1,4)]
            assert (1-coeff[0]-coeff[1]+coeff[2])/4==Fraction(1,16)
    print('PASS unbounded-family diagnostics: rank profile [2,2,4], 6 sizes; rank sum 5/4, target probability 1/16 at base')

if __name__=='__main__':quadratic_checks();example()
