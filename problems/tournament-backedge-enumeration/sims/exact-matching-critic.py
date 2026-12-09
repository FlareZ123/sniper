#!/usr/bin/env python3
"""Independent exact finite test of the matching tournament orbit formula.

Enumerate all normalized matching patterns, canonically label by degree blocks,
then compare the analytic marked-interval formula and orbit predictions.
No reliance on the proposed collision lemma for the isomorphism test.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import comb, factorial
from fractions import Fraction
import argparse


def patterns(n):
    def walk(left, edges):
        if not left:
            yield frozenset(edges)
            return
        i, *tail = left
        yield from walk(tail, edges)
        for j in tail:
            if j - i >= 2:
                yield from walk([k for k in tail if k != j], edges + [(i, j)])
    yield from walk(list(range(n)), [])


def model(m, kind):
    if kind == 'A':
        edges = [(0, 2)] + [(i, i+3) for i in range(1, m-3, 2)]
        if m % 2 == 0:
            edges.append((m-3, m-1))
    else:
        edges = [(i, i+3) for i in range(0, m-3, 2)]
        if m % 2 == 1:
            edges.append((m-3, m-1))
    return frozenset(edges)


def occurrences(n, E):
    out = []
    for i in range(n):
        for m in range(3, n-i+1):
            end = i+m
            if any((i <= a < end) != (i <= b < end) for a,b in E):
                continue
            sub = frozenset((a-i,b-i) for a,b in E if i <= a < end)
            if sub == model(m, 'A'):
                out.append((i,m,'A'))
            elif sub == model(m, 'B'):
                out.append((i,m,'B'))
    return out


def iso_key(n, E):
    # All isomorphisms preserve indegree; search every permutation within each
    # degree class. A canonical matrix code and number attaining it are exact.
    degree = list(range(n))
    for i,j in E:
        degree[i] += 1
        degree[j] -= 1
    blocks = defaultdict(list)
    for i,d in enumerate(degree):
        blocks[d].append(i)
    orders = [list(permutations(blocks[d])) for d in sorted(blocks)]
    adj = [[False]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            adj[i][j] = (i,j) not in E
            adj[j][i] = not adj[i][j]
    best = None
    mult = 0
    for order in product(*orders):
        p = sum(order, ())
        c = 0
        for i in range(n):
            for j in range(i+1,n):
                c = (c << 1) | adj[p[i]][p[j]]
        if best is None or c < best:
            best, mult = c, 1
        elif c == best:
            mult += 1
    return best, mult


def q(n,k):
    if (n-k)%2:
        return 0
    r = (n-k)//2
    return sum((-1)**j * comb(n-j,j) *
               (factorial(n-2*j)//(factorial(k)*2**(r-j)*factorial(r-j)))
               for j in range(r+1))


def series(N, triangle_weight):
    # matched vertex weight z, unmatched weight
    # z + triangle_weight*z^3 - z^4/(1-z).
    # Integer/rational finite truncated polynomial operations.
    u = [Fraction(0)]*(N+1)
    if N>=1: u[1] = 1
    if N>=3: u[3] = Fraction(triangle_weight)
    for i in range(4,N+1): u[i] = -1
    powers = [[Fraction(1)]+[Fraction(0)]*N]
    for k in range(1,N+1):
        powers.append([sum(powers[-1][i]*u[j-i] for i in range(j+1)) for j in range(N+1)])
    out = [Fraction(0)]*(N+1)
    for n in range(N+1):
        for k in range(n+1):
            cnt=q(n,k)
            if cnt:
                for j in range(N-(n-k)+1):
                    out[n-k+j] += cnt*powers[k][j]
    return out


def run(N):
    exact = series(N, 0)
    weighted = series(N, Fraction(-2,3))
    asymmetric = series(N, -1)
    print('n normalized isotypes labelled asymmetry')
    for n in range(N+1):
        iso = defaultdict(list)
        dist = Counter()
        for E in patterns(n):
            occ = occurrences(n,E)
            assert all(i+m<=j or j+l<=i for x,(i,m,_) in enumerate(occ) for j,l,_ in occ[x+1:])
            t = sum(m==3 for i,m,s in occ)
            b = sum(m>=4 for i,m,s in occ)
            canon = not any(s=='B' for i,m,s in occ)
            key, aut = iso_key(n,E)
            assert aut == 3**t, (n,E,aut,t)
            iso[key].append((b,t,canon,aut))
            dist[len(E)] += 1
        assert all(dist[(n-k)//2]==q(n,k) for k in range(n+1) if (n-k)%2==0)
        for vals in iso.values():
            b,t,_,a = vals[0]
            assert all(x==b and y==t and z==a for x,y,_,z in vals)
            assert len(vals)==2**b and sum(c for _,_,c,_ in vals)==1
        lab = sum(factorial(n)//v[0][3] for v in iso.values())
        assert len(iso)==exact[n] and lab==factorial(n)*weighted[n]
        assert asymmetric[n]==sum(v[0][3]==1 for v in iso.values())
        print(n,sum(dist.values()),len(iso),lab,sum(v[0][3]==1 for v in iso.values()),flush=True)


if __name__ == '__main__':
    p=argparse.ArgumentParser(); p.add_argument('--max-n',type=int,default=10)
    run(p.parse_args().max_n)
