#!/usr/bin/env python3
"""Exact compressed and literal checks for 14-2-3 versus 2-14-3."""
from collections import Counter
from itertools import permutations
import sys


def avoids(p, cls):
    n = len(p)
    if cls == 'A':
        return not any(p[i] < p[j] < p[k] < p[i+1]
                       for i in range(n-1) for j in range(i+2,n)
                       for k in range(j+1,n))
    return not any(p[j] < p[i] < p[k] < p[j+1]
                   for j in range(n-1) for i in range(j)
                   for k in range(j+2,n))


def active(p, cls):
    n = len(p)
    out = [0]
    for i, x in enumerate(p):
        if cls == 'A':
            good = not any(x < p[j] < p[k] for j in range(i+1,n)
                           for k in range(j+1,n))
        else:
            good = not any(x < p[j] < p[k] for j in range(i)
                           for k in range(i+1,n))
        if good:
            out.append(i+1)
    return out


def label(p, cls):
    a = active(p, cls)[1:]
    if cls == 'B':
        r = sum(p[i] > max(p[:i], default=0) for i in range(len(p)))
        return r, len(a)-r
    pending = 0
    blocks = []
    for j in a:
        if p[j-1] > max(p[j:], default=0):
            blocks.append(pending)
            pending = 0
        else:
            pending += 1
    assert pending == 0
    return tuple(reversed(blocks))


def step_a(w):
    r = len(w)
    yield (r,)
    for m in range(1,r+1):
        for j in range(w[m-1]+1):
            yield w[:m-1]+(w[m-1]-j,r-m+j)


def step_b(w):
    r,s = w
    for j in range(r+1):
        yield j+1,r+s-j
    for j in range(1,s+1):
        yield r+1,s-j


def literal(n, cls):
    dist = Counter()
    step = step_a if cls == 'A' else step_b
    for p in permutations(range(1,n+1)):
        if not avoids(p, cls):
            continue
        w = label(p,cls)
        dist[w] += 1
        valid = [i for i in range(n+1)
                 if avoids(p[:i]+(n+1,)+p[i:],cls)]
        assert valid == active(p,cls)
        observed = Counter(label(p[:i]+(n+1,)+p[i:],cls) for i in valid)
        assert observed == Counter(step(w)), (cls,p,w,observed,Counter(step(w)))
    return dist


def advance(dist, step):
    result = Counter()
    for w,c in dist.items():
        for v in step(w):
            result[v] += c
    return result


def main(max_n=16, literal_n=8):
    a = Counter({():1})
    b = Counter({(0,0):1})
    for n in range(max_n+1):
        ar, br = Counter(), Counter()
        for w,c in a.items(): ar[len(w)] += c
        for (r,s),c in b.items(): br[r] += c
        assert ar == br, (n,ar,br)
        if n <= literal_n:
            assert a == literal(n,'A')
            assert b == literal(n,'B')
        print(n, sum(ar.values()), len(a), len(b), len(ar), flush=True)
        if n < max_n:
            a,b = advance(a,step_a),advance(b,step_b)


if __name__ == '__main__':
    main(*(int(x) for x in sys.argv[1:]))
