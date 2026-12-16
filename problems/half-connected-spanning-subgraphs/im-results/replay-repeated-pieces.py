from itertools import combinations


def counts(n, edges):
    adj = [0] * n
    for u, v in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    a, c = [1] * (1 << n), [0] * (1 << n)
    for w in range(1, 1 << n):
        b = w & -w
        q = w ^ b
        a[w] = a[q] << (adj[b.bit_length()-1] & q).bit_count()
        c[w] = a[w]
        v = q
        while v:
            c[w] -= c[w ^ v] * a[v]
            v = (v - 1) & q
    return c


def split(c, s, t):
    full = len(c) - 1
    return sum(c[w] * c[full ^ w] for w in range(1, full)
               if w >> s & 1 and not (w >> t & 1))


def petals(n, edges, r, outer):
    # Terminals 0,1. Share only vertex 0; each outer terminal is distinct.
    es = []
    for i in range(r):
        f = lambda v: 0 if v == 0 else 1 + i*(n-1) + v-1
        es.extend((f(u), f(v)) for u, v in edges)
    es.extend((1+i*(n-1), 1+j*(n-1)) for i,j in outer)
    return 1+r*(n-1), es


def outer_formula(r, outer, x, y):
    total = 0
    for mask in range(1 << len(outer)):
        p = list(range(r))
        def root(i):
            while p[i] != i:
                i = p[i]
            return i
        for k, (i,j) in enumerate(outer):
            if mask >> k & 1:
                p[root(i)] = root(j)
        sizes = [sum(root(j) == i for j in range(r)) for i in range(r)]
        prod = 1
        for size in sizes:
            if size:
                prod *= x**size-y**size
        total += prod
    return total


def main():
    # All simple connected marked H on 3,4 vertices; all outer graphs up to r=3
    checked = 0
    for n in (3,4):
        complete = list(combinations(range(n),2))
        for mask in range(1 << len(complete)):
            edges = [e for i,e in enumerate(complete) if mask >> i & 1]
            c = counts(n, edges)
            if not c[-1]:
                continue
            a, y = c[-1], split(c,0,1)
            x = a+y
            for r in (1,2,3):
                outer_complete = list(combinations(range(r),2))
                for fm in range(1 << len(outer_complete)):
                    outer = [e for i,e in enumerate(outer_complete) if fm >> i & 1]
                    N, E = petals(n,edges,r,outer)
                    direct = counts(N,E)[-1]
                    pred = outer_formula(r,outer,x,y)
                    assert direct == pred and direct % a == 0
                    checked += 1
    print('petal identities checked:', checked)
    witnesses = [(11,'01 04 05 08 09 14 18 19 24 25 35 37 38 39 46 47 48 49 57 59 68 69 0a 1a 2a 3a',10704116),
                 (12,'03 04 06 08 15 1a 23 25 26 27 28 34 37 39 3a 45 48 57 59 69 7a 89 8a 9a 1b 4b 7b 9b',45078392)]
    for n, s, expected in witnesses:
        edges = [tuple(int(v,16) for v in e) for e in s.split()]
        c = counts(n,edges)
        assert c[-1] == 1 << (len(edges)-1)
        maximum = max(split(c,i,j) for i,j in combinations(range(n),2) if (i,j) not in edges and (j,i) not in edges)
        assert maximum == expected < 1 << (len(edges)-2)
        print(n, 'connected', c[-1], 'max nonedge split', maximum, 'required', 1<<(len(edges)-2))


if __name__ == '__main__':
    main()
