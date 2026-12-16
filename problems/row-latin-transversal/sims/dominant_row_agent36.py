#!/usr/bin/env python3
"""Seeded diagnostic of cycle-peeling theorem; no external dependencies."""
from random import Random
from itertools import permutations
from math import isqrt


def bound(k):
    return (k+1)**2//4


def walk(P, order, x, forbidden):
    """Return vertices up to first collision with forbidden, or first repeat."""
    v = [x]
    if x in forbidden:
        return v, 'blocked'
    for i in order:
        y = P[i][v[-1]]
        if y in forbidden:
            return v, 'blocked'
        v.append(y)
        if y in v[:-1]:
            return v, 'cycle'
    return v, 'path'


def cycle_edges(order, v):
    j = v[:-1].index(v[-1])
    return [(order[t], v[t], v[t+1]) for t in range(j, len(v)-1)]


def pack(P, order, forbidden):
    n = len(P[0])
    order = list(order)
    forbidden = set(forbidden)
    edges = []
    while order:
        for x in range(n):
            v, status = walk(P, order, x, forbidden)
            if status != 'blocked':
                break
        else:
            raise AssertionError('no surviving walk prefix')
        if status == 'path':
            edges += [(i, u, w) for i, u, w in zip(order, v, v[1:])]
            return edges
        c = cycle_edges(order, v)
        edges += c
        forbidden.update(u for _, u, _ in c)
        used = {i for i, _, _ in c}
        order = [i for i in order if i not in used]
    return edges


def prepare(P):
    n = len(P[0])
    order = list(range(1, len(P)))
    forbidden = set()
    edges = []
    while order:
        for x in range(n):
            v, status = walk(P, order, x, forbidden)
            if status == 'cycle':
                break
        else:
            break
        c = cycle_edges(order, v)
        edges += c
        forbidden.update(u for _, u, _ in c)
        used = {i for i, _, _ in c}
        order = [i for i in order if i not in used]
    return order, forbidden, edges


def certified_cells(P):
    n, k = len(P[0]), len(P)
    assert n > bound(k) and n >= k+1
    order, F, fixed = prepare(P)
    result = {}
    for x in range(n):
        v, status = walk(P, [0]+order, x, F)
        if status == 'blocked':
            continue
        if status == 'path':
            E = fixed + [(i, u, w) for i, u, w in zip([0]+order, v, v[1:])]
        else:
            c = cycle_edges([0]+order, v)
            assert c[0][0] == 0 and c[0][1] == x
            used = {i for i, _, _ in c}
            F2 = F | {u for _, u, _ in c}
            E = fixed + c + pack(P, [i for i in order if i not in used], F2)
        check(P, E)
        assert (0, x, P[0][x]) in E
        result[x] = E
    assert len(result) >= n-(len(order)+2)*len(F) >= n-bound(k)
    return result


def check(P, E):
    k = len(P)
    assert len(E) == k and {i for i, _, _ in E} == set(range(k))
    U = {u for _, u, _ in E}
    V = {v for _, _, v in E}
    assert len(U) == len(V) == k and len(U | V) <= k+1
    assert all(P[i][u] == v for i, u, v in E)


def exact_good(P, x):
    n, k = len(P[0]), len(P)
    y = P[0][x]
    def dfs(i, U, V):
        if i == k:
            return True
        for u in range(n):
            v = P[i][u]
            if u not in U and v not in V and len(U | V | {u,v}) <= k+1:
                if dfs(i+1, U | {u}, V | {v}):
                    return True
        return False
    return dfs(1, {x}, {y})


def sharp_example(n, k):
    q = list(range(n))
    for x in range(k):
        q[x] = (x+1)%k
    p = list(range(n))
    for x in range(k, n):
        p[x] = k + (x-k+1)%(n-k)
    return [q]+[p]*(k-1)


def main():
    rng = Random(360412)
    instances = cells = checked_exact = 0
    for k in range(1, 21):
        n0 = max(k+1, bound(k)+1)
        for trial in range(80):
            n = n0+rng.randrange(0, 9)
            P = []
            for i in range(k):
                if i and rng.random() < 0.25:
                    P.append(P[rng.randrange(i)][:])
                else:
                    p = list(range(n))
                    rng.shuffle(p)
                    P.append(p)
            E = pack(P, range(k), set())
            check(P, E)
            good = certified_cells(P)
            instances += 1
            cells += len(good)
            if k <= 4 and n <= 10:
                assert all(exact_good(P, x) for x in good)
                checked_exact += len(good)
    # The sharp obstruction is analytic. Exact backtracking for small parameters.
    sharp = 0
    for k in range(2, 7):
        for n in range(2*k, 2*k+3):
            P = sharp_example(n,k)
            good = [x for x in range(n) if exact_good(P,x)]
            assert good == list(range(k,n)), (n,k,good)
            sharp += 1
    print(f'PASS {instances} seeded families; {cells} certified final cells; {checked_exact} exact crosschecks; {sharp} exact obstruction families')

if __name__ == '__main__':
    main()
