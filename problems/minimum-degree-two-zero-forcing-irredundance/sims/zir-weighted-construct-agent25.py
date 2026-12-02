"""Generate the inputs for the exact constructive diagnostic.

Run:
  g++ -std=c++20 -O3 zir-weighted-construct-agent25.cpp -o check
  python zir-weighted-construct-agent25.py atlas | ./check
  python zir-weighted-construct-agent25.py random | ./check

The atlas mode requires networkx. Do not compile with -DNDEBUG:
the checker uses assertions to test private targets.
"""
import random
import sys

def atlas():
    import networkx as nx
    for g in nx.graph_atlas_g():
        n = len(g)
        if not n:
            continue
        a = [sum(1 << j for j in g[i]) for i in range(n)]
        L = sum(1 << i for i in range(n) if len(g[i]) < 2)
        for A in range(1 << n):
            if A & L == L:
                print(n, *a, A)

def random_cases():
    r = random.Random(20261202)
    for n in range(8, 15):
        for it in range(500):
            p = r.uniform(.12, .65)
            a = [0] * n
            for u in range(n):
                for v in range(u + 1, n):
                    if r.random() < p:
                        a[u] |= 1 << v
                        a[v] |= 1 << u
            f = r.uniform(.3, .85)
            A = sum(1 << v for v in range(n) if a[v].bit_count() < 2 or r.random() < f)
            if n >= 12 and n - A.bit_count() > 7:
                continue
            print(n, *a, A)
    for it in range(4000):
        na = r.randint(2, 8)
        a = [0] * na
        def edge(u, v):
            a[u] |= 1 << v
            a[v] |= 1 << u
        def path(u, v, k):
            cur = u
            for _ in range(k):
                nxt = len(a)
                a.append(0)
                edge(cur, nxt)
                cur = nxt
            edge(cur, v)
        for i in range(1, na):
            if r.random() < .65:
                path(i, r.randrange(i), 1)
        for _ in range(r.randint(1, 5)):
            if len(a) > 17:
                break
            path(r.randrange(na), r.randrange(na), 2)
        for v in range(na, len(a)):
            for u in range(na):
                if not (a[v] >> u) & 1 and r.random() < .12:
                    edge(u, v)
        if len(a) <= 20:
            print(len(a), *a, (1 << na) - 1)

if __name__ == "__main__":
    if len(sys.argv) != 2 or sys.argv[1] not in {"atlas", "random"}:
        raise SystemExit("usage: python zir-weighted-construct-agent25.py atlas|random")
    (atlas if sys.argv[1] == "atlas" else random_cases)()
