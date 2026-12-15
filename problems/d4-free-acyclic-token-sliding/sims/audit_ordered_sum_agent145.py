#!/usr/bin/env python3
"""Literal exact oracle for the minimum-survivor ordered-sum reduction."""
from itertools import combinations, product
from collections import defaultdict
from random import Random
import argparse


def bits(mask):
    while mask:
        a = mask & -mask; mask ^= a
        yield a.bit_length() - 1


def graph(out):
    n = len(out); valid = [True] * (1 << n)
    for i, j, k in combinations(range(n), 3):
        c = (out[i] >> j & 1) + (out[j] >> k & 1) + (out[k] >> i & 1)
        if c in (0, 3):
            valid[(1 << i) | (1 << j) | (1 << k)] = False
    st = defaultdict(list)
    for a in range(1 << n):
        if valid[a] and any(not valid[a ^ (1 << j)] for j in bits(a)):
            valid[a] = False
        if valid[a]:
            st[a.bit_count()].append(a)
    adj = {a: tuple(a ^ (1 << u) ^ (1 << v)
                   for u in bits(a) for v in bits(out[u] & ~a)
                   if valid[a ^ (1 << u) ^ (1 << v)])
           for layer in st.values() for a in layer}
    reach = {}
    for a in adj:
        seen = {a}; q = [a]
        for b in q:
            for c in adj[b]:
                if c not in seen:
                    seen.add(c); q.append(c)
        reach[a] = seen
    return st, reach


def tournament(n, code):
    out = [0] * n
    for i, (u, v) in enumerate(combinations(range(n), 2)):
        if code >> i & 1:
            u, v = v, u
        out[u] |= 1 << v
    return out


def compose(children):
    n = sum(map(len, children)); out = []; shift = 0
    for child in children:
        m = len(child)
        tail = (1 << n) - (1 << (shift + m))
        out.extend((x << shift) | tail for x in child)
        shift += m
    return out


def extremes(out, a, r, last=False):
    # The input induces a transitive set, so descending internal
    # outdegree is exactly its transitive order.
    v = sorted(bits(a), key=lambda x: (out[x] & a).bit_count(), reverse=not last)
    return sum(1 << x for x in v[:r])


def check(children):
    loc = [graph(out)[1] for out in children]
    st, reach = graph(compose(children)); n = sum(map(len, children))
    shifts = [0]
    for out in children:
        shifts.append(shifts[-1] + len(out))
    parts = {a: tuple((a >> shifts[i]) & ((1 << len(out))-1)
                      for i, out in enumerate(children)) for a in reach}
    ranks = [{(a,r,last): extremes(out,a,r,last)
              for a in rr for r in range(a.bit_count()+1) for last in (False,True)}
             for out,rr in zip(children,loc)]
    # Validate that the exact endpoint survivor query is downward closed.
    local = 0
    for out, rr, ee in zip(children,loc,ranks):
        for a,b in product(rr,repeat=2):
            bad = False
            for r in range(min(a.bit_count(),b.bit_count())+1):
                ok = ee[b,r,True] in rr[ee[a,r,False]]
                assert not (bad and ok), ('nonmonotone survivor',out,a,b,r)
                bad |= not ok; local += 1
    pairs = 0
    for layer in st.values():
        for A, B in product(layer,repeat=2):
            surplus = 0; pred = True
            for a,b,rr,ee in zip(parts[A],parts[B],loc,ranks):
                x,y = a.bit_count(),b.bit_count()
                r = max(0,y-surplus)
                if r > min(x,y) or ee[b,r,True] not in rr[ee[a,r,False]]:
                    pred = False; break
                surplus += x-y
            assert pred == (B in reach[A]), (children,A,B,pred)
            pairs += 1
    return pairs,local


def run(random_cases):
    rng = Random(14520261215); instances = pairs = local = 0
    # Every labelled tournament up to order 4, every sink size 1..3,
    # and both possible ordered directions of the join.
    for n in range(1,5):
        for code in range(1 << (n*(n-1)//2)):
            x = tournament(n,code)
            for s in range(1,4):
                y = tournament(s,0)
                for children in ([x,y],[y,x]):
                    p,l = check(children); instances+=1; pairs+=p; local+=l
    for _ in range(random_cases):
        n = rng.randint(4,9)
        cuts = sorted(rng.sample(range(1,n),rng.randint(1,min(4,n-1))))
        ns = [b-a for a,b in zip([0]+cuts,cuts+[n])]
        children = [tournament(m,rng.randrange(1 << (m*(m-1)//2))) for m in ns]
        p,l = check(children); instances+=1; pairs+=p; local+=l
    print('PASS: ordered sums',instances,'instances;',pairs,'global ordered pairs;',local,'local survivor decisions',flush=True)


if __name__ == '__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--random',type=int,default=300)
    run(ap.parse_args().random)
