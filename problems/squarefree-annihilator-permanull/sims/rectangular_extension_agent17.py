#!/usr/bin/env python3
"""Exact seeded diagnostics for bounded-direction extension in odd finite fields.
No computation is a premise of the analytic theorem. Prime fields are tested.
"""
from itertools import combinations
from random import Random
from collections import defaultdict


def mul(f, v, p):
    g = defaultdict(int)
    for mask, a in f.items():
        for j, b in enumerate(v):
            if b and not (mask >> j & 1):
                g[mask | (1 << j)] += a * b
    return {m: a % p for m, a in g.items() if a % p}


def prod(rows, p):
    f = {0: 1}
    for v in rows:
        f = mul(f, v, p)
    return f


def masked(v, mask):
    return [x if mask >> i & 1 else 0 for i, x in enumerate(v)]


def rank(rows, p):
    a = [list(r) for r in rows]
    if not a:
        return 0
    i = 0
    for j in range(len(a[0])):
        pivot = next((t for t in range(i, len(a)) if a[t][j]), None)
        if pivot is None:
            continue
        a[i], a[pivot] = a[pivot], a[i]
        a[i] = [(x * pow(a[i][j], -1, p)) % p for x in a[i]]
        for t in range(i + 1, len(a)):
            c = a[t][j]
            a[t] = [(x - c*y) % p for x, y in zip(a[t], a[i])]
        i += 1
    return i


def projective(v, p):
    s = next((x for x in v if x), 0)
    return tuple(x * pow(s, -1, p) % p for x in v) if s else None


def mask(indices):
    return sum(1 << i for i in indices)


def fill(indices, cols, p):
    """Product of W forms equal to a nonzero scalar times this monomial."""
    if not indices:
        return []
    k = len(cols)
    a = indices[0]
    if not any(cols[a]):
        assert len(indices) == 1
        v = [0]*k
        v[a] = 1
        return [v]
    assert len(indices) >= 2
    pivot = next(t for t, x in enumerate(cols[a]) if x)
    def pair(j):
        v = [0]*k
        v[j] = 1
        v[a] = -cols[j][pivot]*pow(cols[a][pivot], -1, p) % p
        return v
    return [pair(indices[1])]*2 + [pair(j) for j in indices[2:]]


