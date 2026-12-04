"""Exact direct vertex-subset regression for the WOWII 39 and 42 families."""
from fractions import Fraction
from itertools import combinations, product

def construct(sizes, clique):
    layers = []
    adj = [0] * sum(sizes)
    for s in sizes:
        start = sum(map(len, layers))
        layers.append(list(range(start, start+s)))
    def edge(u, v):
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    if clique:
        for L in layers:
            for u, v in combinations(L, 2):
                edge(u, v)
    for A, B in zip(layers, layers[1:]):
        for u, v in product(A, B):
            edge(u, v)
    return adj

def masks(x):
    while x:
        b = x & -x
        yield b.bit_length()-1
        x -= b

def induced_stats(adj):
    n = len(adj)
    f = a = b = 0
    for S in range(1, 1 << n):
        k = S.bit_count()
        if k <= min(f, a, b):
            continue
        if k > a and all(not (adj[u] & S) for u in masks(S)):
            a = k
        todo = S
        components = 0
        bip = True
        while todo:
            u = (todo & -todo).bit_length()-1
            q = [u]
            col = {u: 0}
            todo ^= 1 << u
            components += 1
            for v in q:
                for w in masks(adj[v] & S):
                    if w not in col:
                        col[w] = 1-col[v]
                        q.append(w)
                        todo ^= 1 << w
                    elif col[v] == col[w]:
                        bip = False
        if bip:
            b = max(b, k)
        edges = sum((adj[u] & S).bit_count() for u in masks(S))//2
        if edges == k-components:
            f = max(f, k)
    return f, a, b

def metric(adj):
    n = len(adj)
    ds = []
    for u in range(n):
        d = [-1]*n
        d[u] = 0
        q = [u]
        for v in q:
            for w in masks(adj[v]):
                if d[w] < 0:
                    d[w] = d[v]+1
                    q.append(w)
        assert min(d) >= 0
        ds.append(d)
    diam = max(map(max, ds))
    B = [i for i, d in enumerate(ds) if max(d) == diam]
    return diam, Fraction(sum(sum(ds[i]) for i in B), len(B)*(n-1))

def main():
    n1 = n2 = 0
    for D in range(2, 8):
        for xs in product((3,4), repeat=D//2+1):
            sizes = [xs[i//2] if i%2 == 0 else 1 for i in range(D+1)]
            if sum(sizes) > 17:
                continue
            adj = construct(sizes, False)
            f,a,b = induced_stats(adj)
            diam,avg = metric(adj)
            assert (f,a,b,diam) == (sum(xs)+(D+3)//4, sum(xs), sum(sizes), D)
            assert f-a >= avg/4
            n1 += 1
    print("independent layer checks", n1)
    for D in range(4, 9):
        for a,b in product((2,3,4), repeat=2):
            sizes = [1]*(D+1)
            sizes[0],sizes[D-1] = a,b
            adj = construct(sizes, True)
            f,alpha,bip = induced_stats(adj)
            diam,avg = metric(adj)
            assert (f,bip,diam) == (D+1,D+1,D)
            n2 += 1
    print("clique layer checks", n2)
    assert (n1,n2) == (40,45)
    for D in range(4,1001):
        t = 8*D
        assert Fraction((D-1)*t**3,(t+1)*(t*t+t+D-2)) > Fraction(2*D-3,2)
    print("997 explicit arithmetic bounds PASS")

if __name__ == "__main__":
    main()
