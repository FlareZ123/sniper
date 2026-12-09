"""Exact small-order diagnostic for skew and PSD upper forcing discrepancy.
Requires NetworkX Graph Atlas. Regression only; not a premise of the theorem.
"""
import networkx as nx

def force(a, white, kind):
    n = len(a)
    allv = (1 << n) - 1
    while white:
        hit = 0
        if kind == 'skew':
            for neighbors in a:
                x = neighbors & white
                if x and x & (x - 1) == 0:
                    hit |= x
        else:
            remaining = white
            while remaining:
                c = remaining & -remaining
                remaining ^= c
                stack = c
                while stack:
                    v = stack & -stack
                    stack ^= v
                    add = a[v.bit_length() - 1] & remaining
                    c |= add
                    stack |= add
                    remaining ^= add
                blue = allv ^ white
                while blue:
                    v = blue & -blue
                    blue ^= v
                    x = a[v.bit_length() - 1] & c
                    if x and x & (x - 1) == 0:
                        hit |= x
        if not hit:
            return False
        white ^= hit
    return True

def extrema(G, kind):
    n = len(G)
    a = [sum(1 << j for j in G[i]) for i in range(n)]
    good = [force(a, w, kind) for w in range(1 << n)]
    maximal = [w.bit_count() for w in range(1 << n) if good[w]
               and not any(good[w | (1 << v)] for v in range(n) if w >> v & 1 == 0)]
    return n - max(maximal), n - min(maximal), min(maximal), len(good)

def clique(G):
    return G.number_of_edges() == len(G) * (len(G) - 1) // 2

def biclique(G):
    return len(G) >= 2 and nx.is_bipartite(G) and all(
        G.degree(u) + G.degree(v) == len(G) for u, v in G.edges())

def pair_prediction(G, kind):
    parts = [G.subgraph(S) for S in nx.connected_components(G) if len(S) > 1]
    if kind == 'skew':
        if len(parts) != 1:
            return False
        H = nx.complement(parts[0])
        return sum(clique(H.subgraph(S)) for S in nx.connected_components(H)) >= 2
    if len(parts) == 2:
        return all(clique(P) for P in parts)
    if len(parts) != 1:
        return False
    H = nx.complement(parts[0])
    return any(biclique(H.subgraph(S)) for S in nx.connected_components(H))

def bound(n, kind):
    return max(0, n - (3 if kind == 'skew' and n % 2 else 4))

def make_skew(n):
    k = 2 if n % 2 else 3
    t = (n - k - 1) // 2
    G = nx.complete_graph(k)
    G.add_nodes_from(range(k,n))
    G.add_edges_from((u,v) for u in range(k) for v in range(k,n))
    G.add_edges_from((k+2*i,k+2*i+1) for i in range(t))
    return G

def main():
    atlas=[G for G in nx.graph_atlas_g() if len(G)]
    checks=0
    for kind in ('skew','psd'):
        maxima={}
        equality=0
        for G in atlas:
            n=len(G)
            z,u,d,num=extrema(G,kind)
            checks+=num
            assert (d==2)==pair_prediction(G,kind),(kind,n,nx.to_graph6_bytes(G),d)
            assert u-z<=bound(n,kind)
            maxima[n]=max(maxima.get(n,0),u-z)
            if kind=='skew' and n>=5 and n%2 and u-z==n-3:
                equality+=1
                universal=[v for v in G if G.degree(v)==n-1]
                assert len(universal)==2
                C=G.subgraph(set(G)-set(universal))
                isolated=[v for v in C if C.degree(v)==0]
                assert len(isolated)==1
                H=nx.convert_node_labels_to_integers(C.subgraph(set(C)-set(isolated)))
                assert extrema(H,kind)[0]==0
        assert all(maxima[n]==bound(n,kind) for n in maxima)
        print(kind,'atlas graphs',len(atlas),'maxima',maxima,'odd equality classifications',equality)
        for n in range(3 if kind=='skew' else 4,13):
            G=make_skew(n) if kind=='skew' else nx.complete_bipartite_graph(2,n-2)
            z,u,d,num=extrema(G,kind)
            checks+=num
            assert u-z==bound(n,kind) and d==2,(kind,n,z,u,d)
        print(kind,'family through order 12 PASS')
    print('total white-mask tests',checks)
if __name__=='__main__':
    main()
