#!/usr/bin/env python3
"""Constructive star-core sufficient condition for (1,2,2,2,2)-packing.

Standard-library only. Color 0 is radius one; colors 1..4 radius two.
The algorithm accepts star-normal-form inputs, then checks the exact
weighted quotient condition for its chosen C5 transversal and base words.
A rejection is NOT a noncolorability certificate.
"""
from collections import defaultdict, deque
from itertools import permutations, product, combinations
from random import Random

P = (1, 2, 3, 4)
PERMS = tuple(permutations(P))


def require(test, message):
    if not test:
        raise ValueError(message)


def adjacency(edges, vertices=()):
    g = {v: set() for v in vertices}
    for u, v in edges:
        require(u != v, 'loop')
        g.setdefault(u, set()).add(v)
        g.setdefault(v, set()).add(u)
    return g


def components(g):
    unseen = set(g)
    ans = []
    while unseen:
        root = min(unseen)
        unseen.remove(root)
        todo, comp = [root], [root]
        while todo:
            u = todo.pop()
            for v in sorted(g[u] & unseen):
                unseen.remove(v)
                todo.append(v)
                comp.append(v)
        ans.append(sorted(comp))
    return ans


def verify(g, c):
    assert set(g) == set(c) and all(x in range(5) for x in c.values())
    for u in g:
        assert all(c[u] != c[v] for v in g[u]), (u, 'adjacency')
        if c[u]:
            assert all(v == u or c[v] != c[u]
                       for w in g[u] for v in g[w]), (u, 'distance two')
    return True


def core_order(cg, comp):
    ends = [v for v in comp if len(cg[v]) < 2]
    cyc = not ends
    v = min(ends or comp)
    order, seen = [], set()
    while v not in seen:
        order.append(v)
        seen.add(v)
        nxt = sorted(cg[v] - seen)
        if not nxt:
            break
        v = nxt[0]
    assert len(order) == len(comp)
    return order, cyc


