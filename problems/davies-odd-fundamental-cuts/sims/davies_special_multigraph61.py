#!/usr/bin/env python3
"""Exact residual classification including length-two core cycles."""
from collections import Counter


def partitions(n, least=2):
    if n == 0:
        yield ()
    for i in range(least, n+1):
        for p in partitions(n-i, i):
            yield (i,) + p


def matchings(xs):
    if not xs:
        yield ()
        return
    x, *rest = xs
    for i, y in enumerate(rest):
        for m in matchings(rest[:i] + rest[i+1:]):
            yield ((x, y),) + m


def cores(t):
    for k in range(t-2):
        for lens in partitions(t-3-k):
            path = [1] + list(range(3, 3+k)) + [2]
            cycles = []
            st = 3+k
            for length in lens:
                cycles.append(list(range(st, st+length)))
                st += length
            assert st == t
            for c in range(3, t):
                def rename(x):
                    return c if x == 3 else 3 if x == c else x
                es = [(0,1), (0,2), (0,3)]
                es.extend(tuple(sorted((rename(x), rename(y))))
                          for x, y in zip(path, path[1:]))
                es.extend(tuple(sorted((rename(x), rename(y))))
                          for cy in cycles for x, y in zip(cy, cy[1:]+cy[:1]))
                assert len(es) == t+1 and max(Counter(es).values()) <= 2
                degrees = Counter(v for e in es for v in e)
                assert all(degrees[v] == (3 if v in (0,3) else 2) for v in range(t))
                yield tuple(sorted(es))


def color_exists(edges, n):
    if not edges:
        return True
    masks = [0]*n
    u, v = edges[0]
    masks[u] = masks[v] = 2
    rem = list(edges[1:])
    def search(k):
        if k == len(rem):
            return True
        best, available, size = k, 0, 4
        for j in range(k, len(rem)):
            u, v = rem[j]
            opts = 14 & ~(masks[u] | masks[v])
            ct = opts.bit_count()
            if ct < size:
                best, available, size = j, opts, ct
                if size <= 1:
                    break
        if not size:
            return False
        rem[k], rem[best] = rem[best], rem[k]
        u, v = rem[k]
        while available:
            b = available & -available
            available ^= b
            masks[u] |= b
            masks[v] |= b
            if search(k+1):
                return True
            masks[u] ^= b
            masks[v] ^= b
        rem[k], rem[best] = rem[best], rem[k]
        return False
    return search(0)


def classify(t):
    counts = Counter()
    for core in sorted(set(cores(t))):
        for pairs in matchings(list(range(4,t))):
            edges = core + ((1,t),(2,t)) + tuple(
                e for j,(u,v) in enumerate(pairs,t+1) for e in ((u,j),(v,j)))
            n = t+1+len(pairs)
            assert max(Counter(tuple(sorted(e)) for e in edges).values()) <= 2
            counts['all'] += 1
            if color_exists(edges,n):
                counts['class1'] += 1
                continue
            counts['class2'] += 1
            if any(not color_exists(edges[:i]+edges[i+1:],n)
                   for i in range(len(core)+2,len(edges))):
                counts['noncritical'] += 1
            else:
                assert t == 4, (t,edges)
                assert all(color_exists(edges[:i]+edges[i+1:],n)
                           for i in range(len(edges)))
                counts['critical'] += 1
    return tuple(counts[k] for k in ('all','class1','class2','noncritical','critical'))


if __name__ == '__main__':
    expected = {4:(1,0,1,0,1),6:(7,6,1,1,0),8:(102,86,16,16,0),
                10:(1515,1317,198,198,0),12:(27405,24301,3104,3104,0)}
    for t, want in expected.items():
        got = classify(t)
        print(t, *got)
        assert got == want, (t,got,want)
