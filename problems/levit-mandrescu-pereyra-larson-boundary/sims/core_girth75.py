"""Finite diagnostics for the core-preserving neutral caps and girth amplifier.
The all-order proof is in logarithmic-girth-core-agent75.md.
"""
import itertools
import networkx as nx
from core_degree75 import reduce3, exact_alpha_core

def petersen_cap():
    V=list(itertools.combinations(range(5),2));u,v=(0,1),(2,3)
    G=nx.Graph();G.add_nodes_from(V)
    G.add_edges_from((a,b) for a,b in itertools.combinations(V,2) if not set(a)&set(b))
    G.remove_edge(u,v)
    return G,u,v

def neutral_complete(G):
    H=G.copy();stubs=[v for v in G for _ in range(3-G.degree(v))]
    assert len(stubs)%2==0
    C,u,v=petersen_cap();caps=[]
    for i,(x,y) in enumerate(zip(stubs[::2],stubs[1::2])):
        assert x!=y
        rename=lambda z:('cap',i,z)
        H.add_edges_from((rename(a),rename(b)) for a,b in C.edges)
        H.add_edges_from([(x,rename(u)),(y,rename(v))]);caps.append((x,y,i))
    assert all(H.degree(z)==3 for z in H)
    return H,caps

def edge_expand(H,B):
    """Use a connected cubic bipartite B; remove one edge and attach ports."""
    u,v=next(iter(B.edges));C=B.copy();C.remove_edge(u,v)
    G=nx.Graph();G.add_nodes_from(('old',x) for x in H)
    for i,(x,y) in enumerate(H.edges):
        rename=lambda z:('edge',i,z)
        G.add_edges_from((rename(a),rename(b)) for a,b in C.edges)
        G.add_edges_from([(('old',x),rename(u)),(('old',y),rename(v))])
    return G

def mm(A,B,M):
    a,b,c,d=A;e,f,g,h=B
    return ((a*e+b*g)%M,(a*f+b*h)%M,(c*e+d*g)%M,(c*f+d*h)%M)

def matrices(M):
    I=(1,0,0,1);A=(1,2,0,1);B=(1,0,2,1)
    ai=(1,-2%M,0,1);bi=(1,0,-2%M,1)
    return I,A,B,ai,bi

def tau_word_checks(g):
    M=3**g+2;I,A,B,ai,bi=matrices(M)
    count=0
    # (word length, last generator, matrix coordinate, parity).
    stack=[(0,-1,I,0)]
    while stack:
        k,last,q,e=stack.pop()
        if k:
            assert (q,e)!=(I,0),(g,k,last,q,e)
            count+=1
        if k<g:
            gens=(I,A,B) if not e else (I,ai,bi)
            for i,a in enumerate(gens):
                if i!=last:stack.append((k+1,i,mm(q,a,M),1-e))
    return count

def cayley_bipartite(g):
    """Explicit polynomial-size high-girth family; for diagnostics use g=3."""
    M=3**g+2;I,A,B,ai,bi=matrices(M)
    G=nx.Graph();start=(I,0);G.add_node(start);seen={start};todo=[start]
    while todo:
        q,e=todo.pop();gens=(I,A,B) if not e else (I,ai,bi)
        for a in gens:
            z=(mm(q,a,M),1-e);G.add_edge((q,e),z)
            if z not in seen:seen.add(z);todo.append(z)
    return G

def run():
    P,u,v=petersen_cap();a,core=exact_alpha_core(P)
    assert a==4 and not core and not list(nx.bridges(P))
    assert exact_alpha_core(P.subgraph(set(P)-{u,v}))[0]==a
    for z in P:
        for r in (u,v):assert exact_alpha_core(P.subgraph(set(P)-{z,r}))[0]==a
    print('Petersen cap: alpha, joint neutrality, individual avoidance and bridgelessness checked')
    # Exact completion checks on small cycles and one whole port gadget.
    inputs=[nx.cycle_graph(4),nx.complete_graph(4),nx.complete_bipartite_graph(2,3)]
    inputs=[G for G in inputs if sum(3-G.degree(v) for v in G)%2==0]
    inputs.append(reduce3(nx.empty_graph(1))[0])
    for H in inputs:
        C,caps=neutral_complete(H);a,core=exact_alpha_core(H);b,cc=exact_alpha_core(C)
        expected=core|{('cap',i,z) for x,y,i in caps if x in core and y in core for z in P if 4 in z}
        assert b==a+4*len(caps) and cc==expected
        assert nx.is_connected(C) and not list(nx.bridges(C))
    print('Neutral completion: exact alpha/core on',len(inputs),'inputs')
    # Verify larger gadget bridges and degrees independently of optimization.
    for H in [nx.cycle_graph(n) for n in range(3,10)]+[nx.complete_graph(n) for n in range(4,8)]:
        G,_,_=reduce3(H);assert not list(nx.bridges(G));C,_=neutral_complete(G)
        assert nx.is_connected(C) and not list(nx.bridges(C)) and all(C.degree(v)==3 for v in C)
    print('11 bridgeless degree-reduced and completed graphs checked')
    B=nx.complete_bipartite_graph(3,3);r,s=next(iter(B.edges));E=B.copy();E.remove_edge(r,s)
    assert exact_alpha_core(E)[0]==3
    assert exact_alpha_core(E.subgraph(set(E)-{r}))[0]==3
    assert exact_alpha_core(E.subgraph(set(E)-{s}))[0]==3
    assert exact_alpha_core(E.subgraph(set(E)-{r,s}))[0]==2
    for H in [nx.path_graph(3),nx.path_graph(4),nx.cycle_graph(3),nx.cycle_graph(4),nx.complete_graph(4),nx.star_graph(3)]:
        G=edge_expand(H,B);a,core=exact_alpha_core(H);b,c=exact_alpha_core(G)
        assert b==a+3*H.number_of_edges()
        assert {v for v in H if ('old',v) in c}==core
        assert core or not c
    print('Edge amplifier: exact alpha and core checks on six inputs')
    count=sum(tau_word_checks(g) for g in range(3,13))
    print(count,'nonempty reduced involution words verified in modular quotients g=3..12')
    G=cayley_bipartite(3)
    assert nx.is_connected(G) and nx.is_bipartite(G) and all(G.degree(v)==3 for v in G)
    print('Explicit Cayley graph for g=3:',len(G),'vertices, cubic and bipartite')
if __name__=='__main__':run()
