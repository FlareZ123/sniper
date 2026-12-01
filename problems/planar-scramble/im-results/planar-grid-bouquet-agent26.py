"""Exact small sanity checks for the analytic grid-bouquet scramble construction."""
import itertools
import networkx as nx

def build(r):
    w = 2*r-1
    G = nx.Graph()
    hub = "h"
    G.add_node(hub)
    for i in range(r):
        for y in range(r):
            for x in range(w):
                v = (i,y,x)
                G.add_node(v)
                if y: G.add_edge(v,(i,y-1,x))
                if x: G.add_edge(v,(i,y,x-1))
        for x in range(w):
            for j in range(r):
                p = ("spoke",i,x,j)
                G.add_edges_from([(hub,p),(p,(i,0,x))])
    return G

def main():
    for r in range(2,7):
        w = 2*r-1
        G = build(r)
        assert len(G) == 4*r**3-2*r**2+1
        assert nx.check_planarity(G)[0] and nx.is_connected(G)
        egg = [(0,y,x) for y in range(r) for x in range(r)]
        D = G.copy()
        D.add_edges_from(("source",v) for v in egg)
        nx.set_edge_attributes(D,1,"capacity")
        for v in egg: D["source"][v]["capacity"] = len(G.edges)+1
        assert nx.minimum_cut_value(D,"source","h",capacity="capacity") >= r*r
        if r <= 3:
            P = nx.grid_2d_graph(r,w)
            count = 0
            for s in range(r):
                for S in itertools.combinations(P,s):
                    Q = P.copy()
                    Q.remove_nodes_from(S)
                    assert any(sum(y==0 for y,x in C)>=r for C in nx.connected_components(Q))
                    count += 1
            print(r,len(G),"planar, deletion checks",count)
        else:
            print(r,len(G),"planar")
if __name__ == "__main__":
    main()
