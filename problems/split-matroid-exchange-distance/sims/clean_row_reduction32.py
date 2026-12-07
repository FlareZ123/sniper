#!/usr/bin/env python3
"""Exact local certificates for the rank-three sparse-paving clean-row reduction.
All labels are actual elements; anonymous fillers may repeat without restriction.
Search is heuristic; independent literal-set replay is the proof. Optionally emit
kernel-decision modules for the existing ExchangeTwoRepeatCore soundness theorem.
"""
import argparse
import collections
from concurrent.futures import ProcessPoolExecutor
import hashlib
import itertools as I
import json
from pathlib import Path
import time


def bits(m):
    while m:
        v = m & -m
        yield v
        m -= v


def mask(xs):
    return sum(1 << x for x in xs)


def labels(m):
    return [v.bit_length() - 1 for v in bits(m)]


A = mask((0, 1, 2))
B2 = mask((0, 3, 4))
B3 = mask((3, 4, 5))


def fill_rows(marked):
    """All equality patterns of filler slots outside globally unique marks."""
    n = max(r.bit_length() for r in marked)
    rows = []

    def go(j, nf):
        if j == len(marked):
            yield tuple(rows)
            return
        r = marked[j]
        s = 3 - r.bit_count()
        for k in range(s + 1):
            for old in I.combinations(range(n, nf), k):
                f = mask(old) | mask(range(nf, nf + s - k))
                rows.append(r | f)
                yield from go(j + 1, nf + s - k)
                rows.pop()

    yield from go(0, n)


def low_profiles():
    # Both missing labels in one donor: select any third row.
    for rs in fill_rows((A, mask((3, 4)), 0)):
        yield rs, ()
    # Distinct donors, distinct filler pairs: no buffer needed.
    for rs in fill_rows((A, 1 << 3, 1 << 4)):
        if (rs[1] & rs[2]).bit_count() != 2:
            yield rs, ()
        else:
            # Saturated identical filler pair: global compatibility forces these bases.
            p = rs[1] & rs[2]
            yield rs, (p | 2, p | 4)
    # Identical donor filler pairs, but some outside row lacks at least one filler.
    for rs in fill_rows((A, 1 << 3, 1 << 4, 0)):
        p = rs[1] & rs[2]
        if p.bit_count() == 2 and p & rs[3] != p:
            yield rs, ()


def full_profiles():
    # All in one donor, or 2+1; the three-distinct-donor case is analytic.
    yield from fill_rows((A, B3))
    for i in range(3, 6):
        yield from fill_rows((A, B3 ^ (1 << i), 1 << i))


def pair_marked():
    """A=012, H=345, common bad a=0, H wants a and two unique labels."""
    for ds in ((2, 3, 4), (1, 2, 3)):
        marked = [A, mask((3, 4, 5))] + [0] * (max(ds) - 1)
        bl, nxt = [], 6
        for j in ds:
            if j == 1:
                bl.append(3)
            else:
                bl.append(nxt)
                marked[j] |= 1 << nxt
                nxt += 1
        bt = mask(bl)

        def go(rows, ht, nn):
            if len(ht) == 2:
                if sum(bool(rows[1] & (1 << a)) for a in ht) <= 1:
                    yield tuple(rows), bt, mask([0] + ht), ds, tuple(bl)
                return
            used = bt | 1 | mask(ht)
            for i, r in enumerate(rows):
                for x in bits(r & ~used):
                    a = x.bit_length() - 1
                    if not ht or a > ht[-1]:
                        yield from go(rows, ht + [a], nn)
                if i >= 2 and r.bit_count() < 3:
                    rr = list(rows)
                    rr[i] |= 1 << nn
                    yield from go(rr, ht + [nn], nn + 1)
            yield from go(list(rows) + [1 << nn], ht + [nn], nn + 1)

        yield from go(marked, [], nxt)


def pair_profiles():
    for marked, bt, ht, ds, bl in pair_marked():
        for rs in fill_rows(marked):
            F = frozenset(1 | (rs[j] ^ (1 << y)) for j, y in zip(ds, bl))
            K = set(rs) | {bt, ht}
            if F & K or any((a & b).bit_count() > 1 for a, b in I.combinations(F, 2)):
                continue
            yield rs, bt, ht, tuple(sorted(F))


def profiles():
    for rs, K in sorted(set(low_profiles()), key=lambda p: (len(p[0]), p)):
        yield 'Low', rs, (((0, B2),),), (3,), (), K
    for rs in sorted(set(full_profiles()), key=lambda p: (len(p), p)):
        yield 'Full', rs, (((0, B3),),), (3,), (), ()
    for rs, b, h, F in sorted(set(pair_profiles()), key=lambda p: (len(p[0]), p)):
        yield 'Pair', rs, (((0, b),), ((1, h),), ((0, b), (1, h))), (3, 3, 6), F, ()