def extension(p, cols, omitted, rows, selected, singleton_rows):
    k = len(cols)
    groups = defaultdict(list)
    for j, col in enumerate(cols):
        groups[projective(col, p)].append(j)
    C = set(omitted)
    S = set()
    for typ, ids in groups.items():
        if typ is None:
            continue
        if len(ids) == 1:
            S.update(ids)
            C.update(ids)
            continue
        for j in ids:
            if len(C.intersection(ids)) >= 2:
                break
            C.add(j)
        remainder = set(ids)-C
        if len(remainder) == 1:
            C.update(remainder)
    O = set(range(k))-C
    c, o, s = mask(C), mask(O), mask(S)
    assert len(singleton_rows) == len(S)
    assert prod([masked(rows[i], s) for i in singleton_rows], p).get(s,0)
    wC = []
    for typ, ids in groups.items():
        inside = sorted(C.intersection(ids)-S)
        if typ is None:
            for i in inside:
                wC.extend(fill([i], cols, p))
        elif inside:
            wC.extend(fill(inside, cols, p))
    a = len(singleton_rows)
    assert len(wC) == len(C)-a
    assert prod([masked(rows[i], c) for i in singleton_rows]+wC, p).get(c,0)
    J = next(J for J in combinations(selected, len(O))
             if prod([masked(rows[i], o) for i in J], p).get(o,0))
    A = set(singleton_rows)
    D = set(J)|A
    J0 = set(J)-A
    target = prod([masked(rows[i], o) for i in J0], p)
    scalar = prod([masked(rows[i], c) for i in A]+wC, p)[c]
    target = {m: a*scalar%p for m,a in target.items()}
    total = defaultdict(int)
    candidates = []
    for t in range(len(A)+1):
        for T in combinations(sorted(A), t):
            F = D-set(T)
            pol = {m ^ c: v for m,v in prod([rows[i] for i in F]+wC,p).items() if m & c == c}
            if pol:
                candidates.append((F, pol))
            for i in T:
                pol = mul(pol, masked(rows[i], o), p)
            for m, v in pol.items():
                total[m] += (-1)**t*v
    assert {m:v%p for m,v in total.items() if v%p} == target
    assert candidates
    F, pol = candidates[0]
    mon = next(iter(pol))
    for typ, ids in groups.items():
        if typ is None:
            continue
        ids = sorted(O.intersection(ids))
        missing = [j for j in ids if not (mon >> j & 1)]
        if len(missing) != 1:
            continue
        j = next(j for j in ids if mon >> j & 1)
        newmon = mon ^ (1 << j)
        for i in F:
            if rows[i][j] and prod([rows[t] for t in F-{i}]+wC,p).get(c|newmon,0):
                F = F-{i}
                mon = newmon
                break
        else:
            raise AssertionError('coefficient expansion did not repair singleton deficit')
    wO = []
    for typ, ids in groups.items():
        missing = [j for j in ids if j in O and not(mon >> j & 1)]
        if typ is None:
            for j in missing:
                wO.extend(fill([j], cols,p))
        elif missing:
            wO.extend(fill(missing,cols,p))
    w = wC+wO
    assert len(F)+len(w) == k
    h = len(cols[0])
    for v in w:
        assert all(sum(x*col[t] for x,col in zip(v,cols))%p == 0 for t in range(h))
    assert prod([rows[i] for i in F]+w,p).get((1<<k)-1,0)
    nonzero_types = len(groups)-int(None in groups)
    assert len(w) <= len(C)+len(S)+nonzero_types
    return len(w), len(C), len(S)


def trial(p,k,h,rng):
    while True:
        pool = [tuple(rng.randrange(p) for _ in range(h)) for _ in range(rng.randrange(1,k+1))]
        cols = [tuple(rng.randrange(1,p)*x%p for x in rng.choice(pool)) for _ in range(k)]
        # Use actual scalar multiples, not independent coordinate scalars, for half the cases.
        if rng.randrange(2):
            cols = []
            for _ in range(k):
                v = rng.choice(pool); a = rng.randrange(1,p)
                cols.append(tuple(a*x%p for x in v))
        if rank(cols,p)==h:
            break
    d = rng.randrange(1,h+1)
    omitted = sorted(rng.sample(range(k),d))
    m = ((1<<k)-1)^mask(omitted)
    while True:
        rows = [[rng.randrange(p) for _ in range(k)] for _ in range(k-d)]
        if prod(rows,p).get(m,0):
            break
    selected = list(range(len(rows)))
    groups = defaultdict(list)
    for j,col in enumerate(cols):
        groups[projective(col,p)].append(j)
    S = sorted(ids[0] for typ,ids in groups.items() if typ is not None and len(ids)==1)
    s = mask(S)
    witness = next((list(J) for J in combinations(selected,len(S)) if prod([masked(rows[i],s) for i in J],p).get(s,0)), None)
    if witness is None:
        witness = []
        for j in S:
            v = [rng.randrange(p) for _ in range(k)]
            for t in S:
                v[t] = int(j==t)
            witness.append(len(rows)); rows.append(v)
    return extension(p,cols,omitted,rows,selected,witness)


def main():
    rng = Random(20261203)
    for p in (3,5,7):
        count=0; maxw=0; outside=0; singleton=0
        for k in range(3,10):
            for h in range(1,min(4,k)):
                for _ in range(12):
                    L,C,S = trial(p,k,h,rng)
                    count+=1; maxw=max(maxw,L); outside+=int(C<k); singleton+=int(S>0)
        print(f'F_{p}: {count} extension identities passed, {outside} with nonempty outside, {singleton} with singleton types, max degree {maxw}')


if __name__ == '__main__':
    main()
