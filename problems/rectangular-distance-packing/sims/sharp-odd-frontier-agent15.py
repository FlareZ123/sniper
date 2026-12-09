#!/usr/bin/env python3
"""Explicit sharp-frontier packings for odd width and even length.
No dependencies. E and O are the even-row and odd-row column masks.
"""


def defect(a, r):
    return sum(1 << j for j in range(a)
               if (j < r and (r-1-j) % 2 == 0)
               or (j > r+1 and (j-r-2) % 2 == 0))


def wave(a, r):
    """a-1 consecutive no-hole coarse columns, start/end defect masks."""
    k = a-2
    intervals = [(abs(r-s), min(r+s, 2*k-r-s)) for s in range(k+1)]
    O = [sum(1 << j for j in range(lo, hi+1, 2)) for lo, hi in intervals]
    E = [defect(a, r)]
    for i in range(1, k+1):
        lo = min(intervals[i-1][0], intervals[i][0])
        hi = max(intervals[i-1][1], intervals[i][1])
        E.append(sum(1 << j for j in range(a)
                     if (j < lo and (lo-1-j) % 2 == 0)
                     or (j > hi+1 and (j-hi-2) % 2 == 0)))
    E.append(defect(a, k-r))
    return E, O


def construction(a, eps, c):
    m = a//2
    k = m-eps-2*c
    assert c >= 1 and k >= 0 and eps in (0, 1) and (a%2 or eps == 0)
    b = a*k+m
    assert (a*b)%2 == eps
    E, O = [], []
    for t in range(k+1):
        r = m-1 + ((k-t)%2 if a%2 == 0 else 0)
        Es, Os = wave(a, r)
        if t:
            # Separator: zero vertical edges, adjacent defect positions.
            assert abs(a-2-last_r-r) == 1
            O.append(0)
        if t == k:
            E.extend(Es[:m+1]); O.extend(Os[:m])
        else:
            E.extend(Es); O.extend(Os)
        last_r = r
    assert len(E) == b+1 and len(O) == b and E[-1] == 0
    return E, O


def verify(a, eps, c, E, O):
    b = len(O)
    U = (1 << a)-1
    assert len(E) == b+1 and E[-1] == 0
    assert E[0].bit_count() == a//2
    holes = a-E[0].bit_count()
    for s, o in enumerate(O):
        e, e2 = E[s:s+2]
        # Every coarse cell has at most one matching edge; the union of
        # disjoint bitmasks has all covered cells, no geometric assumptions.
        assert not (o & (o << 1))
        v = o | (o << 1)
        assert not (v & (e | e2)) and not (e & e2)
        assert not (e & (e << 1))
        prev = O[s-1] if s else 0
        assert not (prev & o)
        assert not ((prev | o) & (e | (e >> 1)))
        holes += a-(e | e2 | v).bit_count()
        assert (e | e2 | v) & ~U == 0
    total = sum(e.bit_count() for e in E)+sum(o.bit_count() for o in O)
    assert holes == a-eps-2*c
    assert 2*total == a*(b+1)-holes
    assert total == (a*b+1)//2+c
    assert b == a*(a//2-eps-2*c)+a//2
    # Direct original-distance check via physical bitmasks.
    cols = []
    for s, o in enumerate(O):
        cols.extend((sum(1 << (2*j) for j in range(a) if (E[s] >> j)&1),
                     sum(1 << (2*j+1) for j in range(a-1) if (o >> j)&1)))
    for i, mask in enumerate(cols):
        assert not mask & (mask << 2)
        if i:
            old = cols[i-1]
            assert not mask & (old | old << 1 | old >> 1 | old << 2 | old >> 2)
        if i >= 2:
            assert not mask & cols[i-2]
    return total


if __name__ == '__main__':
    cases = centers = 0
    for a in range(2, 65):
        for eps in range(1+a%2):
            for c in range(1, (a//2-eps)//2+1):
                E, O = construction(a, eps, c)
                centers += verify(a, eps, c, E, O)
                cases += 1
    print('PASS:', cases, 'sharp-frontier constructions;', centers, 'centers')
