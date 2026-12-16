#!/usr/bin/env python3
"""Literal constructive diagnostics for perfect clique blow-ups, Agent3.
No computation is required by the analytic theorem. Python 3, stdlib only.
"""
import argparse
import collections
import itertools
import random


def routes(adj, root):
    parent = [-1] * len(adj)
    parent[root] = root
    order = [root]
    for u in order:
        for v in adj[u]:
            if parent[v] < 0:
                parent[v] = u
                order.append(v)
    assert len(order) == len(adj)
    return parent, order


def clear(adj, cycle, p, initial):
    n = len(adj)
    N = n * p
    c = list(initial)
    assert len(c) == N and min(c) >= 0 and sum(c) == N + 1
    h = next(v for v, x in enumerate(c) if x >= 2)
    root = h // p
    par, order = routes(adj, root)
    depth = [0] * n
    for u in order[1:]:
        depth[u] = depth[par[u]] + 1
    D = max(depth)
    assert p >= 2 ** (2 * D + 5)
    gs = []
    E = 0
    for i in range(n):
        occupied = next((v for v in range(i*p, (i+1)*p) if c[v]), None)
        E += occupied is None
        gs.append(occupied if occupied is not None else i*p)
    gs[root] = h
    moves = 0

    def move(u, v, k=1):
        nonlocal moves
        assert u != v and k >= 0 and c[u] >= 2*k, (u, v, k, c[u])
        assert u//p == v//p or v//p in adj[u//p]
        c[u] -= 2*k
        c[v] += k
        moves += k

    for i in reversed(order):
        g = gs[i]
        for v in range(i*p, (i+1)*p):
            if v != g and c[v] >= 2:
                move(v, g, c[v]//2)
        if i != root and c[g] >= 2:
            move(g, gs[par[i]], c[g]//2)
    H = c[h]
    assert H >= 2 and max(x for v, x in enumerate(c) if v != h) <= 1
    d = c.count(0)
    assert d >= (p-1)*E
    assert d+2 == H+moves and d+2 <= 2**(D+1)*(H+E)
    assert H >= d / 2**(D+2)

    def path_to_h(v):
        assert v != h
        path = [v]
        i = v//p
        if i == root:
            return [v, h]
        while i != root:
            i = par[i]
            path.append(gs[i])
        assert path[-1] == h
        return path

    def deliver(path):
        assert path[0] == h and len(path) >= 2
        for i in range(len(path)-1):
            move(path[i], path[i+1], 2**(len(path)-2-i))

    def excursion(run):
        before = c[h]
        deliver(path_to_h(run[0])[::-1])
        for u, v in zip(run, run[1:]):
            move(u, v)
        path = path_to_h(run[-1])
        for i, (u, v) in enumerate(zip(path, path[1:])):
            if i:
                deliver(path[i:][::-1])
            move(u, v)
        assert all(c[v] == 0 for v in run)
        assert 0 < before-c[h] <= 2**(D+1)

    k = cycle.index(root)
    cyc = cycle[k:] + cycle[:k]
    groups = [[v for v in range(i*p, (i+1)*p) if v != h and c[v] == 1] for i in cyc]
    e = sum(not group for group in groups[1:])
    if e:
        runs = []
        run = []
        for group in groups:
            if group:
                run.extend(group)
            elif run:
                runs.append(run)
                run = []
        if run:
            runs.append(run)
        assert len(runs) <= e+1 and d >= p*e
        assert H >= len(runs)*2**(D+1)+4
        for run in runs:
            excursion(run)
        assert c[h] >= 4 and sum(c) == c[h]
    else:
        run = list(itertools.chain.from_iterable(groups))
        assert run
        move(h, run[0])
        for u, v in zip(run, run[1:]):
            move(u, v)
        if H == 4:
            v = run[-1]
            w = next(x for x in range(root*p, (root+1)*p) if x not in (h, v))
            move(v, w)
            move(h, w)
            move(w, h)
        else:
            move(run[-1], h)
    assert sum(c) == c[h] and c[h] != 3 and c[h] >= 1
    u, w = [v for v in range(root*p, (root+1)*p) if v != h][:2]
    while c[h] >= 7:
        move(h, u, 2)
        move(u, h)
    if c[h] == 6:
        move(h, u, 2)
        move(u, w)
        move(h, w)
        move(w, u)
    elif c[h] == 5:
        move(h, u, 2)
        move(u, h)
        move(h, u)
    elif c[h] == 4:
        move(h, u, 2)
        move(u, w)
    elif c[h] == 2:
        move(h, u)
    assert sum(c) == 1 and moves == N
    return moves, e, H, E


def base_cycle(n):
    return [set(((i-1)%n, (i+1)%n)) for i in range(n)], list(range(n))


def hamming(b, D):
    points = list(itertools.product(range(b), repeat=D))
    index = {x:i for i,x in enumerate(points)}
    adj = []
    for x in points:
        adj.append({index[x[:j]+(v,)+x[j+1:]] for j in range(D) for v in range(b) if v != x[j]})
    order = [(i,) for i in range(b)]
    for _ in range(1, D):
        old = order
        order = []
        for v in range(b):
            seq = old if v%2 == 0 else old[::-1]
            order.extend(x+(v,) for x in seq)
    cyc = [index[x] for x in order]
    assert len(set(cyc)) == len(points) and all(v in adj[u] for u,v in zip(cyc,cyc[1:]+cyc[:1]))
    return adj,cyc


def sample(n, p, mode, rng):
    N = n*p
    c = [1]*N
    if mode == 0:
        c[rng.randrange(N)] += 1
    elif mode == 1:
        c = [0]*N
        c[rng.randrange(N)] = N+1
    elif mode == 2:
        for _ in range(rng.randrange(N//2+1)):
            v = rng.randrange(N)
            if c[v]:
                c[v] -= 1
                c[rng.randrange(N)] += 1
        c[rng.randrange(N)] += 1
    elif mode == 3:
        c = [0]*N
        for _ in range(N+1):
            c[rng.randrange(N)] += 1
    elif mode == 4:
        blank = rng.sample(range(n), rng.randrange(1,n))
        for i in blank:
            c[i*p:(i+1)*p] = [0]*p
        k = N+1-sum(c)
        for _ in range(k):
            v = rng.randrange(N)
            if v//p in blank:
                v = next(i for i in range(n) if i not in blank)*p + rng.randrange(p)
            c[v] += 1
    elif mode == 5:
        blank = rng.sample(range(n), rng.randrange(1,n))
        for i in blank:
            c[i*p:(i+1)*p] = [0]*p
        i = next(i for i in range(n) if i not in blank)
        c[i*p+rng.randrange(p)] += N+1-sum(c)
    else:
        c = [0]*N
        for _ in range((N+1)//2):
            c[rng.randrange(N)] += 2
        if (N+1)%2:
            c[rng.randrange(N)] += 1
    assert sum(c)==N+1
    return c


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--tests',type=int,default=140)
    args=ap.parse_args()
    rng=random.Random(30122026)
    total=cases=empties=exceptions=initial_empty=0
    bases=[base_cycle(i) for i in (3,4,6,8)] + [hamming(4,2),hamming(4,3)]
    for adj,cyc in bases:
        n=len(adj)
        D=0
        for i in range(n):
            parent,order=routes(adj,i)
            depth=[0]*n
            for u in order[1:]:depth[u]=depth[parent[u]]+1
            D=max(D,max(depth))
        p=2**(2*D+5)
        for k in range(args.tests):
            m,e,H,E=clear(adj,cyc,p,sample(n,p,k%7,rng))
            total+=m;cases+=1;empties+=bool(e);exceptions+=H==4 and not e;initial_empty+=bool(E)
        print('PASS base',n,'diameter',D,'p',p,'N',n*p,'cases',args.tests)
    print('PASS',cases,'configurations;',total,'literal moves;',empties,'empty-cell cases;',exceptions,'triangle exceptions;',initial_empty,'original-empty cases')


if __name__=='__main__':main()
