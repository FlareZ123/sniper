"""Literal full-profile drift and star-boundary checks (integer-scaled weights)."""
from collections import Counter
from itertools import product
from heapq import heapify, heappop, heappush

def types(g):
    d = [len(v) for v in g]
    return [(d[i], sum(d[j] == 1 for j in v)) for i, v in enumerate(g)]

def trees(n):
    for seq in product(range(n), repeat=n-2):
        d = [1]*n
        for v in seq:
            d[v] += 1
        leaves = [v for v in range(n) if d[v] == 1]
        heapify(leaves)
        g = [set() for _ in range(n)]
        for v in seq:
            u = heappop(leaves)
            g[u].add(v)
            g[v].add(u)
            d[v] -= 1
            if d[v] == 1:
                heappush(leaves, v)
        u, v = leaves
        g[u].add(v)
        g[v].add(u)
        yield g

def add(c, key, v):
    c[key] += v

def clean(c):
    return {k:v for k,v in c.items() if v}

def check(g):
    n = len(g)
    ts = types(g)
    x = Counter(ts)
    increments = []
    for u in range(n):
        h = [v.copy() for v in g] + [{u}]
        h[u].add(n)
        dx = Counter(types(h))
        dx.subtract(x)
        increments.append(clean(dx))
    for a,d in [(1,2), (1,1), (2,1), (4,1), (1,0)]:
        # affine scaled attachment: weight d(k-1)+a, total (d+a)n-2d.
        # d=0,a=1 is uniform attachment.
        b = lambda k:d*(k-1)+a
        S = (d+a)*n-2*d
        assert sum(b(k) for k,l in ts) == S
        lhs = Counter()
        for (k,l), dx in zip(ts,increments):
            for key, v in dx.items():
                add(lhs,key,b(k)*v)
        rhs = Counter({(1,0):S})
        for (k,l), v in x.items():
            assert 0 < b(k) <= b(k)+a*l <= S
            assert S-b(k)-a*l == (a+d)*(n-1-k)+a*(k-l)
            add(rhs,(k+1,l+1),b(k)*v)
            add(rhs,(k,l),-b(k)*v)
            if l:
                add(rhs,(k,l-1),a*l*v)
                add(rhs,(k,l),-a*l*v)
        assert clean(lhs) == clean(rhs), (g,a,d,clean(lhs),clean(rhs))
        assert sum(lhs.values()) == S
    return 5

def main():
    total = sum(check(g) for n in range(3,8) for g in trees(n))
    print("PASS:", total, "literal labelled-tree / model full-profile drift cases")
if __name__ == "__main__":
    main()
