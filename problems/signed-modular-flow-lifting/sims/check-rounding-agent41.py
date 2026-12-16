"""Finite diagnostics for signed-flow rounding. Exact integer arithmetic, Python 3.
Not a premise of the proofs. Loops and parallel edges included.
"""
from itertools import product, combinations
from functools import lru_cache
from random import Random


def incidence(n, edges):
    B = [[0] * n for _ in edges]
    for i, (u, v, s, t) in enumerate(edges):
        B[i][u] += s
        B[i][v] += t
    return tuple(map(tuple, B))


def components(n, edges):
    parent = list(range(n))
    def root(i):
        while i != parent[i]:
            i = parent[i]
        return i
    for u, v, _, _ in edges:
        parent[root(u)] = root(v)
    return [tuple(i for i in range(n) if root(i) == j)
            for j in range(n) if root(j) == j]


def has_long_barbell(n, edges):
    cycles = []
    for mask in range(1, 1 << len(edges)):
        es = [e for i, e in enumerate(edges) if mask >> i & 1]
        deg = [0] * n
        for u, v, _, _ in es:
            deg[u] += 1
            deg[v] += 1
        if any(d not in (0, 2) for d in deg):
            continue
        vs = frozenset(i for i, d in enumerate(deg) if d)
        if vs not in map(frozenset, components(n, es)):
            continue
        if sum(s == t for _, _, s, t in es) % 2:
            cycles.append(vs)
    cs = list(map(frozenset, components(n, edges)))
    return any(not a & b and any(a | b <= c for c in cs)
               for a, b in combinations(cycles, 2))


def possible(B, b, bounds):
    """Independent exact enumeration of integer preimages, interval pruning."""
    n, m = len(b), len(B)
    lows, highs = [[0] * n for _ in range(m+1)], [[0] * n for _ in range(m+1)]
    for i in reversed(range(m)):
        lo, hi = bounds[i]
        for v in range(n):
            a, z = lo * B[i][v], hi * B[i][v]
            lows[i][v] = lows[i+1][v] + min(a,z)
            highs[i][v] = highs[i+1][v] + max(a,z)
    @lru_cache(None)
    def rec(i, r):
        if any(not (a <= z <= h) for a,z,h in zip(lows[i],r,highs[i])):
            return False
        if i == m:
            return not any(r)
        return any(rec(i+1, tuple(z-c*x for z,c in zip(r,B[i])))
                   for x in range(bounds[i][0],bounds[i][1]+1))
    return rec(0, b)


def check(n, edges, ks=(2,3,4,5,6)):
    B = incidence(n, edges)
    cs = components(n, edges)
    nlb = not has_long_barbell(n, edges)
    count = narrow = 0
    for k in ks:
        M = 2*k-2
        for f in product(range(1,k), repeat=len(edges)):
            s = tuple(sum(c[v]*x for c,x in zip(B,f)) for v in range(n))
            if any(z % k for z in s): continue
            b = tuple(z//k for z in s)
            parity = all(sum(b[v] for v in C)%2 == 0 for C in cs)
            wide = tuple((-((M-x)//k), (M+x)//k) for x in f)
            assert possible(B,b,wide) == parity, (n,edges,k,f,b,wide,parity)
            if nlb:
                assert possible(B,b,[(0,1)]*len(edges)) == parity, (n,edges,k,f,b)
                narrow += 1
            count += 1
    return count, narrow


def sharp(k):
    # k triangular branches with positively oriented links to a common center.
    edges=[]; f=[]; g=[]
    for j in range(k):
        r,a,b=3*j+1,3*j+2,3*j+3
        c=1-k if j==0 else 1
        edges += [(r,a,1,-1),(a,b,1,-1),(b,r,1,1),(0,r,1,-1)]
        f += [1,1,1,2]
        g += [c,c,c,2*c]
    B=incidence(3*k+1,edges)
    assert all(sum(a[v]*x for a,x in zip(B,f))%k==0 for v in range(3*k+1))
    assert all(sum(a[v]*x for a,x in zip(B,g))==0 for v in range(3*k+1))
    assert all((a-b)%k==0 and a*b!=0 for a,b in zip(f,g))
    assert max(map(abs,g))==2*k-2


if __name__ == '__main__':
    rng=Random(3142026); total=narrow=graphs=0
    # Every signed simple graph on four labeled vertices: absent / positive / negative.
    pairs=list(combinations(range(4),2))
    for ss in product((0,1,-1),repeat=len(pairs)):
        edges=[(u,v,1,-s) for (u,v),s in zip(pairs,ss) if s]
        a,b=check(4,edges,(2,3,4)); total+=a; narrow+=b; graphs+=1
    for _ in range(240):
        n=rng.randrange(1,6)
        edges=[(rng.randrange(n),rng.randrange(n),rng.choice((-1,1)),rng.choice((-1,1)))
               for _ in range(rng.randrange(1,7))]
        a,b=check(n,edges); total+=a; narrow+=b; graphs+=1
    for k in range(3,201): sharp(k)
    print(f'PASS graphs={graphs} modular_flows={total} no_long_barbell_checks={narrow} sharp_witnesses=198')
