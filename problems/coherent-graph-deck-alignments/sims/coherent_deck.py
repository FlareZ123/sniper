#!/usr/bin/env python3
"""Exact omitted-edge profile counting for padded graph decks.
Requires Python 3 and NetworkX only for the small unlabeled graph atlas.
All counting uses integer arithmetic; n<=4 compared to direct orbit products.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from math import factorial
import argparse
import networkx as nx


@lru_cache(None)
def positions(n):
    return tuple(combinations(range(n), 2))


def encode(n, edges):
    pos = {e:i for i,e in enumerate(positions(n))}
    return sum(1 << pos[tuple(sorted(e))] for e in edges)


@lru_cache(None)
def orbit(n, bits):
    E = [e for i,e in enumerate(positions(n)) if bits >> i & 1]
    return frozenset(encode(n, ((p[u],p[v]) for u,v in E)) for p in permutations(range(n)))


def deck(n, G):
    return [G & ~encode(n, (e for e in positions(n) if v in e)) for v in range(n)]


def autom(n, A):
    q, rem = divmod(factorial(n), len(orbit(n,A)))
    assert rem == 0
    return q


def coefficient(n, H, cards):
    """Coefficient of product x_e^2 in product of card omission polynomials."""
    choices = [[H ^ b for b in orbit(n,a) if b & ~H == 0] for a in cards]
    if any(not c for c in choices):
        return 0
    choices.sort(key=len)
    dp = {(0,0):1}
    for C in choices:
        nd = Counter()
        for (one,two),v in dp.items():
            for O in C:
                if two & O:
                    continue
                nd[one | O, two | (one & O)] += v
        dp = nd
        if not dp:
            return 0
    return dp.get((H,H), 0)


def atlas(n):
    return [encode(n,g.edges()) for g in nx.graph_atlas_g() if len(g) == n]


def count(n, G, candidates):
    cards = deck(n,G)
    mult = 1
    for a in cards:
        mult *= autom(n,a)
    counts = {}
    for H in candidates:
        if H.bit_count() != G.bit_count():
            continue
        c = coefficient(n,H,cards)
        if c:
            counts[H] = c * len(orbit(n,H))
    return mult * sum(counts.values()), counts


def direct(n,G):
    cards = deck(n,G)
    orbits = [orbit(n,a) for a in cards]
    cnt = 0
    for row in product(*orbits):
        if all(sum(b >> i & 1 for b in row) in (0,n-2) for i in range(len(positions(n)))):
            cnt += 1
    for a in cards:
        cnt *= autom(n,a)
    return cnt


def matching_formula(n,m):
    if m == 0:
        return factorial(n)**n
    a = lambda k: 2**k * factorial(k) * factorial(n-2*k)
    images = 15 if (n,m)==(4,2) else factorial(n)//(2**m * factorial(m)*factorial(n-2*m))
    return images * factorial(2*m)//2**m * a(m)**(n-2*m) * a(m-1)**(2*m)


def star_formula(n):
    images = 8 if n==4 else n
    card_aut = 2 if n==3 else factorial(n-2)
    return images * factorial(n-1) * factorial(n) * card_aut**(n-1)


def run(max_n):
    total=0
    for n in range(3,max_n+1):
        gs = atlas(n)
        spurious=0
        examples=[]
        for G in gs:
            answer, counts = count(n,G,gs)
            if n<=4:
                assert answer == direct(n,G), (n,G,answer,direct(n,G))
            if any(H != G for H in counts):
                spurious += 1
                if len(examples)<5:
                    examples.append((G,[H for H in counts if H!=G]))
            total += 1
        for m in range(n//2+1):
            G=encode(n, ((2*i,2*i+1) for i in range(m)))
            assert count(n,G,gs)[0] == matching_formula(n,m)
        G=encode(n, ((0,i) for i in range(1,n)))
        assert count(n,G,gs)[0] == star_formula(n)
        G=(1<<len(positions(n)))-1
        assert count(n,G,gs)[0] == factorial(n)*factorial(n-1)**n
        print(f'n={n}: graphs={len(gs)}, spurious-output types={spurious}, examples={examples}',flush=True)
    print(f'PASS: exact omitted-profile formula on {total} unlabeled graphs, direct orbit-product replay for all n=3,4; matching/star/complete closed forms checked throughout')

if __name__ == '__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--max-n',type=int,default=5)
    run(ap.parse_args().max_n)
