"""Exact periodic three-line rank-three exchange examples (stdlib only).

All rows contain the same literal point O, so no non-null swap can move O.
The two remaining entries must have distinct colors.  The first s rows
hold unique moving a_i and anchor d_i.  Optional fixed free row holds a
cap-one P (color 3) and an outside label (color 0).  It may participate
in any legal swap, including one moving P.
"""
from itertools import combinations


def instance(s, free=False):
    colors = tuple(i % 3 for i in range(s)) + tuple((i + 1) % 3 for i in range(s))
    x = tuple(tuple(sorted((i, s+i))) for i in range(s))
    y = tuple(tuple(sorted(((i-1)%s, s+i))) for i in range(s))
    if free:
        colors += (3, 0)
        x += ((2*s, 2*s+1),)
        y += ((2*s, 2*s+1),)
    return colors, x, y


def swapped(x, c, i, a, j, b):
    assert i != j and a in x[i] and b in x[j] and a != b
    assert b not in x[i] and a not in x[j]
    u = tuple(sorted((set(x[i])-{a})|{b}))
    v = tuple(sorted((set(x[j])-{b})|{a}))
    if c[u[0]] == c[u[1]] or c[v[0]] == c[v[1]]:
        return None
    z = list(x)
    z[i], z[j] = u, v
    return tuple(z)


def odd_path(rows, moving, anchors):
    """Cycle rows in cyclic order, distinct moving labels with periodic colors."""
    n = len(rows)
    assert n % 6 == 3
    j = (n-1)//2
    yield rows[0], anchors[0], rows[j], moving[j]
    for t in range(1, j+1):
        yield rows[0], moving[j+t-1], rows[j+t], moving[j+t]
        if t < j:
            yield rows[0], moving[t-1], rows[t], moving[t]
    yield rows[0], moving[j-1], rows[j], anchors[0]


def route(s, free=False):
    c,x,y = instance(s, free)
    if s % 6 == 3:
        moves = list(odd_path(list(range(s)),list(range(s)),list(range(s,2*s))))
    else:
        moves = [(0,0,3,3)]
        # Same-color swap splits residual cycle into two odd cycles.
        for rows,moving in [([3,1,2],[0,1,2]),([0]+list(range(4,s)),[3]+list(range(4,s)))]:
            moves += list(odd_path(rows,moving,[s+i for i in rows]))
    for i,a,j,b in moves:
        x = swapped(x,c,i,a,j,b)
        assert x is not None, (s,i,a,j,b)
    assert x == y
    assert len(moves) == s + (s % 6 == 0)
    return len(moves)


def neighbors(x,c):
    for i,j in combinations(range(len(x)),2):
        for a in x[i]:
            for b in x[j]:
                y=swapped(x,c,i,a,j,b)
                if y is not None:
                    yield y


def ball(x,c,h):
    seen={x};front={x};counts=[1]
    for _ in range(h):
        nxt={y for z in front for y in neighbors(z,c)}-seen
        seen |= nxt;front=nxt;counts.append(len(seen))
    return seen,counts


if __name__ == '__main__':
    for s in range(3,301,3):
        for free in (False,True):
            route(s,free)
    print('PASS 200 literal odd/even paths through s=300')
    for free in (False,True):
        c,x,y=instance(6,free)
        a,na=ball(x,c,3);b,nb=ball(y,c,3)
        assert a.isdisjoint(b)
        print('PASS exact distance 7, free=',free,'balls',na,nb)
