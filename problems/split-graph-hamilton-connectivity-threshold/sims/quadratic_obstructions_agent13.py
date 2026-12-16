"""Exact diagnostics for the two obstruction constructions; Python 3 + networkx."""
import itertools
import networkx as nx

def plane(q):
    p = [v for v in itertools.product(range(q), repeat=3)
         if any(v) and next(x for x in v if x) == 1]
    return [set(j for j, x in enumerate(p)
                if sum(a*b for a,b in zip(l,x)) % q == 0) for l in p]

def thick(q):
    return [set(2*j+k for j in block for k in (0,1))
            for block in plane(q) for _ in range(2)]

def check(A,r):
    m=len(A)
    assert all(len(s)==r for s in A)
    assert all(sum(j in a for a in A)==r for j in range(m))
    assert min(len(a&b) for i,a in enumerate(A) for b in A[i+1:])>=2

def extend(A,r):
    A=[set(x) for x in A]
    m=len(A); d=len(A[0])
    for _ in range(r-d):
        G=nx.Graph()
        G.add_nodes_from(range(m),bipartite=0)
        G.add_nodes_from(range(m,2*m),bipartite=1)
        G.add_edges_from((i,m+j) for i,a in enumerate(A) for j in range(m) if j not in a)
        mt=nx.algorithms.bipartite.hopcroft_karp_matching(G,top_nodes=range(m))
        assert len(mt)==2*m
        for i in range(m): A[i].add(mt[i]-m)
    return A

def grid(r):
    a=(r+1)//2; b=r+1-a
    return [{i*b+j for i in range(a) for j in range(b) if i==x or j==y}
            for x in range(a) for y in range(b)]

if __name__ == "__main__":
    for r in range(3,31): check(grid(r),r)
    for q in [2,3,5,7,11]:
        A=thick(q)
        for r in range(2*(q+1),min(len(A),2*(q+1)+3)+1):
            check(extend(A,r),r)
    print("PASS: 28 rook-grid cases and 20 doubled-projective-plane/regular-extension cases")
