#!/usr/bin/env python3
"""Exact subdivision checks for the two small positive-deficit terminal atoms.
No external libraries. Terminals 0,1. A subdivision may only lower each
valid-selection probability; the r=4,5 checks are the finite base cases.
"""

def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for b in compositions(n - a, k - 1):
            yield (a,) + b


def expand(edges, lengths):
    assert len(edges) == len(lengths)
    n = 1 + max(max(e) for e in edges)
    out = []
    for (a, b), length in zip(edges, lengths):
        assert length >= 1
        for _ in range(length - 1):
            out.append((a, n))
            a = n
            n += 1
        out.append((a, b))
    assert len(set(tuple(sorted(e)) for e in out)) == len(out)
    adj = [0] * n
    for a, b in out:
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    return adj


def valid_counts(adj):
    r = len(adj) - 2
    counts = [0, 0, 0]
    for x in range(1 << r):
        for i, t in enumerate((1, 2, 3)):
            y = (x << 2) | t
            reached = t
            while True:
                z = reached
                for v in range(len(adj)):
                    if reached >> v & 1:
                        z |= adj[v] & y
                if z == reached:
                    break
                reached = z
            counts[i] += reached == y
    return tuple(counts)


def wheatstones(r):
    for x in compositions(r - 2, 5):
        ls = tuple(t + 1 for t in x)
        yield ls, expand(((0,2),(0,3),(1,2),(1,3),(2,3)), ls)


def series_cycles(r):
    # lengths a,b and c,d for the two cycles; at least one arm of each
    # has length >=2 (simplicity); connector length e>=0.
    for a in range(1, r + 2):
        for b in range(1, r + 2):
            for c in range(1, r + 2):
                for d in range(1, r + 2):
                    e = r + 3 - a - b - c - d
                    if e < 0 or a + b < 3 or c + d < 3:
                        continue
                    ls = (a,b,c,d,e)
                    if e == 0:
                        adj = expand(((0,2),(0,2),(2,1),(2,1)), ls[:4])
                    else:
                        adj = expand(((0,2),(0,2),(3,1),(3,1),(2,3)), ls)
                    assert len(adj) == r + 2
                    yield ls, adj


def main():
    expected = {('W',4):(15,38), ('W',5):(35,64),
                ('S',4):(16,36), ('S',5):(41,63)}
    for name, generator in (('W',wheatstones),('S',series_cycles)):
        for r in (4,5):
            rows = [(sum(valid_counts(g)),ls,valid_counts(g))
                    for ls,g in generator(r)]
            peak = max(rows)
            print(name, r, len(rows), peak)
            assert (len(rows),peak[0]) == expected[name,r], (name,r,len(rows),peak)
    print('PASS')

if __name__ == '__main__':
    main()