def cycle_word(n):
    # All n>=6 are 3a+4b; n=3,4 also allowed.
    for b in range(n // 4 + 1):
        if (n - 4*b) % 3 == 0:
            return [1, 2, 3] * ((n - 4*b)//3) + [1, 2, 3, 4] * b
    raise ValueError('cycle length five needs a zero')


def star_core_color(g):
    """Return verified coloring, or raise ValueError if sufficient test fails."""
    require(all(1 <= len(g[v]) <= 3 for v in g), 'degree range')
    D = {v for v in g if len(g[v]) == 3}
    low = set(g) - D
    require(all(g[v] <= D for v in low), 'low-degree vertices not independent')
    C = {v: g[v] & D for v in D}
    require(all(len(C[v]) <= 2 for v in D), 'not 2-saturated')
    mid = {m: tuple(sorted(g[m])) for m in low if len(g[m]) == 2}
    leaves = {m: next(iter(g[m])) for m in low if len(g[m]) == 1}
    Q = {v: set() for v in D}
    edge_mid = {}
    for m, (u, v) in mid.items():
        require((u, v) not in edge_mid, 'parallel selected connector')
        edge_mid[u, v] = m
        Q[u].add(v)
        Q[v].add(u)
    groups, group = [], {}
    private = defaultdict(list)
    for m, v in leaves.items():
        private[v].append(m)
    deferred = set()
    for comp in components(Q):
        if len(comp) == 1:
            v = comp[0]
            require(len(private[v]) == 1 and len(C[v]) == 2,
                    'not a private-leaf slot')
        else:
            require(2 <= len(comp) <= 4 and
                    sum(len(Q[v]) for v in comp) == 2*(len(comp)-1) and
                    max(len(Q[v]) for v in comp) == len(comp)-1 and
                    not any(private[v] for v in comp), 'Q not a star forest')
            if len(comp) == 4:
                deferred.add(next(v for v in comp if len(Q[v]) == 3))
        k = len(groups)
        groups.append(comp)
        for v in comp:
            group[v] = k
    core, comp_id = [], {}
    for comp in components(C):
        if len(comp) == 1:
            require(comp[0] in deferred, 'isolated non-hub')
            continue
        order, cyc = core_order(C, comp)
        k = len(core)
        core.append((order, cyc))
        for v in order:
            comp_id[v] = k
    five = [k for k, (vs, cyc) in enumerate(core) if cyc and len(vs) == 5]
    # Hall matching: each 5-cycle has five slots, each group at most three.
    owner = {}
    def augment(k, seen):
        for j in sorted({group[v] for v in core[k][0]}):
            if j in seen:
                continue
            seen.add(j)
            if j not in owner or augment(owner[j], seen):
                owner[j] = k
                return True
        return False
    for k in five:
        assert augment(k, set()), 'Hall contradiction'
    zero = {k: min(v for v in core[k][0] if group[v] == j)
            for j, k in owner.items()}
    c = {}
    for k, (order, cyc) in enumerate(core):
        if k in zero:
            z = zero[k]
            c[z] = 0
            c.update(zip([v for v in order if v != z], P))
        else:
            word = cycle_word(len(order)) if cyc else [P[i%3] for i in range(len(order))]
            c.update(zip(order, word))
    def palette(v):
        return {c[w] for w in C[v] | {v} if c[w]}
    def valid(u, v):
        if c[u] and c[v]:
            return c[u] != c[v]
        return len(palette(u) | palette(v)) <= 3
    # Internal Q edges are allowed if the selected base word already meets
    # their constraints. A common permutation cannot change that truth value.
    W = {k: [] for k in range(len(core))}
    for u, v in mid.values():
        if u in deferred or v in deferred:
            continue
        i, j = comp_id[u], comp_id[v]
        if i == j:
            require(valid(u, v), 'base word fails an internal Q edge')
            continue
        w = 2 if (not c[u] or not c[v]) and max(len(palette(u)), len(palette(v))) == 3 else 1
        W[i].append((j, w, u, v))
        W[j].append((i, w, v, u))
    # Reverse weighted-degeneracy order (parallel constraints counted).
    remaining, peel = set(W), []
    while remaining:
        k = min(remaining, key=lambda a: (sum(w for j,w,_,_ in W[a] if j in remaining), a))
        require(sum(w for j,w,_,_ in W[k] if j in remaining) <= 3,
                'weighted quotient not 3-degenerate')
        remaining.remove(k)
        peel.append(k)
    done = set()
    for k in reversed(peel):
        order = core[k][0]
        base = {v: c[v] for v in order}
        for perm in PERMS:
            c.update({v: 0 if not b else perm[b-1] for v,b in base.items()})
            if all(j not in done or valid(u,v) for j,_,u,v in W[k]):
                break
        else:
            raise AssertionError('permutation union bound contradicted')
        done.add(k)
    for h in sorted(deferred):
        ns = sorted(Q[h])
        zs = [v for v in ns if c[v] == 0]
        assert len(zs) <= 1
        forbidden = {c[v] for v in ns if c[v]}
        if zs:
            z = zs[0]
            t = min(set(P) - palette(z))
            forbidden.add(t)
            c[edge_mid[tuple(sorted((h,z)))]] = t
        c[h] = min(set(P) - forbidden)
    for m,(u,v) in mid.items():
        if m not in c:
            if c[u] and c[v]:
                assert c[u] != c[v]
                c[m] = 0
            else:
                c[m] = min(set(P) - palette(u) - palette(v))
    for m,v in leaves.items():
        c[m] = 0 if c[v] else min(set(P)-palette(v))
    verify(g,c)
    return c


def local_checks():
    # Exact counts for positive endpoint inequality and both orientations
    # of palette-union conditions (all possible palette sizes 2 and 3).
    n = 0
    for a,b in product(P,repeat=2):
        assert sum(p[a-1] == b for p in PERMS) == 6
        n += 1
    for r,s in [(2,2),(2,3),(3,2)]:
        for A,B in product(combinations(P,r),combinations(P,s)):
            bad = sum(len({p[a-1] for a in A} | set(B)) > 3 for p in PERMS)
            assert bad == (4 if r == s == 2 else 12)
            n += 1
    # Three-arm isolated center: zero-leaf palette two distinct labels,
    # other two leaves positive; choose its midpoint and center.
    for A in combinations(P,2):
        for b,c in product(P,repeat=2):
            t = min(set(P)-set(A))
            assert set(P)-{t,b,c}
            n += 1
    for k in list(range(3,5))+list(range(6,501)):
        w=cycle_word(k)
        assert len(w)==k and all(w[i]!=w[(i+d)%k] for i in range(k) for d in (1,2))
        n += 1
    return n


def example(cycles, paths, rng, dense=False):
    # Build C components. Path endpoints are centers of two-arm Q stars.
    # Cycle and path-internal vertices are slots for a single connector or leaf.
    edges, slots, centers, k_of = [], [], [], {}
    nxt = 0
    for k,n in enumerate(cycles+paths):
        vs = list(range(nxt,nxt+n)); nxt += n
        for v in vs:k_of[v]=k
        edges += list(zip(vs,vs[1:]))
        if k < len(cycles):
            edges.append((vs[-1],vs[0])); slots += vs
        else:
            centers += [vs[0],vs[-1]]; slots += vs[1:-1]
    def connect(u,v):
        nonlocal nxt
        edges.extend([(u,nxt),(v,nxt)]); nxt+=1
    rng.shuffle(slots)
    for h in centers:
        for _ in range(2):
            opts=[v for v in slots if k_of[v]!=k_of[h]]
            if not opts:return None
            v=rng.choice(opts);slots.remove(v);connect(h,v)
    # Random matching connectors between distinct core components.
    for _ in range(rng.randrange(len(slots)//2+1) if dense else rng.randrange(min(4,len(slots)//2)+1)):
        if not slots:break
        u=rng.choice(slots); opts=[v for v in slots if k_of[v]!=k_of[u]]
        if not opts:break
        v=rng.choice(opts);slots.remove(u);slots.remove(v);connect(u,v)
    rng.shuffle(slots)
    while len(slots)>=3 and rng.random()<0.9:
        h=nxt;nxt+=1
        for _ in range(3):connect(h,slots.pop())
    for v in slots:edges.append((v,nxt));nxt+=1
    return adjacency(edges)


def main():
    rng=Random(471203)
    n=local_checks()
    # 3 C5s joined to 5 isolated 3-stars; no matching component.
    # Independently randomize which star receives each slot.
    pure=0
    for _ in range(200):
        lens=[rng.choice([3,4,5,6,7,8,11,14]) for _ in range(rng.randrange(1,9))]
        edges=[];slots=[];nxt=0
        for k in lens:
            vs=list(range(nxt,nxt+k));nxt+=k;slots+=vs
            edges += [(vs[i],vs[(i+1)%k]) for i in range(k)]
        rng.shuffle(slots)
        while len(slots)>=3:
            h=nxt;nxt+=1
            for _ in range(3):
                v=slots.pop();edges += [(h,nxt),(v,nxt)];nxt+=1
        for v in slots:edges.append((v,nxt));nxt+=1
        star_core_color(adjacency(edges));pure+=1
    accepted=rejected=0
    for _ in range(600):
        cycles=[rng.choice([3,4,5,6,7,8,10,11]) for _ in range(rng.randrange(2,10))]
        paths=[rng.randrange(2,9) for _ in range(rng.randrange(5))]
        g=example(cycles,paths,rng,dense=True)
        if g is None:continue
        try:star_core_color(g);accepted+=1
        except ValueError as exc:
            assert str(exc) in ('weighted quotient not 3-degenerate', 'base word fails an internal Q edge')
            rejected+=1
    print(f'PASS local identities/templates={n}, pure-star cases={pure}, mixed accepted={accepted}, sufficient-condition rejections={rejected}')

if __name__ == '__main__':
    main()
