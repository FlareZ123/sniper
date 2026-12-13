#!/usr/bin/env python3
"""Independent exact enumeration of minimal earlier witnesses for id_m.

Uses literal permutations and choices of omitted anchors, not the conflict-
union criterion used in the proof. Only increasing extras can participate in
an increasing occurrence. Equal gap indices are allowed and ties are ordered
by the extra index in both coordinates. No external libraries.
"""
from itertools import combinations, combinations_with_replacement
from functools import lru_cache


@lru_cache(None)
def earlier(m, ps):
    r = len(ps)
    if r > m:
        return False
    # Construct total position and value orders on distinct points.
    # Anchor i is at (2*i+1,2*i+1), extra j at (2*x,2*y).
    # The second sort key distinguishes all points within a common gap.
    anchors = tuple(range(m))
    extras = tuple(range(m, m+r))
    def key(t, axis):
        if t < m:
            return (2*t+1, 0)
        return (2*ps[t-m][axis], t-m)
    pos = sorted(anchors + extras, key=lambda t: key(t,0))
    val = sorted(anchors + extras, key=lambda t: key(t,1))
    v = {t:i for i,t in enumerate(val)}
    marked = tuple(i for i,t in enumerate(pos) if t < m)
    for omit in combinations(anchors, r):
        gone = set(omit)
        alt = tuple(i for i,t in enumerate(pos) if t not in gone)
        if alt < marked and all(v[pos[a]] < v[pos[b]] for a,b in zip(alt,alt[1:])):
            return True
    return False


def minimal(m, ps):
    return earlier(m, ps) and not any(
        earlier(m, sub)
        for k in range(1,len(ps))
        for sub in combinations(ps,k)
    )


def count(m,r):
    gaps = list(combinations_with_replacement(range(m+1),r))
    return sum(minimal(m,tuple(zip(xs,ys))) for xs in gaps for ys in gaps)


def main():
    for m in range(1,9):
        b2, b3 = count(m,2), count(m,3)
        expected = (0 if m < 2 else (m-2)*(m+11)//2)
        assert b2 == 2*(m-1) and b3 == expected, (m,b2,b3)
        print(m,b2,b3,flush=True)
        earlier.cache_clear()
    # Test the general constructive families on selected separated groups.
    for r in range(3,10):
        t=(r-1)//2
        L=t+1
        p=[(0,L)]
        u=L+1
        for i in range(t):
            ell=2 if r%2==0 and i==0 else 1
            p += [(u+ell,u)]*(ell+1)
            u += ell+1
        assert len(p)==r
        assert minimal(u,tuple(p)),(r,p,u)
        earlier.cache_clear()
    print('All checks passed.')


if __name__ == '__main__':
    main()
