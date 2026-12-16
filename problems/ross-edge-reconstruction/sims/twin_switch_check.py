"""Finite diagnostics for the twin-class switch classification (Agent 8).
Requires networkx. The theorem itself is proved without enumeration.
"""
from itertools import combinations
from random import Random
import networkx as nx

def rows(G):
    n = len(G)
    G = nx.convert_node_labels_to_integers(G, ordering='sorted')
    return tuple(sum(1 << j for j in G[i]) for i in range(n))

def twins(A):
    n = len(A)
    classes = []
    owner = [-1] * n
    for i in range(n):
        if owner[i] >= 0:
            continue
        C = [j for j in range(i, n) if owner[j] < 0 and
             (A[i] ^ A[j]) & ~((1 << i) | (1 << j)) == 0]
        for j in C:
            owner[j] = len(classes)
        classes.append(C)
    return classes, owner

def to_graph(A):
    G = nx.empty_graph(len(A))
    G.add_edges_from((i,j) for i in range(len(A)) for j in range(i+1,len(A))
                     if (A[i] >> j) & 1)
    return G

def switched(A, x, y, z, t):
    B = list(A)
    B[x] ^= (1<<y) | (1<<z)
    B[y] ^= (1<<x) | (1<<t)
    B[z] ^= (1<<x) | (1<<t)
    B[t] ^= (1<<y) | (1<<z)
    return tuple(B)

def candidates(A):
    for S in combinations(range(len(A)),4):
        x = S[0]
        for y in S[1:]:
            if not (A[x] >> y) & 1:
                continue
            for z in S[1:]:
                if z == y or (A[x] >> z) & 1:
                    continue
                t = next(v for v in S if v not in (x,y,z))
                if ((A[z] >> t) & 1) and not ((A[y] >> t) & 1):
                    yield x,y,z,t

def predicted(A,C,I,x,y,z,t):
    # Two size-two twin classes, external neighborhoods identical;
    # false twins in a K_2,2 or true twins in a 2K_2.
    mask = ~sum(1 << i for i in (x,y,z,t))
    if len({A[i] & mask for i in (x,y,z,t)}) != 1:
        return False
    if I[x] == I[z] and I[y] == I[t] and len(C[I[x]]) == len(C[I[y]]) == 2:
        return True
    if I[x] == I[y] and I[z] == I[t] and len(C[I[x]]) == len(C[I[z]]) == 2:
        return True
    return False

def substitution(F, sizes, clique):
    G = nx.Graph()
    fibers=[]
    for i in range(len(F)):
        block=list(range(len(G),len(G)+sizes[i]))
        fibers.append(block)
        G.add_nodes_from(block)
        if clique[i]:
            G.add_edges_from(combinations(block,2))
    for i,j in F.edges():
        G.add_edges_from((x,y) for x in fibers[i] for y in fibers[j])
    return G

def check(A):
    C,I=twins(A)
    if any(len(c)==1 for c in C):
        return None
    nsw=niso=0
    reg=len({r.bit_count() for r in A})==1
    G=to_graph(A)
    for x,y,z,t in candidates(A):
        nsw+=1
        expect=predicted(A,C,I,x,y,z,t)
        B=switched(A,x,y,z,t)
        D,J=twins(B)
        # Necessary isomorphism invariants; only remaining cases need VF2.
        actual=(sorted(map(len,C))==sorted(map(len,D)) and
                nx.is_isomorphic(G,to_graph(B)))
        assert expect==actual, (A,x,y,z,t,expect,actual,C,D)
        niso+=actual
    return nsw,niso,reg

def main():
    atlas=nx.graph_atlas_g()
    pool={rows(G) for G in atlas if len(G)}
    for F in atlas:
        if 2 <= len(F) <= 7 and len(set(dict(F.degree()).values()))==1:
            for k in (2,3):
                for c in (0,1):
                    pool.add(rows(substitution(F,[k]*len(F),[c]*len(F))))
    rng=Random(8082991)
    for _ in range(120):
        n=rng.randrange(2,7)
        F=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(2**32))
        pool.add(rows(substitution(F,[rng.randrange(2,4) for _ in F],
                                       [rng.randrange(2) for _ in F])))
    pool.add(rows(nx.full_join(nx.complete_bipartite_graph(3,3),
              nx.disjoint_union(nx.complete_graph(2),nx.complete_graph(2)),
              rename=('A','B'))))
    counts=[0,0,0,0]
    for A in sorted(pool,key=lambda A:(len(A),A)):
        result=check(A)
        if result is None:
            continue
        nsw,niso,reg=result
        counts[0]+=1
        counts[1]+=nsw
        counts[2]+=niso
        counts[3]+=reg
    print('all-twin graphs, candidate switches, isomorphic switches, regular graphs:',*counts)

if __name__=='__main__':
    main()
