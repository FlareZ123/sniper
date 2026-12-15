#!/usr/bin/env python3
"""Independent finite diagnostic for the two-port minimum-shore star proof.

The proof is analytic; this enumerates minimal local degrees for h=3,4,
all original passive matchings/signs, the virtual sign in both phase
sectors, and rigid-B / flexible types. Larger local degrees only increase
the component-budget lower bound. No claim about enumerating full graphs.
"""
import itertools as it
from collections import Counter


def matchings(vs):
    if not vs:
        yield ()
        return
    a, *rest = vs
    yield from matchings(rest)
    for i, b in enumerate(rest):
        for r in matchings(rest[:i] + rest[i+1:]):
            yield ((a, b),) + r


def spin_options(types, lo, H, ds):
    opts = []
    for v, t in enumerate(types):
        target = H if v == 0 else 1-H
        if lo == 1:
            if t == 2:
                opts.append((0,))
            else:
                opts.append((2 if target == t else -2,))
        elif t == 2:
            opts.append((-2, 2))
        elif target == t:
            opts.append((0,))
        elif ds[v] >= 4:
            opts.append((-4, 4))
        else:
            return ()
    return it.product(*opts)


def constraints(h, ds, edges):
    n = h+1
    rows = []
    for mask in range(1, 1 << n):
        inds = [i for i in range(n) if mask >> i & 1]
        ins = [(a, b, s) for a,b,s in edges if mask >> a & 1 and mask >> b & 1]
        delta = max(4, sum(ds[i] for i in inds) - 2*len(ins))
        slack = delta - 2*(delta//4)
        ps = []
        sm = mask
        while True:
            b = sum(((sm >> a & 1) ^ (sm >> c & 1)) == s for a,c,s in ins)
            ps.append((sm, 2*b + slack))
            if sm == 0:
                break
            sm = (sm-1) & mask
        rows.append((mask, inds, slack, ps))
    return rows


def good(spins, rows):
    for mask, inds, slack, ps in rows:
        H = sum(abs(spins[i]) for i in inds)
        if slack-H >= -2:
            continue
        base = sum(spins[i] for i in inds)
        for sm, pen in ps:
            d = pen-base+2*sum(spins[i] for i in inds if sm >> i & 1)
            if d <= -4:
                return False
    return True


def local(h):
    n = h+1
    gen = [(0,i,0) for i in range(1,n)]
    hist = Counter()
    for ms in it.product((0,1), repeat=n):
        if ms[0] != h%2:
            continue
        # The two ports are 1,2. Other leaves have genuine degree >= h+1.
        gs = [h] + [2 if ms[i] else 3 for i in (1,2)] + [
            h+1+((ms[i]-h-1)%2) for i in range(3,n)]
        ds = [g+m+(i in (1,2)) for i,(g,m) in enumerate(zip(gs,ms))]
        assert min(ds) >= 4
        for pairs in matchings([i for i,m in enumerate(ms) if m]):
            for ss in it.product((0,1), repeat=len(pairs)):
                ed = gen + [(a,b,s) for (a,b),s in zip(pairs,ss)]
                rows = [constraints(h,ds,ed+[(1,2,z)]) for z in (0,1)]
                for ext in (0,1):
                    for sig0 in (0,1):
                        sig1 = sig0 ^ ext
                        for types in it.product((0,1,2), repeat=n):
                            # Low-one high reversal globally negates spins;
                            # the local lower bound is invariant under that.
                            if any(good(s,rows[sig1]) for s in spin_options(types,1,0,ds)):
                                hist['lo1'] += 1
                            elif any(good(s,rows[sig0]) for H in (0,1)
                                     for s in spin_options(types,0,H,ds)):
                                hist['lo0'] += 1
                            else:
                                raise AssertionError((h,ms,gs,ds,ed,ext,sig0,types))
    return hist


if __name__ == '__main__':
    expected = {3: {'lo1': 17904, 'lo0': 240}, 4: {'lo1': 73360, 'lo0': 512}}
    for h in (3,4):
        hist = local(h)
        assert hist == expected[h], (h, hist)
        print(f"PASS h={h} profiles={sum(hist.values())} {dict(hist)}")
