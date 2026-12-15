"""Integer implementation of admissible-core completion. No dependencies."""
def complete(seed):
    F = set(seed) | {-x for x in seed}
    assert not F.intersection({-3, -1, 1, 3})
    assert all(2-x not in F for x in F)
    n = 9
    while 2-n in F or 2+n in F:
        n += 2
    F.update({n, -n})
    r = (n-3)//2
    # Prism C_r x K_2, subdivide three distinct rungs.
    edges = [(i, (i+1)%r) for i in range(r)]
    edges += [(r+i, r+(i+1)%r) for i in range(r)]
    for i in range(r):
        if i < 3:
            edges += [(i, 2*r+i), (2*r+i, r+i)]
        else:
            edges.append((i, r+i))
    # Tree order and oriented incidence adjacency.
    adj = [[] for _ in range(n)]
    for j,(u,v) in enumerate(edges):
        adj[u].append((v,j,1)); adj[v].append((u,j,-1))
    parent = {0:None}; order = [0]
    for u in order:
        for v,j,s in adj[u]:
            if v not in parent:
                parent[v] = (u,j,-s); order.append(v)
    assert len(order)==n
    tree = {x[1] for x in parent.values() if x is not None}
    chords = [j for j in range(len(edges)) if j not in tree]
    # A finite no-carry bound on constant terms. Edge constants are subtree sums.
    H = n + 2*max(map(abs,F)) + n
    M = 4*H+10
    idx = 0
    B = set(F)
    certificates = []
    for p in sorted(x for x in F if x >= 0):
        rhs = [1]*n
        for i,c in enumerate((p,-p,n)):
            rhs[2*r+i] -= c
        x = [0]*len(edges)
        for j in chords:
            idx += 1
            x[j] = M**idx
            u,v = edges[j]
            rhs[u] -= x[j]; rhs[v] += x[j]
        for v in reversed(order[1:]):
            u,j,s = parent[v]
            x[j] = s*rhs[v]
            rhs[u] += rhs[v]
        assert rhs[0] == 0
        T = set(x)|{-v for v in x}
        assert len(T)==2*len(edges) and not T.intersection(B)
        B |= T
        for u in range(n):
            triple = [s*x[j] for _,j,s in adj[u]]
            if u>=2*r:
                triple.append((p,-p,n)[u-2*r])
            assert len(triple)==3 and sum(triple)==1
            certificates.append(triple)
    assert set(v for t in certificates for v in t)==B
    assert all(2-x not in B for x in B)
    return B

if __name__ == '__main__':
    for seed in [[], [0], [4], [7,11], [4,5,8,11], [2,5,6,11], [0,6,9,13,16]]:
        B=complete(seed)
        assert set(seed)<=B
        S={x+y for x in B for y in B}
        assert 2 not in S and {1+x for x in B}<=S
        A=B|{1}
        assert len({x+y for x in A for y in A})==len({x-y for x in A for y in A})+1
        print('seed',seed,'|B|',len(B),'decimal digits',len(str(max(B))))
