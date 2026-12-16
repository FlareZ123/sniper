"""Exact regression for the cubic midpoint cell theorem (NetworkX)."""
import collections
import itertools
import random
import networkx as nx

EDGES = [(4,0),(4,1),(5,2),(5,3),(6,0),(6,2),(7,1),(7,3),(4,5),(6,7)]
TABLE = {(0,1):(5,6),(0,2):(4,7),(1,3):(4,6),(2,3):(4,6)}

def cutsize(K,M):
    return sum((u in M)!=(v in M) for u,v in K.edges)

def colclasses(K,M):
    M=sorted(M); U=set(K)-set(M)
    ds=dict(nx.all_pairs_shortest_path_length(K))
    cs=collections.defaultdict(list)
    for u,v in K.edges:
        if u in U and v in U:
            cs[tuple(min(ds[u][r],ds[v][r]) for r in M)].append((u,v))
    return [es for es in cs.values() if len(es)>1]

def ring(k):
    G=nx.Graph()
    for j in range(k):
        for a,b in EDGES:
            G.add_edge((j,a),(j,b))
        for a,b in [(2,0),(3,1)]:
            G.add_edge((j,a),((j+1)%k,b))
    return G

def paired_orientation(K,k):
    Q=nx.MultiGraph()
    portpair=lambda x: (x[0],0 if x[1] in (0,3) else 1)
    for u,v in K.edges:
        if u[0]!=v[0]:
            Q.add_edge(portpair(u),portpair(v),uv=(u,v))
    incoming=collections.defaultdict(list)
    for cc in nx.connected_components(Q):
        for x,y,key in nx.eulerian_circuit(Q.subgraph(cc),keys=True):
            u,v=Q[x][y][key]['uv']
            incoming[y[0]].append(v[1] if portpair(v)==y else u[1])
    M=set()
    for j in range(k):
        pair=tuple(sorted(incoming[j]))
        for z in pair+TABLE[pair]:
            M.add((j,z))
    return M

def subdiv(K,L):
    H=nx.Graph()
    H.add_nodes_from(K)
    for j,(u,v) in enumerate(K.edges):
        path=[u]+[('thread',j,i) for i in range(1,L)]+[v]
        nx.add_path(H,path)
    return H

def norm_code_collisions(G,M):
    M=sorted(M,key=str)
    ds=[nx.single_source_shortest_path_length(G,r) for r in M]
    cs=collections.defaultdict(list)
    for v in G:
        code=[d[v] for d in ds]
        mi=min(code)
        cs[tuple(d-mi for d in code)].append(v)
    return [vs for vs in cs.values() if len(vs)>1]

def main():
    assert max(sum(b[u]!=b[v] for u,v in EDGES)
               for b in itertools.product(range(2),repeat=8)) == 8
    for pair,ins in TABLE.items():
        M=set(pair+ins)
        assert sum((u in M)!=(v in M) for u,v in EDGES)==8
    for k in range(4,22,2):
        K=ring(k); M={(j,i) for j,i in K if (j%2==0)==(i<4)}
        assert len(M)==4*k and cutsize(K,M)==10*k
        assert len(colclasses(K,M))==k//2
        for L in (2,4,6):
            assert len(norm_code_collisions(subdiv(K,L),M))==k//2
            assert not norm_code_collisions(subdiv(K,L),paired_orientation(K,k))
    print("9 rings, 54 subdivided instances passed")
    rng=random.Random(141219)
    tested=0
    for k in range(2,15):
        for _ in range(50):
            ports=[(j,i) for j in range(k) for i in range(4)]
            rng.shuffle(ports)
            ext=list(zip(ports[::2],ports[1::2]))
            if any(u[0]==v[0] for u,v in ext): continue
            K=nx.Graph()
            for j in range(k):
                K.add_edges_from(((j,u),(j,v)) for u,v in EDGES)
            K.add_edges_from(ext)
            if not nx.is_connected(K): continue
            M=paired_orientation(K,k)
            assert len(M)==4*k and cutsize(K,M)==10*k
            assert not colclasses(K,M)
            for L in (2,4):
                assert not norm_code_collisions(subdiv(K,L),M)
            tested+=1
    print(tested, "random assemblies, 2 lengths each passed")

if __name__=="__main__":
    main()
