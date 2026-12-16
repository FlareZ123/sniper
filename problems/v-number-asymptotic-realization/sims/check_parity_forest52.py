"""Finite diagnostics of the three-join certificate, independent min-join DP."""
from random import Random
from math import inf


def forest_certificate(n, edges):
    parent = list(range(n))
    tree = list(range(n))
    weight = 0
    def root(x):
        while x != parent[x]:
            x = parent[x]
        return x
    for w, u, v in sorted(edges):
        a, b = root(u), root(v)
        if a != b:
            parent[b] = a
            tree[a] = (tree[a], tree[b])
            weight += w
    colors = [0] * n
    def label(t, c):
        if isinstance(t, int):
            colors[t] = c
        else:
            a, b = (1, 1) if c == 0 else tuple(k for k in (1, 2, 3) if k != c)
            label(t[0], a); label(t[1], b)
    for i in range(n):
        if root(i) == i:
            label(tree[i], 0)
    masks = [sum(1 << i for i,c in enumerate(colors) if (c&k).bit_count()%2) for k in (1,2,3)]
    return weight, masks


def joins(n, edges):
    # Literal minimum weight subset of edges for each odd-degree mask.
    a = [0] + [inf] * ((1 << n)-1)
    for w,u,v in edges:
        m = (1 << u) ^ (1 << v)
        a = [min(x, a[i^m]+w) for i,x in enumerate(a)]
    return a


def ultrametric(h):
    E = O = W = 0
    for j in range(1,h+1):
        w = 1 << (j-1)
        E,O,W = max(2*E, 2*O+w), E+O, 2*W+w
    return E,W


def main():
    rng = Random(5204)
    for i in range(500):
        n = rng.randrange(1,10)
        edges = [(rng.randrange(1,20),u,v) for u in range(n) for v in range(u+1,n)
                 if rng.random()<0.45]
        W, masks = forest_certificate(n,edges)
        a = joins(n,edges)
        assert all(a[m]<inf for m in masks)
        assert W <= sum(a[m] for m in masks)
        assert W <= 3*max(x for x in a if x<inf)
    for h in range(1,21):
        E,W = ultrametric(h)
        assert W <= 3*E
        assert 6*E <= (1 << h)*(h+2)
    for h in range(1,5):
        n = 1 << h
        # Independent exact metric matching DP (paths cannot improve ultrametric costs).
        a = [0]+[None]*( (1<<n)-1 )
        for U in range(1,1<<n):
            if U.bit_count()%2: continue
            first=U&-U; u=first.bit_length()-1
            rest=U^first
            a[U]=min((1 << (((u^v).bit_length())-1))+a[rest^(1<<v)]
                     for v in range(n) if (rest>>v)&1)
        E,W=ultrametric(h)
        assert E==max(x for x in a if x is not None)
    print('PASS: 500 arbitrary weighted graphs; h=1..20 ultrametric recursion; h=1..4 exact matching DP')

if __name__ == '__main__': main()
