#!/usr/bin/env python3
"""Finite normal-space obstruction for binary relative ranks four and five.
Only the finite calculation; the reduction from affine gadgets is in the manuscript.
Python 3.10+, standard library only. Subspace masks include vector 0.
"""
import itertools as it
from collections import Counter, defaultdict
from functools import lru_cache


def dim(s):
    return s.bit_count().bit_length() - 1


def span_vectors(vs):
    s = {0}
    for v in vs:
        s |= {x ^ v for x in s}
    return sum(1 << x for x in s)


class Geometry:
    def __init__(self, k):
        self.k, self.n = k, 1 << k
        layers = [{1}]
        for _ in range(k):
            layer = set()
            for s in layers[-1]:
                for v in range(1, self.n):
                    if not s >> v & 1:
                        layer.add(self.extend(s, v))
            layers.append(layer)
        self.by_dim = [sorted(layer) for layer in layers]
        self.spaces = sum(self.by_dim[1:], [])
        self.supers = {s: [t for t in self.spaces if dim(t) < k and s & t == s]
                       for s in self.spaces}

    def vectors(self, s):
        while s:
            v = (s & -s).bit_length() - 1
            yield v
            s ^= 1 << v

    def extend(self, s, v):
        return s | sum(1 << (x ^ v) for x in self.vectors(s))

    @lru_cache(maxsize=250000)
    def span(self, ss):
        return span_vectors(v for s in ss for v in self.vectors(s))

    def join(self, ss):
        return self.span(tuple(sorted(set(ss))))

    def ann(self, s):
        return sum(1 << x for x in range(self.n)
                   if all((x & y).bit_count() % 2 == 0 for y in self.vectors(s)))

    def cosets(self, s):
        todo = (1 << self.n) - 1
        while todo:
            v = (todo & -todo).bit_length() - 1
            f = sum(1 << (v ^ x) for x in self.vectors(s))
            yield f
            todo ^= f

    def transvections(self):
        for i in range(self.k):
            for j in range(self.k):
                if i != j:
                    yield {s: sum(1 << (v ^ ((1 << j) if v >> i & 1 else 0))
                                  for v in self.vectors(s)) for s in self.spaces}


def weight_patterns(k, m, min_length, max_codim, min_codim=1):
    """All dimension multisets having candidate profiles of sizes m-3,m-2,
    whose union is all indices and whose intersection is empty."""
    full = (1 << m) - 1
    for ds in it.combinations_with_replacement(range(min_codim, max_codim + 1), m):
        w = [1 << (k - d) for d in ds]
        u, z = 0, full
        for l in range(max(min_length, m - 3), m - 1):
            for ix in it.combinations(range(m), l):
                if sum(w[i] for i in ix) == 1 << k:
                    b = sum(1 << i for i in ix)
                    u |= b
                    z &= b
        if u == full and z == 0:
            yield tuple(sorted(ds, reverse=True))


