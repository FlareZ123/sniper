import networkx as nx
from itertools import combinations


def fisher(m, q):
    ds=(0,1,(q+1)%m)
    H=nx.Graph()
    for side in range(2):
        for x in range(m):
            H.add_edges_from(((side,x,d),(side,x,e)) for d,e in combinations(ds,2))
    H.add_edges_from(((0,x,d),(1,(x+d)%m,d)) for x in range(m) for d in ds)
    return H


def cycles(H, roots):
    dist=nx.multi_source_dijkstra_path_length(H, roots)
    by_dist={}
    for v,h in dist.items():
        if h: by_dist.setdefault(h,[]).append(v)
    for h,vs in by_dist.items():
        for comp in nx.connected_components(H.subgraph(vs)):
            if all(len(set(H[v])&comp)==2 and H.degree(v)==3 for v in comp):
                yield h,tuple(sorted(comp))


def main():
    m,q=13,3
    H=fisher(m,q)
    assert len(H)==78 and H.number_of_edges()==117 and nx.is_connected(H)
    raw=r':~?@Mb?eN??uS@w[S_WEIaXoBex{HBHE?BpyJa@]CFGsY`gGXcw_bHgORj?_XHwsaHXk\`QaDAgkOGhIM`PsoegkU_`IPeBaMDBMYJbUUKbYFA`aO``y?@AQKIxGqKwwRIhwjNxC_LYk}OWK[GH?TNh{wMWCVEwWeiA|J__Kv'
    H2=nx.from_sparse6_bytes(raw.encode())
    assert nx.is_isomorphic(H,H2)
    print('isomorphic to census',nx.is_isomorphic(H,H2))
    r=(0,0,0)
    for roots in [(r,), *((r,s) for s in H[r])]:
        print(roots, list(cycles(H,roots)))
    nr=ne=0
    for r in H:
        assert list(cycles(H,[r])),r
        nr+=1
    for u,v in H.edges():
        assert list(cycles(H,[u,v])),(u,v)
        ne+=1
    print('all vertex roots',nr,'all edge roots',ne)
    for mapping in [lambda p:(p[0],(p[1]+1)%m,p[2]),lambda p:(1-p[0],-p[1]%m,p[2]),lambda p:(p[0],(q*p[1]+p[0])%m,(q*p[2]+1)%m)]:
        assert len({mapping(p) for p in H})==len(H)
        assert all(H.has_edge(mapping(u),mapping(v)) for u,v in H.edges())
    print('translation, colour reflection, affine 3-cycle: PASS')

if __name__=='__main__':main()
