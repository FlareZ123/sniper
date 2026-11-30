#!/usr/bin/env python3
"""Independent exact connected-subgraph recurrence for the two witnesses."""
WITNESSES = {
    11: "01 04 05 08 09 14 18 19 24 25 35 37 38 39 46 47 48 49 57 59 68 69 0a 1a 2a 3a",
    12: "03 04 06 08 15 1a 23 25 26 27 28 34 37 39 3a 45 48 57 59 69 7a 89 8a 9a 1b 4b 7b 9b",
}
def count(n, edges):
    a = [1 << sum(bool(s & (1 << u)) and bool(s & (1 << v))
                  for u, v in edges) for s in range(1 << n)]
    c = [0] * (1 << n)
    for s in range(1, 1 << n, 2):
        c[s] = a[s]
        u = s ^ 1
        while u:
            c[s] -= c[s ^ u] * a[u]
            u = (u - 1) & (s ^ 1)
    return c[-1]
if __name__ == "__main__":
    for n, encoded in WITNESSES.items():
        edges = [tuple(int(x, 16) for x in e) for e in encoded.split()]
        assert len(edges) == len(set(edges)) and all(0 <= u < v < n for u, v in edges)
        m = len(edges)
        connected = count(n, edges)
        assert connected == 1 << (m - 1)
        print(n, m, connected)
