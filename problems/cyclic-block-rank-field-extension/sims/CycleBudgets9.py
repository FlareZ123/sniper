"""Independent exact GF(2) frame-reachability oracle for CycleBudgets9.

Maps are tuples of columns encoded as binary integers. The oracle enumerates
frames, not the padding/merging construction used by the theorem.
"""
from itertools import product
from functools import lru_cache


def rank(cols):
    piv = {}
    for x in cols:
        while x:
            p = x.bit_length() - 1
            if p in piv:
                x ^= piv[p]
            else:
                piv[p] = x
                break
    return len(piv)


def apply(A, x):
    y = 0
    for a in A:
        if x & 1:
            y ^= a
        x >>= 1
    return y


def compose(A, B):
    return tuple(apply(A, b) for b in B)


def eye(t):
    return tuple(1 << j for j in range(t))


@lru_cache(None)
def maps(t, u):
    return tuple(product(range(1 << t), repeat=u))


@lru_cache(None)
def frames(r, t):
    return tuple(v for v in maps(r, t) if rank(v) == t)


@lru_cache(None)
def transitions(r, t, u, M, b):
    # A left inverse U_i with U_i V_i = I and U_i V_{i+1} = M
    # exists iff appending [I M] as new rows preserves rank.  In that
    # event the rank of the discrepancy is rank([V_i V_{i+1}])-t.
    out = []
    for v in frames(r, t):
        mask = 0
        for j, w in enumerate(frames(r, u)):
            base = rank(v + w)
            if base - t > b:
                continue
            aug = tuple(x | (y << r) for x, y in zip(v + w, eye(t) + M))
            if rank(aug) == base:
                mask |= 1 << j
        out.append(mask)
    return tuple(out)


def step(mask, adj):
    dest = 0
    while mask:
        low = mask & -mask
        dest |= adj[low.bit_length() - 1]
        mask ^= low
    return dest


def oracle(r, ts, Ms, bs):
    # WLOG fix the first frame by a simultaneous invertible ambient change.
    start = 1 << frames(r, ts[0]).index(eye(ts[0]))
    current = start
    for i, t in enumerate(ts):
        u = ts[(i+1) % len(ts)]
        current = step(current, transitions(r, t, u, Ms[i], bs[i]))
        if not current:
            return False
    return bool(current & start)


def invariants(ts, Ms):
    H = eye(ts[0])
    for M in Ms:
        H = compose(H, M)
    d = ts[0] - rank(tuple(x ^ y for x, y in zip(H, eye(ts[0]))))
    h = tuple(ts[(i+1) % len(ts)] - rank(M) for i, M in enumerate(Ms))
    q = tuple(t - d for t in ts)
    return d, h, q


def test(r, ts):
    k = len(ts)
    caps = tuple(r-t for t in ts)
    all_bs = tuple(product(*(range(c+1) for c in caps)))
    n = yes = minimum_checks = 0
    for Ms in product(*(maps(t, ts[(i+1) % k]) for i,t in enumerate(ts))):
        d, hs, qs = invariants(ts, Ms)
        best = None
        totals = set()
        for bs in all_bs:
            S = sum(bs)
            pred = all(h <= b and q+b <= S for h,q,b in zip(hs,qs,bs))
            got = oracle(r, ts, Ms, bs)
            assert got == pred, (r, ts, Ms, bs, got, pred)
            n += 1
            yes += got
            if got:
                best = S if best is None else min(best, S)
                totals.add(S)
        lo = max(sum(hs), max(h+q for h,q in zip(hs,qs)), (sum(qs)+k-2)//(k-1))
        uniform = all(h <= c for h,c in zip(hs,caps)) and sum(caps) >= r-d
        assert (best is not None) == uniform, (r,ts,Ms)
        if uniform:
            assert best == lo, (r,ts,Ms,best,lo)
            assert totals == set(range(lo, sum(caps)+1))
            minimum_checks += 1
    return n, yes, minimum_checks


if __name__ == '__main__':
    cases = [(2,(1,1)),(2,(1,2)),(2,(2,2)),(2,(1,1,1,1)),
             (3,(1,1)),(3,(1,2)),(3,(2,2)),(3,(1,1,1)),
             (3,(1,1,2)),(3,(1,2,2)),(3,(2,2,2)),(3,(1,2,1,2))]
    counts = [0,0,0]
    for r,ts in cases:
        c = test(r, ts)
        counts = [a+b for a,b in zip(counts,c)]
        print(r, ts, *c, flush=True)
    print('PASS budget decisions, feasible, minimum checks:', *counts)
