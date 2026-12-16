"""Independent, standard-library finite certificate for CLZ 2015 Problems 6–7.

Each witness is checked using actual recomputed degrees and exhaustive DFS
of simple increasing paths, with no numerical or external-library assumption.
"""
from itertools import combinations

G = {
    'G4': (4, [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]),
    'G6': (6, [(0,1),(0,2),(1,3),(2,3),(2,4),(3,5),(4,5)]),
    'G7': (7, [(0,1),(0,5),(0,6),(1,2),(2,3),(2,6),(3,4),(4,5),(4,6)]),
    'G8': (8, [(0,3),(0,4),(0,5),(0,6),(1,3),(1,4),(1,5),(2,3),(2,6),(2,7),(3,7)]),
    'G9': (9, [(0,4),(0,5),(0,6),(1,2),(1,3),(1,6),(2,3),(2,7),(3,8),(4,5),(4,7),(5,8)]),
    'G11': (11, [(0,4),(0,5),(0,6),(1,4),(1,5),(1,6),(2,4),(2,7),(2,9),(3,4),(3,8),(3,10),(7,8),(9,10)]),
    'G9*': (9, [(0,1),(0,2),(0,3),(0,4),(1,5),(1,7),(2,6),(2,8),(3,4),(5,6),(7,8)]),
}

def find_increasing_path(n, edges, k):
    adj = [set() for _ in range(n)]
    for u,v in edges:
        assert 0 <= u < v < n and v not in adj[u]
        adj[u].add(v)
        adj[v].add(u)
    degrees = list(map(len, adj))
    def dfs(path, used):
        if len(path) == k:
            return tuple(path)
        v = path[-1]
        for w in sorted(adj[v]):
            if not (used >> w & 1) and degrees[v] <= degrees[w]:
                out = dfs(path+[w], used | (1 << w))
                if out is not None:
                    return out
        return None
    for v in range(n):
        out = dfs([v], 1 << v)
        if out is not None:
            return out
    return None

def verify_sat(n, edges, k=5):
    edges = list(edges)
    assert find_increasing_path(n, edges, k) is None
    present = set(edges)
    count = 0
    for e in combinations(range(n), 2):
        if e not in present:
            assert find_increasing_path(n, edges+[e], k) is not None, (n, edges, e)
            count += 1
    return count

def disjoint_union(A, B):
    n, E = A
    m, F = B
    return n+m, list(E)+[(u+n,v+n) for u,v in F]

def main():
    for name, (n, edges) in G.items():
        print(name, 'n', n, 'e', len(edges), 'defect', 6*len(edges)-7*n,
              'nonedges checked', verify_sat(n, edges))
    for name in ('G4','G6','G7','G8','G9','G11'):
        n, edges = disjoint_union(G['G6'], G[name])
        print('G6+'+name, 'nonedges checked', verify_sat(n, edges))
    # Independent exhaustive tiny-order check; not needed by analytic proof.
    pairs = list(combinations(range(5), 2))
    opt = 10
    for mask in range(1 << len(pairs)):
        E = [e for i,e in enumerate(pairs) if mask >> i & 1]
        if find_increasing_path(5, E, 5) is None and all(
            find_increasing_path(5, E+[e], 5) is not None for e in pairs if e not in E
        ):
            opt = min(opt, len(E))
    assert opt == 9
    print('All 1024 labeled graphs of order 5 checked: minimum', opt)

if __name__ == '__main__':
    main()