def neighbors(s, F):
    for i, j in I.combinations(range(len(s)), 2):
        for x in bits(s[i] & ~s[j]):
            for y in bits(s[j] & ~s[i]):
                p, q = s[i] ^ x ^ y, s[j] ^ x ^ y
                if p in F or q in F:
                    continue
                z = list(s)
                z[i], z[j] = p, q
                yield (i, j, x, y, p, q), tuple(z)


def novel(p, F, K):
    return p not in K and all((p & f).bit_count() < 2 for f in F)


def find_mono(rs, targets, budget, F, K):
    seen, td = set(), dict(targets)

    def go(s, b):
        d = sum((t & ~s[i]).bit_count() for i, t in targets)
        if not d:
            return ()
        if (d + 1) // 2 > b or (s, b) in seen:
            return None
        seen.add((s, b))
        opts = []
        for i, t in targets:
            for x in bits(s[i] & ~t):
                for y in bits(t & ~s[i]):
                    for j, r in enumerate(s):
                        if j == i or x & r or not y & r or (j in td and y & td[j]):
                            continue
                        p, q = s[i] ^ x ^ y, r ^ x ^ y
                        if p in F or q in F:
                            continue
                        z = list(s)
                        z[i], z[j] = p, q
                        gain = 1 + (j in td and bool(x & td[j]))
                        opts.append((-gain, sum(novel(v, F, K) for v in (p, q)),
                                     (i, j, x, y, p, q), tuple(z)))
        for _, _, m, z in sorted(opts):
            p = go(z, b - 1)
            if p is not None:
                return (m,) + p
        return None

    return go(rs, budget)


def find_general(rs, targets, budget, F, K):
    seen = set()

    def lb(s):
        ds = [(t & ~s[i]).bit_count() for i, t in targets]
        if len(targets) == 1:
            return ds[0]
        (i, a), (j, b) = targets
        q0 = ((s[i] & ~a) & b).bit_count()
        q1 = ((s[j] & ~b) & a).bit_count()
        return max(max(ds), sum(ds) - min(q0, q1))

    def go(s, b):
        d = lb(s)
        if not d:
            return ()
        if d > b or (s, b) in seen:
            return None
        seen.add((s, b))
        opts = []
        for m, z in neighbors(s, F):
            ll = lb(z)
            if ll > b - 1:
                continue
            dd = sum((t & ~z[i]).bit_count() for i, t in targets)
            opts.append((ll, dd, sum(novel(v, F, K) for v in m[4:]), m, z))
        for _, _, _, m, z in sorted(opts):
            p = go(z, b - 1)
            if p is not None:
                return (m,) + p
        return None

    return go(rs, budget)


def certify(item):
    kind, rs, targets, budgets, initial, extra = item
    K = frozenset(rs) | frozenset(t for T in targets for _, t in T) | frozenset(extra)
    F0 = frozenset(initial)
    assert not K & F0 and all((a & b).bit_count() < 2 for a, b in I.combinations(F0, 2))
    assert len(rs) <= 7 and all(r.bit_count() == 3 and r.bit_length() <= 32 for r in K | F0)
    memo, nodes = {}, []

    def go(F):
        if F in memo:
            return memo[F]
        p = None
        for finder in (find_mono, find_general):
            for oi, (T, b) in enumerate(zip(targets, budgets)):
                p = finder(rs, T, b, F, K)
                if p is not None:
                    break
            if p is not None:
                break
        if p is None:
            raise RuntimeError((kind, rs, targets, tuple(sorted(F))))
        cand = sorted({v for m in p for v in m[4:] if v not in F and novel(v, F, K)})
        children = tuple(go(F | {v}) for v in cand)
        n = len(nodes)
        memo[F] = n
        moves = tuple(i + 8*j + 64*(x.bit_length()-1) + 2048*(y.bit_length()-1)
                      for i, j, x, y, _, _ in p)
        nodes.append((tuple(sorted(F)), oi, moves, children))
        return n

    root = go(F0)
    c = (kind, rs, targets, budgets, tuple(sorted(K)), initial, nodes, root)
    replay(c)
    return c


