"""Small-instance regression checks; the theorem has a separate analytic proof."""
from itertools import combinations, product
from random import Random
import networkx as nx

def bundle(g, u, v, multiplicity, tag, length=2):
    for i in range(multiplicity):
        path = [u] + [("s", tag, i, j) for j in range(length-1)] + [v]
        nx.add_path(g, path)

def hub_grid(a, b, bipartite=False):
    """Return simple graph, corresponding weighted graph, grid terminal lists."""
    h, w, width = a*b, 2*a*b-1, 2*a*b
    graph, weighted = nx.Graph(), nx.Graph()
    tags = 0
    def edge(u, v, q=1, subdivide=False, length=2):
        nonlocal tags
        weighted.add_edge(u, v, capacity=q)
        if subdivide:
            bundle(graph, u, v, q, tags, length)
            tags += 1
        else:
            graph.add_edge(u, v)
    H = lambda i,j: ("hub", i,j)
    R = lambda k,i,j: ("grid", k,i,j)
    for i in range(b):
        for j in range(width):
            graph.add_node(H(i,j)); weighted.add_node(H(i,j))
            if i: edge(H(i,j),H(i-1,j),a*a,True)
            if j: edge(H(i,j),H(i,j-1),a*a,True)
    terminal_lists = []
    for k in range(a):
        top = []
        for i in range(h):
            for j in range(w):
                v = R(k,i,j)
                graph.add_node(v); weighted.add_node(v)
                if i: edge(v,R(k,i-1,j))
                if j: edge(v,R(k,i,j-1))
                if i == 0:
                    top.append(v)
                    edge(v,H(0,2*b*k+j//a),a,True,3 if bipartite and j%2 else 2)
        terminal_lists.append(top)
    return graph, weighted, terminal_lists

def minimum_cut_sets(g, A, B):
    z = g.copy()
    infinity = 1+sum(d['capacity'] for _,_,d in g.edges(data=True))
    z.add_edges_from([("source",v,{"capacity":infinity}) for v in A])
    z.add_edges_from([("sink",v,{"capacity":infinity}) for v in B])
    return nx.minimum_cut_value(z,"source","sink",capacity="capacity")

def bouquet(h,r):
    w = h+r-1
    count = (r*r+h-1)//h
    g=nx.Graph(); g.add_node("hub")
    for k in range(count):
        for i in range(h):
            for j in range(w):
                v=("g",k,i,j); g.add_node(v)
                if i: g.add_edge(v,("g",k,i-1,j))
                if j: g.add_edge(v,("g",k,i,j-1))
                if i==0: bundle(g,"hub",v,r,(k,j))
    return g

def check():
    graph_tests = cut_tests = coloring_tests = hitting_tests = bouquet_tests = 0
    rng = Random(2606)
    for a,b in product(range(1,5),range(1,5)):
        h,w,K=a*b,2*a*b-1,a*a*b
        graph,weighted,term = hub_grid(a,b)
        assert len(graph)==6*a**3*b*b+2*a*b*b-2*a*a*b-a*a
        assert nx.check_planarity(graph)[0] and nx.is_connected(graph)
        assert max(dict(graph.degree()).values()) <=4*a*a
        bg,_,_ = hub_grid(a,b,True)
        assert nx.check_planarity(bg)[0] and nx.is_bipartite(bg)
        assert len(bg)<=10*a**3*b*b and max(dict(bg.degree()).values())<=4*a*a
        graph_tests += 2
        for k,l in combinations(range(a),2):
            if a==2 and b<=2:
                pairs=product(combinations(term[k],h),combinations(term[l],h))
            else:
                pairs=[(rng.sample(term[k],h),rng.sample(term[l],h)) for _ in range(4)]
            for A,B in pairs:
                assert minimum_cut_sets(weighted,A,B)>=K
                cut_tests+=1
    for b,W in product(range(1,4),range(1,6)):
        grid=nx.grid_2d_graph(b,W); vs=list(grid)
        for mask in range(1<<len(vs)):
            A={v for j,v in enumerate(vs) if (mask>>j)&1}
            t=sum((0,j) in A for j in range(W))
            cut=sum((u in A)!=(v in A) for u,v in grid.edges)
            assert cut>=min(b,t,W-t)
            coloring_tests+=1
    for h,r in product(range(1,4),range(1,5)):
        w=h+r-1; G=nx.grid_2d_graph(h,w)
        for q in range(h):
            for S in combinations(list(G),q):
                assert any(sum(i==0 for i,j in C)>=r for C in nx.connected_components(G.subgraph(set(G)-set(S))))
                hitting_tests+=1
    for r in range(1,9):
        for h in range(1,r+1):
            g=bouquet(h,r)
            assert nx.check_planarity(g)[0] and nx.is_connected(g)
            assert len(g)==1+((r*r+h-1)//h)*(h+r-1)*(h+r)
            assert len(g)<=1+8*r**4/h
            bouquet_tests+=1
    print(dict(graph_tests=graph_tests, cut_tests=cut_tests, coloring_tests=coloring_tests,
               hitting_tests=hitting_tests, bouquet_tests=bouquet_tests))

if __name__ == '__main__': check()
