#!/usr/bin/env python3
"""Integer-only rank-six shore cutoff, Agent 27. Python standard library.

Assumes 43 <= |U| <= 45 and maximum induced degree <= 35. Proves
84|U|-2e(U) >= 3003. See companion manuscript for derivation.
"""
from functools import lru_cache
from itertools import combinations
from math import comb


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


TRIPLES = tuple(combinations(range(9), 3))
PAIRS = tuple(combinations(range(9), 2))
PAIR_ID = {p: i for i, p in enumerate(PAIRS)}


@lru_cache(None)
def cross(a, x, y):
    """Upper bound W--(R1 union R2), via simultaneous compression."""
    assert 0 <= x <= 54 and 0 <= y <= 30
    point = [max(0, min(6, x - 6*i)) for i in range(9)]
    p, q = min(y, 15), max(0, y-15)
    scores = sorted((sum(point[i] for i in t)
                     + p*(0 in t and 1 in t)
                     + q*(0 in t and 2 in t) for t in TRIPLES), reverse=True)
    return sum(scores[:a])


def profiles(r):
    for x in range(r+1):
        for y in range(r-x+1):
            for z in range(r-x-y+1):
                for t in range(r-x-y-z+1):
                    yield x, y, z, t, r-x-y-z-t


def cap(l, q):
    """Full-neighbor cap from distance layer l into q."""
    return C(l, 6-q)*C(9-l, q)


def first_bound(m, a, rs):
    x, y, z, _, _ = rs
    r = sum(rs)
    W = min(a*(a-1), cross(a, x, y)+z)
    ER = 0
    g = []
    for l in range(1, 6):
        v = rs[l-1]
        g.append(sum(min(max(0, rs[q-1]-(q == l)), cap(l, q))
                     for q in range(1, 6)))
        ER += min(v*(v-1), v*cap(l, l))//2
        for q in range(l+1, 6):
            w = rs[q-1]
            ER += min(v*w, v*cap(l, q), w*cap(q, l))
    ER = min(ER, r*r//4)
    ww = [min(a*x, cross(a, x, 0)), min(a*y, cross(a, 0, y)), z, 0, 0]
    return min(m*a//2, a+W+ER, a+(a*r+W)//2,
               a+sum(2*w+min(v*h, v*a-w) for w,v,h in zip(ww,rs,g))//2)


def top_group_tables():
    """Enumerate all shifted triple families of sizes 15..18, exactly.

    A shifted family is an order ideal of coordinatewise order on triples.
    Include/exclude a pivot, removing its forced down/up-set from undecided.
    """
    down = [sum(1<<j for j,s in enumerate(TRIPLES)
                if all(x<=y for x,y in zip(s,t))) for t in TRIPLES]
    up = [sum(1<<j for j,s in enumerate(TRIPLES)
              if all(x>=y for x,y in zip(s,t))) for t in TRIPLES]
    full = (1<<len(TRIPLES))-1
    p1 = {a: [0]*10 for a in range(15, 19)}
    p2 = {a: [0]*37 for a in range(15, 19)}
    census = {a: 0 for a in range(15, 19)}

    @lru_cache(None)
    def pivot(mask):
        return max((i for i in range(len(TRIPLES)) if mask>>i&1),
                   key=lambda j: (mask&down[j]).bit_count()*(mask&up[j]).bit_count())

    def visit(mask, inc):
        a = inc.bit_count()
        if a > 18 or a+mask.bit_count() < 15:
            return
        if mask:
            j = pivot(mask)
            visit(mask&~down[j], inc|(mask&down[j]))
            visit(mask&~up[j], inc)
            return
        assert 15 <= a <= 18
        census[a] += 1
        d1, d2 = [0]*9, [0]*36
        for j,t in enumerate(TRIPLES):
            if inc>>j&1:
                for i in t:
                    d1[i] += 1
                for p in combinations(t,2):
                    d2[PAIR_ID[p]] += 1
        for d,table in ((d1,p1[a]),(d2,p2[a])):
            total = 0
            for i,v in enumerate(sorted(d,reverse=True),1):
                total += v
                table[i] = max(table[i], total)
    visit(full,0)
    assert all(census.values())
    return p1,p2,census


def refined(m,a,rs,p1,p2):
    x,y,z,t,u = rs
    r = sum(rs)
    W0 = min(a*(a-1),cross(a,x,y)+z)
    best = -1
    # b/c are the largest fixed-removal group sizes in layers 1/2.
    for b in range((x+5)//6,min(x,9)+1):
        w1 = min(cross(a,x,0),a*(x-b)+p1[a][b])
        for c in range((y+14)//15,min(y,36)+1):
            w2 = min(cross(a,0,y),7*(y-c)+p2[a][c])
            W = min(W0,w1+w2+z)
            E15 = min(x*u,4*u,b*u)
            E24 = min(y*t,10*t,c*t)
            E25 = min(y*u,30*u,5*min(c,6)*u)
            if u>=7:
                # At most five layer-2 vertices neighbor all layer-5 vertices.
                E25 = min(E25,y*u-max(0,y-5))
            E34 = min(z*t,z*cap(3,4),t*cap(4,3))
            E35 = min(z*u,z*cap(3,5),u*cap(5,3))
            E33 = min(z*(z-1),z*cap(3,3))//2
            E44 = min(t*(t-1),t*cap(4,4))//2
            E45 = min(t*u,t*cap(4,5),u*cap(5,4))
            E55 = min(u*(u-1),u*cap(5,5))//2
            LH = E15+E24+E25+E34+E35
            HH = min(E44+E45+E55,(t+u)**2//4)
            LL = E33
            ER = min(r*r//4,LH+HH+LL)
            upper = min(a+W+ER,a+(a*r+W)//2,a+a*(x+y+z)+HH,
                        a+W+LL+(a*(t+u)+LH)//2)
            best = max(best,upper)
    assert best >= 0
    return best


def main():
    p1,p2,census = top_group_tables()
    print('shifted triple family census:', census)
    for m in (43,44,45):
        elo = (84*m-3003)//2+1
        initial_max = final_max = checks = second = 0
        for a in range((2*elo+m-1)//m,36):
            for rs in profiles(m-a-1):
                v = first_bound(m,a,rs)
                checks += 1
                initial_max = max(initial_max,v)
                if v>=elo:
                    assert m==43 and a in p1, (m,a,rs,v)
                    second += 1
                    v = min(v,refined(m,a,rs,p1,p2))
                final_max = max(final_max,v)
                assert v<elo,(m,a,rs,v,elo)
        print(f'PASS m={m}, edge floor={elo}, first max={initial_max}, '
              f'final max={final_max}, profiles={checks}, refined={second}')


if __name__ == '__main__':
    main()