def replay(c):
    """Independent literal-set checker, without any witness-search assumptions."""
    kind, rs, targets, budgets, K, initial, nodes, root = c
    K = set(K)
    assert 0 <= root < len(nodes)
    for i, (F, oi, moves, ch) in enumerate(nodes):
        F = set(F)
        assert 0 <= oi < len(targets) and len(moves) <= budgets[oi]
        s = [set(labels(m)) for m in rs]
        visited = set()
        for m in moves:
            j, k, x, y = m % 8, m // 8 % 8, m // 64 % 32, m // 2048
            assert 0 <= j < len(s) and 0 <= k < len(s) and j != k
            assert x in s[j] - s[k] and y in s[k] - s[j]
            s[j] = s[j] - {x} | {y}
            s[k] = s[k] - {y} | {x}
            visited.update((mask(s[j]), mask(s[k])))
        assert all(mask(s[j]) == t for j, t in targets[oi]) and not visited & F
        for v in visited - K - F:
            if all(len(set(labels(v)) & set(labels(f))) <= 1 for f in F):
                assert any(0 <= j < i and set(nodes[j][0]) <= F | {v} for j in ch)
    assert set(nodes[root][0]) <= set(initial)


def emit(path, batch, idx):
    name = f'CleanRow32_{idx:04}'
    with (path / (name + '.lean')).open('w') as f:
        f.write('import ExchangeTwoRepeatCore\nopen ExchangeOneRepeat\nnamespace '+name+'\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n')
        for i, (_, rs, targets, budgets, K, F, nodes, root) in enumerate(batch):
            oo = '[' + ', '.join('ExchangeOneRepeat.fix [' + ', '.join(f'({j}, {labels(t)})' for j,t in T) + f'] {b}' for T,b in zip(targets,budgets)) + ']'
            nn = '#[\n' + ',\n'.join('  ⟨'+str(list(ff))+', '+str(ix)+', '+str(list(ms))+', '+str(list(ch))+'⟩' for ff,ix,ms,ch in nodes) + '\n]'
            f.write(f'def p{i} := ExchangeTwoRepeat.profile {[labels(r) for r in rs]} {oo} {[labels(r) for r in K]} {[labels(r) for r in F]} {nn} {root}\n')
            f.write(f'theorem c{i} : ExchangeTwoRepeat.check p{i} = true := by decide\n')
        f.write('def profiles : List ExchangeTwoRepeat.DagProfile := ['+', '.join('p'+str(i) for i in range(len(batch)))+']\n')
        f.write('theorem all_checked : profiles.all ExchangeTwoRepeat.check = true := by\n  simp [profiles, '+', '.join('c'+str(i) for i in range(len(batch)))+']\n')
        f.write('theorem sound (M : Packing) (p : ExchangeTwoRepeat.DagProfile) (hp : p ∈ profiles)\n    (hk : ∀ r ∈ p.known, M.bad r = false) (hf : ∀ r ∈ p.initial, M.bad r = true) :\n    ∃ o ∈ p.opts, Holds M p.rows o :=\n  ExchangeTwoRepeat.profile_sound M p (List.all_eq_true.mp all_checked p hp) hk hf\n#print axioms sound\nend '+name+'\n')
    return name


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('out', type=Path)
    ap.add_argument('--jobs', type=int, default=1)
    ap.add_argument('--group', choices=('Low','Full','Pair'))
    ap.add_argument('--offset', type=int, default=0)
    ap.add_argument('--limit', type=int)
    ap.add_argument('--lean', action='store_true')
    ap.add_argument('--batch-nodes', type=int, default=1200)
    a = ap.parse_args()
    ps = [p for p in profiles() if a.group is None or p[0] == a.group]
    ps = ps[a.offset:None if a.limit is None else a.offset+a.limit]
    a.out.mkdir(parents=True, exist_ok=True)
    print('profiles', dict(collections.Counter(p[0] for p in ps)), flush=True)
    t = time.time()
    dig = hashlib.sha256()
    totals, counts = collections.Counter(), collections.Counter()
    batch, size, modules = [], 0, []
    with ProcessPoolExecutor(max_workers=a.jobs) as ex, (a.out/'certificates.jsonl').open('wb') as f:
        for i,c in enumerate(ex.map(certify, ps, chunksize=1)):
            n = len(c[-2]); kind = c[0]
            counts[kind] += 1; totals[kind] += n
            line = (json.dumps(c, separators=(',',':'))+'\n').encode()
            dig.update(line); f.write(line)
            if a.lean:
                if batch and size+n > a.batch_nodes:
                    modules.append(emit(a.out,batch,len(modules))); batch=[]; size=0
                batch.append(c); size += n
            if i % 500 == 499:
                print(i+1, 'nodes', sum(totals.values()), 'sec', round(time.time()-t,1), flush=True)
    if batch:
        modules.append(emit(a.out,batch,len(modules)))
    (a.out/'modules.txt').write_text('\n'.join(modules)+'\n')
    print('PASS',dict(counts),'nodes',dict(totals),'modules',len(modules),'sha256',dig.hexdigest(),'sec',round(time.time()-t,1),flush=True)

if __name__ == '__main__':
    main()
