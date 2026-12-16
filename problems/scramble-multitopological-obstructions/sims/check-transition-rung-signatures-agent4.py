#!/usr/bin/env python3
"""Exact four-port signatures for repeated two-label rung atoms."""
from itertools import combinations, product


def ladder(n):
    edges = [(2*i, 2*i+1) for i in range(n)]
    edges += [(2*i+j, 2*(i+1)+j) for i in range(n-1) for j in range(2)]
    return 2*n, edges, (0, 1, 2*n-2, 2*n-1)


def partition(labels):
    d = {}
    out = []
    for x in labels:
        if x is None:
            out.append(-1)
        else:
            if x not in d:
                d[x] = len(d)
            out.append(d[x])
    return tuple(out)


def signature(nv, edges, ports):
    eq = partition(ports)
    adj = [[] for _ in range(nv)]
    for a, b in edges:
        adj[a].append(b)
        adj[b].append(a)
    cuts = []
    for col in product(range(2), repeat=4):
        fixed = {p: c for p, c in zip(ports, col)}
        if any(fixed[p] != c for p, c in zip(ports, col)):
            cuts.append(4)
            continue
        free = [v for v in range(nv) if v not in fixed]
        best = 3
        for x in product(range(2), repeat=len(free)):
            c = fixed | dict(zip(free, x))
            best = min(best, sum(c[a] != c[b] for a, b in edges))
            if best == 0:
                break
        cuts.append(best)
    records = []
    for d in range(5):
        S = set()
        for deleted in combinations(range(nv), d):
            rem = set(deleted)
            comp = [None]*nv
            idx = 0
            for v in range(nv):
                if v in rem or comp[v] is not None:
                    continue
                comp[v] = idx
                q = [v]
                for a in q:
                    for b in adj[a]:
                        if b not in rem and comp[b] is None:
                            comp[b] = idx
                            q.append(b)
                idx += 1
            S.add(partition([comp[p] for p in ports]))
        records.append(frozenset(S))
    return eq, tuple(cuts), tuple(records)


if __name__ == '__main__':
    prev = None
    for n in range(1, 8):
        sig = signature(*ladder(n))
        print(n, sig[0], sig[1], tuple(map(len, sig[2])),
              'equal previous:', sig == prev)
        if n == 7:
            assert sig == prev
            assert tuple(map(len, sig[2])) == (1, 5, 16, 24, 25)
            assert sig[1] == (0,2,2,2,2,3,3,2,2,3,3,2,2,2,2,0)
        prev = sig
    print('Exact signature equality at 6 and 7: induction by series join.')
