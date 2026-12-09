#!/usr/bin/env python3
"""Finite diagnostics for the MSO obstruction-bound reduction.

No enormous MSO automaton is compiled.  The tests check three finite
combinatorial ingredients independently: laminar naming, two-list block
shuffles, and the disjoint two-terminal-network characterization of
multi-topological minors (including multiplicity).
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import combinations, product
from random import Random

RNG = Random(516602)


def laminar_names(family, n):
    universe = (1 << n) - 1
    fam = set(family) | {universe}
    assert all(x for x in fam)
    assert all(not (a & b) or a & b == a or a & b == b
               for a, b in combinations(fam, 2))
    children = defaultdict(list)
    for x in fam - {universe}:
        y = min((z for z in fam if z != x and z & x == x),
                key=int.bit_count)
        children[y].append(x)
    out = {}
    for x in fam:
        residual = x
        for y in children[x]:
            residual &= ~y
        if residual:
            name = (0, (residual & -residual).bit_length() - 1)
        else:
            assert len(children[x]) >= 2
            ordered = sorted(children[x], key=lambda z: z & -z)
            v = ordered[1] & -ordered[1]
            name = (1, v.bit_length() - 1)
        assert name not in out.values(), (fam, x, name, out)
        out[x] = name
    return len(out)


def random_laminar(n):
    pool = [1 << i for i in range(n)]
    fam = set(pool)
    while len(pool) > 1:
        k = RNG.randint(2, min(len(pool), 5))
        selected = RNG.sample(pool, k)
        for x in selected:
            pool.remove(x)
        u = 0
        for x in selected:
            u |= x
        pool.append(u)
        fam.add(u)
    return {x for x in fam if RNG.randrange(3)}


def block_list(parts):
    return [i for i, size in enumerate(parts) for _ in range(size)]


def block_shuffle(A, B, bits):
    # A and B give block indices in their two procession orders.
    a, b = len(A), len(B)
    val = lambda i, j: (bits >> (i*b+j)) & 1
    for i, k in combinations(range(a), 2):
        if A[i] < A[k] and any(val(i, j) > val(k, j) for j in range(b)):
            return False
    for j, l in combinations(range(b), 2):
        if B[j] < B[l] and any(val(i, j) < val(i, l) for i in range(a)):
            return False
    n = a + b
    graph = [set() for _ in range(n)]
    for i, k in combinations(range(a), 2):
        if A[i] < A[k]:
            graph[i].add(k)
    for j, l in combinations(range(b), 2):
        if B[j] < B[l]:
            graph[a+j].add(a+l)
    for i in range(a):
        for j in range(b):
            u, v = (a+j, i) if val(i, j) else (i, a+j)
            graph[u].add(v)
    reach = [sum(1 << v for v in ns) | (1 << u)
             for u, ns in enumerate(graph)]
    for k in range(n):
        for i in range(n):
            if reach[i] >> k & 1:
                reach[i] |= reach[k]
    parts = []
    remaining = set(range(n))
    while remaining:
        u = min(remaining)
        p = {v for v in remaining if reach[u] >> v & 1 and reach[v] >> u & 1}
        remaining -= p
        assert len({A[i] for i in p if i < a}) <= 1
        assert len({B[i-a] for i in p if i >= a}) <= 1
        parts.append(p)
    loc = {v: i for i, p in enumerate(parts) for v in p}
    dag = [set() for _ in parts]
    for u, ns in enumerate(graph):
        for v in ns:
            if loc[u] != loc[v]:
                dag[loc[u]].add(loc[v])
    order = []
    left = set(range(len(parts)))
    while left:
        x = next(i for i in left if not any(i in dag[j] for j in left))
        order.append(x)
        left.remove(x)
    rank = {p: i for i, p in enumerate(order)}
    # Reconstruct every cross bit from chunk order or within-chunk bits.
    for i in range(a):
        for j in range(b):
            x, y = rank[loc[i]], rank[loc[a+j]]
            decoded = val(i, j) if x == y else int(y < x)
            assert decoded == val(i, j)
    return True


def masks(n):
    return [(i, j) for i in range(n) for j in range(i+1, n)]


def adj_from_edges(n, es):
    adj = [0]*n
    for i,j in es:
        adj[i] |= 1<<j
        adj[j] |= 1<<i
    return adj


def comp_mask(adj, allowed, start):
    seen, todo = 1 << start, 1 << start
    while todo:
        bit = todo & -todo
        todo -= bit
        u = bit.bit_length()-1
        new = adj[u] & allowed & ~seen
        todo |= new
        seen |= new
    return seen


def comps(adj, allowed):
    out = []
    while allowed:
        u = (allowed & -allowed).bit_length()-1
        c = comp_mask(adj, allowed, u)
        out.append(c)
        allowed ^= c
    return out


def vertices(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


def submasks(mask):
    x = mask
    while True:
        yield x
        if not x:
            break
        x = (x-1) & mask


def on_terminal_path(adj, active, s, t):
    union = 0
    def dfs(v, visited):
        nonlocal union
        if v == t:
            union |= visited
            return
        for u in vertices(adj[v] & active & ~visited):
            dfs(u, visited | (1 << u))
    dfs(s, 1 << s)
    return union == active


@lru_cache(maxsize=None)
def k4_free(adj_tuple, active):
    adj = list(adj_tuple)
    if active.bit_count() < 4:
        return True
    connected = []
    for m in submasks(active):
        if m and m.bit_count() <= active.bit_count()-3:
            v = (m & -m).bit_length()-1
            if comp_mask(adj, m, v) == m:
                nb = 0
                for i in vertices(m):
                    nb |= adj[i]
                connected.append((m, nb))
    def search(start, used, old, size):
        if size == 4:
            return True
        if (active & ~used).bit_count() < 4-size:
            return False
        for k in range(start, len(connected)):
            m, nb = connected[k]
            if not m & used and all(nb & x for x in old):
                if search(k+1, used|m, old+[m], size+1):
                    return True
        return False
    return not search(0, 0, [], 0)


def network_ok(adj, c, s, t):
    active = c | (1<<s) | (1<<t)
    if not on_terminal_path(adj, active, s, t):
        return False
    augmented = adj.copy()
    augmented[s] |= 1<<t
    augmented[t] |= 1<<s
    return k4_free(tuple(a & active for a in augmented), active)


def terminal_cap(edges, active, s, t):
    rest = active & ~((1<<s)|(1<<t))
    return min(sum(w for u,v,w in edges
                   if ((x | (1<<s))>>u & 1) != ((x | (1<<s))>>v & 1))
               for x in submasks(rest))


def actual_minors(n, weights):
    pairs = masks(n)
    ind = {p:i for i,p in enumerate(pairs)}
    def ix(a,b):
        return ind[tuple(sorted((a,b)))]
    initial = ((1<<n)-1, tuple(weights))
    seen, todo = {initial}, [initial]
    def enqueue(state):
        if state not in seen:
            seen.add(state)
            todo.append(state)
    while todo:
        active, ws = todo.pop()
        for i,w in enumerate(ws):
            if w:
                nxt = list(ws); nxt[i] -= 1
                enqueue((active, tuple(nxt)))
        for v in vertices(active):
            ns = [u for u in vertices(active) if u != v and ws[ix(u,v)]]
            new = list(ws)
            for u in ns:
                new[ix(u,v)] = 0
            enqueue((active^(1<<v), tuple(new)))
            if len(ns) == 2:
                a,b = ns
                new[ix(a,b)] += min(ws[ix(a,v)], ws[ix(b,v)])
                enqueue((active^(1<<v), tuple(new)))
    return seen


def model_minors(n, weights):
    pairs = masks(n)
    ind = {p:i for i,p in enumerate(pairs)}
    full = (1<<n)-1
    result = set()
    for B in submasks(full):
        for W in submasks(full ^ B):
            active = B | W
            possible = [(u,v,w) for (u,v),w in zip(pairs, weights)
                        if w and active>>u&1 and active>>v&1]
            # Keep full parallel bundles; reducing their weights is unnecessary
            # before a series/parallel capacity lower-bound test.
            for choice in range(1<<len(possible)):
                es = [e for j,e in enumerate(possible) if choice>>j&1]
                adj = adj_from_edges(n, [(u,v) for u,v,w in es])
                caps = defaultdict(int)
                valid = True
                for u,v,w in es:
                    if B>>u&1 and B>>v&1:
                        caps[(u,v)] += w
                for C in comps(adj, W):
                    near = 0
                    for u in vertices(C):
                        near |= adj[u] & B
                    if near.bit_count() != 2:
                        valid = False
                        break
                    s,t = vertices(near)
                    # No direct s-t edge in this individual component network.
                    local = [e for e in es if ((C>>e[0]&1) or (C>>e[1]&1))
                             and (C|near)>>e[0]&1 and (C|near)>>e[1]&1]
                    nadj = adj_from_edges(n, [(u,v) for u,v,w in local])
                    if not network_ok(nadj,C,s,t):
                        valid = False
                        break
                    caps[(s,t)] += terminal_cap(local,C|near,s,t)
                if not valid:
                    continue
                keys = sorted(caps)
                for vals in product(*(range(caps[k]+1) for k in keys)):
                    target = [0]*len(pairs)
                    for k,w in zip(keys,vals):
                        target[ind[k]] = w
                    result.add((B,tuple(target)))
    return result


def smoothing_only(n, es, s, t):
    pairs = masks(n)
    ind = {p:i for i,p in enumerate(pairs)}
    def ix(a,b):
        return ind[tuple(sorted((a,b)))]
    ws = [0]*len(pairs)
    for a,b,w in es:
        ws[ix(a,b)] = w
    @lru_cache(maxsize=None)
    def rec(active, ws):
        if active == (1<<s)|(1<<t):
            return {ws[ix(s,t)]}
        out = set()
        for v in vertices(active & ~((1<<s)|(1<<t))):
            ns = [u for u in vertices(active) if u!=v and ws[ix(u,v)]]
            if len(ns) != 2:
                continue
            a,b = ns
            new = list(ws)
            new[ix(a,b)] += min(ws[ix(a,v)], ws[ix(b,v)])
            new[ix(a,v)] = new[ix(b,v)] = 0
            out |= rec(active^(1<<v),tuple(new))
        return out
    return rec((1<<n)-1,tuple(ws))


def run():
    families = names = 0
    for n in range(2,61):
        for _ in range(80):
            names += laminar_names(random_laminar(n), n)
            families += 1
    print('laminar families:', families, 'distinct names checked:', names, flush=True)
    matrices = valid = 0
    for A0,B0 in [((2,2),(2,2)),((1,3),(3,1)),((2,1,1),(1,2,1)),
                  ((1,1,1,1),(2,2)),((2,1),(1,2)),((3,),(3,))]:
        A,B = block_list(A0),block_list(B0)
        for bits in range(1<<(len(A)*len(B))):
            matrices += 1
            valid += block_shuffle(A,B,bits)
    print('block matrices:', matrices, 'monotone valid and decoded:', valid, flush=True)
    network_cases = smoothable = 0
    for n in range(2,6):
        ps = masks(n)
        for choice in range(1<<len(ps)):
            es = [(a,b,1+RNG.randrange(3)) for i,(a,b) in enumerate(ps) if choice>>i&1]
            adj = adj_from_edges(n, [(a,b) for a,b,w in es])
            cond = network_ok(adj,((1<<n)-1)^3,0,1)
            caps = smoothing_only(n,es,0,1)
            # Pure smoothing may end at two isolated terminals only at n=2.
            actual = bool(caps and max(caps)>0)
            assert cond == actual, (n,es,cond,caps)
            if cond:
                cap = terminal_cap(es,(1<<n)-1,0,1)
                assert caps == {cap}, (es,cap,caps)
                smoothable += 1
            network_cases += 1
    print('terminal networks:',network_cases,'smoothable and mincut-preserving:',smoothable,flush=True)
    total_minor_states = 0
    trials = 0
    for n,reps in [(3,24),(4,24),(5,30)]:
        ps = masks(n)
        for _ in range(reps):
            keep = set(RNG.sample(range(len(ps)),RNG.randint(n-1,min(len(ps),6))))
            weights = [RNG.randint(1,2) if i in keep else 0 for i in range(len(ps))]
            while sum(weights)>10:
                i=RNG.choice([j for j,w in enumerate(weights) if w==2]);weights[i]=1
            old = actual_minors(n, weights)
            new = model_minors(n, weights)
            assert old == new, (n,weights,len(old),len(new),next(iter(old^new),None))
            trials += 1
            total_minor_states += len(old)
    print('full labeled minor sets:',trials,'states:',total_minor_states,flush=True)
    # A two-occurrence bundle through an unavoidable internal articulation.
    # Ordinary internally vertex-disjoint topological paths do not suffice.
    n=5; ps=masks(n)
    edges={(0,2):1,(0,3):1,(2,4):1,(3,4):1,(1,4):2}
    ws=[edges.get(p,0) for p in ps]
    target=tuple(2 if p==(0,1) else 0 for p in ps)
    assert (3,target) in actual_minors(n,ws)
    assert (3,target) in model_minors(n,ws)
    print('multi-smoothing articulation example: PASS')


if __name__ == '__main__':
    run()
