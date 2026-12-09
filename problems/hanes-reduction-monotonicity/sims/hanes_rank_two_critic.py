#!/usr/bin/env python3
"""Independent exact Apéry/power-threshold replay for Hanes families.

Every threshold is the least valuation in that residue of the given monomial
ideal. Adding the least generator e fills the entire arithmetic tail. The
first row equality next=previous+e is precisely the parameter reduction
number; subsequent equality follows by multiplying ideals. This checks r_x,
not the all-minimal-reductions argument, which is analytic in the manuscript.
"""
from heapq import heappop, heappush


def apery(gens):
    e = gens[0]
    dist = [None] * e
    dist[0] = 0
    heap = [(0, 0)]
    while heap:
        d, i = heappop(heap)
        if dist[i] != d:
            continue
        for g in gens[1:]:
            v, j = d + g, (i + g) % e
            if dist[j] is None or v < dist[j]:
                dist[j] = v
                heappush(heap, (v, j))
    assert all(v is not None for v in dist)
    return dist


def r_parameter(gens, limit):
    e = gens[0]
    row = apery(gens)
    hilbert = []
    for k in range(limit + 1):
        nxt = [None] * e
        for v in row:
            for g in gens:
                w = v + g
                j = w % e
                if nxt[j] is None or w < nxt[j]:
                    nxt[j] = w
        assert all(w is not None and w >= v and (w-v) % e == 0
                   for v, w in zip(row, nxt))
        hilbert.append(sum((w-v)//e for v, w in zip(row, nxt)))
        if all(w == v+e for v, w in zip(row, nxt)):
            return k, hilbert
        row = nxt
    raise AssertionError(('no equality within bound', gens, limit))


def main():
    count_a = count_b = rows = 0
    for a in range(3, 20, 2):
        for b in range(3, 20, 2):
            e = a*b
            for c, expected in [(1,e-1), (2,a+b-2)]:
                gens = [e,c*(e+1),c*(2*e+b)]
                w = apery(gens)
                for q in range(a):
                    for r in range(b):
                        v = c*(q*(2*e+b)+r*(e+1))
                        assert w[v%e] == v
                k,h = r_parameter(gens,e)
                assert k==expected and h[1]==3, (a,b,c,k,h)
                if c==2:
                    assert h==[sum(q+r<=d for q in range(a) for r in range(b)) for d in range(k+1)]
                rows += len(h)
            count_a += 1
    for e in range(5,102,2):
        for c,expected in [(1,e-1),(2,2)]:
            gens=[e,c*(e+1)]+[c*(2*e+j) for j in range(3,e)]
            w=apery(gens)
            for j in range(e):
                v = c*(0 if j==0 else e+1 if j==1 else 2*e+j)
                assert w[v%e]==v
            k,h=r_parameter(gens,e)
            assert k==expected and h[1]==e-1, (e,c,k,h)
            if c==2:
                assert h==[1,e-1,e]
            rows += len(h)
        count_b += 1
    for gens,expected in [([4,7,17],3),([4,21,51],2)]:
        k,h=r_parameter(gens,4)
        assert k==expected
        rows+=len(h)
    print(f'PASS: fixed-embedding-dimension pairs={count_a}, fixed-target pairs={count_b}, original pairs=1, exact Hilbert rows={rows}')


if __name__=='__main__':
    main()