def exact_profiles(g, lengths, codims):
    """Exact cover of the 16 points, always branching on first uncovered point.
    Map sorted normal tuple to possible (normal, union-normal) of equal pairs.
    A separate existence key is kept even if no equal pair occurs."""
    flats = [(f, s) for d in codims for s in g.by_dim[d]
             for f in g.cosets(g.ann(s))]
    bypoint = [[z for z in flats if z[0] >> v & 1] for v in range(g.n)]
    profiles, counts = defaultdict(set), Counter()

    def dfs(todo, chosen):
        l = len(chosen)
        if todo == 0:
            if l not in lengths:
                return
            ss = tuple(sorted(s for f, s in chosen))
            if dim(g.join(ss)) != l - 1:
                return
            counts[l] += 1
            out = profiles[ss]
            for i, (f, s) in enumerate(chosen):
                for h, t in chosen[i+1:]:
                    if s == t:
                        vs = list(g.vectors(f | h))
                        normal = g.ann(span_vectors(v ^ vs[0] for v in vs))
                        out.add((s, normal))
            return
        if l >= max(lengths) or todo.bit_count() < min(lengths) - l:
            return
        v = (todo & -todo).bit_length() - 1
        for f, s in bypoint[v]:
            if f & todo == f and todo.bit_count() - f.bit_count() <= (max(lengths)-l-1)*(g.n//2):
                dfs(todo ^ f, chosen + [(f, s)])

    dfs((1 << g.n) - 1, [])
    return profiles, counts


def orbit_reps(g, profiles):
    maps, todo, reps = list(g.transvections()), set(profiles), []
    while todo:
        t = min(todo)
        todo.remove(t)
        reps.append(t)
        queue = [t]
        for s in queue:
            for f in maps:
                u = tuple(sorted(f[v] for v in s))
                if u in todo:
                    todo.remove(u)
                    queue.append(u)
    return reps


def cut_ok(g, ss, caps):
    return all(c <= caps[dim(t)] for t, c in Counter(
        t for s in ss for t in g.supers[s]).items())


def profile_obstruction(g, ss, caps, feasible, counts):
    """Use ALL possible profiles, so no search over profile subfamilies is needed.
    If a pair always cooccurs and has a unique union-normal even in this larger
    family, it merges in any actual affine gadget."""
    if not cut_ok(g, ss, caps):
        return True
    counts['cut'] += 1
    m = len(ss)
    full = (1 << m) - 1
    w = [1 << (g.k - dim(s)) for s in ss]
    u, z, active = 0, full, []
    for l in (m-3, m-2):
        for ix in it.combinations(range(m), l):
            if sum(w[i] for i in ix) != g.n:
                continue
            out = feasible(tuple(ss[i] for i in ix))
            if out is None:
                continue
            b = sum(1 << i for i in ix)
            active.append((b, out))
            u |= b
            z &= b
    if u != full or z != 0:
        return True
    counts['profiles'] += 1
    for i, j in it.combinations(range(m), 2):
        if ss[i] != ss[j] or any(((b >> i) ^ (b >> j)) & 1 for b, _ in active):
            continue
        normals = {q for b, out in active if b >> i & 1 for p, q in out if p == ss[i]}
        if len(normals) == 1:
            counts['merge'] += 1
            return True
    print('SURVIVOR', ss, [b for b, _ in active])
    return False


def rank4():
    g = Geometry(4)
    pats = set(weight_patterns(4, 7, 4, 4))
    assert len(pats) == 8 and all(4 not in p for p in pats)
    profiles, local_counts = exact_profiles(g, {4, 5}, [1, 2, 3])
    reps = orbit_reps(g, profiles)
    assert local_counts == {4:2730, 5:14700} and len(profiles) == 3255 and len(reps) == 7
    counts, tested = Counter(), set()
    for seed in reps:
        ds = Counter(map(dim, seed))
        for pat in sorted(pats):
            pd = Counter(pat)
            if ds - pd:
                continue
            choices = [list(it.combinations_with_replacement(g.by_dim[r], c))
                       for r, c in (pd-ds).items()]
            for ex in it.product(*choices):
                ss = tuple(sorted(seed + sum(ex, ())))
                if ss in tested:
                    continue
                tested.add(ss)
                assert profile_obstruction(g, ss, {1:1, 2:2, 3:4}, profiles.get, counts)
    print('k=4', len(pats), 'patterns;', len(reps), 'seeds;', len(tested), 'extensions;', dict(counts))
    assert counts == {'cut':34317, 'profiles':6, 'merge':6}


def rank5():
    g = Geometry(5)

    def quart(ss):
        return len(ss) == 4 and dim(g.join(ss)) == 3 and ss[0]^ss[1]^ss[2]^ss[3] == 0

    @lru_cache(maxsize=500000)
    def feasible(ss):
        """Necessary normal-space tests, with a SUPERSET of possible merger normals.
        The three profile types and the exhaustiveness of these tests are proved
        in the manuscript. A false positive is harmless."""
        cnt = Counter(map(dim, ss))
        if len(ss) not in (5, 6) or dim(g.join(ss)) != len(ss)-1:
            return None
        low = [s for s in ss if dim(s) == 2]
        high = [s for s in ss if dim(s) == 3]
        top = [s for s in ss if dim(s) == 4]
        result = set()
        if cnt == {2:3, 3:2}:
            a, b = high
            if a != b or dim(g.join(low)) != 3:
                return None
            c = a & g.join(low)
            if dim(c) != 2 or not quart(low+[c]):
                return None
            result.add((a, c))
            for p, q in it.combinations(low, 2):
                if p == q:
                    result.update((p, p&r) for r in low+[c] if r != p)
            return frozenset(result)
        if cnt == {2:3, 3:1, 4:2}:
            a, b = top
            h = high[0]
            if a != b or h&a != h:
                return None
            f = feasible(tuple(sorted(low+[h,h])))
            if f is None:
                return None
            return frozenset({(a,h)} | {(p,q) for p,q in f if dim(p)==2})
        if cnt != {2:2, 3:4}:
            return None
        a, b = low
        hs = Counter(high)
        if len(hs) == 2 and set(hs.values()) == {2}:
            h1, h2 = sorted(hs)
            if a != b:
                v = g.join(low)
                if dim(v) != 3:
                    return None
                c, d = h1&v, h2&v
                options = [(c,d)] if dim(c)==dim(d)==2 else []
            else:
                options = it.product([c for c in g.by_dim[2] if c&h1==c],
                                     [d for d in g.by_dim[2] if d&h2==d])
            for c,d in options:
                if not quart(low+[c,d]):
                    continue
                v = g.join(low+[c,d])
                if dim(h1&v)!=2 or dim(h2&v)!=2:
                    continue
                result.update([(h1,c),(h2,d)])
                if a==b:
                    assert c==d and c!=a
                    result.add((a,a&c))
            return frozenset(result) if result else None
        if len(hs)==4:
            if a!=b or dim(g.join(high))!=4 or high[0]^high[1]^high[2]^high[3]!=0:
                return None
            f = high[0]&high[1]&high[2]&high[3]
            if dim(f)!=1 or a&g.join(high)!=f:
                return None
            return frozenset([(a,f)])
        return None

    # Two GL(3,2) normal templates for four codim-two blocks spanning rank 3.
    base = [(15,15,51,51),(15,51,85,105)]
    assert all(quart(list(t)) for t in base)
    P,Q,R = set(),set(),set()
    for t in base:
        h=g.extend(t[0],8)
        P.add(tuple(sorted(list(t[1:])+[h,h])))
        a=g.extend(h,16)
        R.add(tuple(sorted(list(t[1:])+[h,a,a])))
        for i,j in ([(0,1),(0,2)] if t==base[0] else [(0,1)]):
            h1,h2=g.extend(t[i],8),g.extend(t[j],16)
            Q.add(tuple(sorted([v for z,v in enumerate(t) if z not in (i,j)]+[h1,h1,h2,h2])))
    # The exceptional Q with distinct rank-three normals is excluded analytically
    # from both patterns where Q is used as a seed (not from feasible()).
    assert all(feasible(t) is not None for t in P|Q|R)
    pats = [(4,4,3,3,2,2,2,2),(3,3,3,3,3,2,2,2),(3,3,3,3,2,2,2,2),(3,3,3,2,2,2,2,2)]
    assert set(pats)==set(weight_patterns(5,8,5,5,min_codim=2))
    counts,tested=Counter(),set()
    for ip,(pat,seeds) in enumerate(zip(pats,[R,Q,Q,P])):
        pd=Counter(pat)
        for seed in sorted(seeds):
            ds=Counter(map(dim,seed))
            assert not ds-pd
            hs=sorted(set(s for s in seed if dim(s)==3))
            choices=[]
            for r,c in (pd-ds).items():
                if r==3 and ip in (0,1,3):
                    assert c==1
                    # The repeated maximal normals and required omissions force
                    # the remaining rank-three index into an existing class.
                    choices.append([(h,) for h in hs])
                else:
                    choices.append(list(it.combinations_with_replacement(g.by_dim[r],c)))
            for ex in it.product(*choices):
                ss=tuple(sorted(seed+sum(ex,())))
                if ss in tested:
                    continue
                tested.add(ss)
                assert profile_obstruction(g,ss,{1:0,2:2,3:3,4:5},feasible,counts)
    print('k=5',len(pats),'patterns;',len(P),len(Q),len(R),'P/Q/R seeds;',len(tested),'extensions;',dict(counts))
    assert counts=={'cut':30915,'profiles':4,'merge':4}


if __name__ == '__main__':
    rank4()
    rank5()
    print('PASS: all rank-four and rank-five candidates excluded')
