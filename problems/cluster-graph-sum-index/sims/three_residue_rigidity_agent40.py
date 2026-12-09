#!/usr/bin/env python3
"""Exact population certificate for three-residue rigidity in odd quotients.
No integer-label bound; theorem's pivot lemma reduces to these finite supports.
Run with Python 3 (standard library only)."""


def population_lower(f):
    q = len(f)
    lower = [0] * q
    for i, a in enumerate(f):
        if a == 0:
            continue
        lower[2*i % q] = max(lower[2*i % q], 2*a-3)
        for j in range(i):
            b = f[j]
            if b:
                lower[(i+j) % q] = max(lower[(i+j) % q], a+b-1)
    return lower


def candidates(t, q, cap, outside):
    """All population profiles surviving elementary restricted/ordinary bounds.
    cap has the five separate main capacities at residues 0,...,4.
    outside is the total number of allowed colors in ALL other residues.
    """
    inv2 = (q+1)//2
    result = set()
    for r in sorted({s*inv2 % q for s in range(-4, 9)}):
        support = sorted({r} | {(m-r) % q for m in range(5)})
        maxes = []
        for x in support:
            d = 2*x % q
            bound = cap[d] if d < 5 else outside
            maxes.append((bound+3)//2)
        suffix = [0] * (len(support)+1)
        for i in range(len(support)-1, -1, -1):
            suffix[i] = suffix[i+1]+maxes[i]
        f = [0]*q

        def visit(i, left):
            if i == len(support):
                assert left == 0
                if f[r] >= 2:
                    lo = population_lower(f)
                    if (all(lo[j] <= cap[j] for j in range(5))
                            and sum(lo[5:]) <= outside):
                        result.add(tuple(f))
                return
            x = support[i]
            for k in range(max(2 if x == r else 0, left-suffix[i+1]),
                           min(maxes[i], left)+1):
                f[x] = k
                visit(i+1, left-k)
            f[x] = 0

        visit(0, t)
    return result


def main():
    # q=21 represents all odd q>=21 by the no-wrap integer interval [-8,12].
    orders = (7, 9, 11, 13, 15, 17, 19, 21)
    total_cases = 0
    for q in orders:
        print('order', q)
        for t in range(11, 17):
            anchors = cases = profiles = 0
            # Reverse the anchor progression if necessary, so a>=c.
            for a in range(1, t-1):
                for b in range(1, t-a):
                    c = t-a-b
                    if a < c:
                        continue
                    f = (a,b,c) + (0,)*(q-3)
                    lo = population_lower(f)[:5]
                    slack = 3*t-5-sum(lo)
                    if slack < 0:
                        continue
                    anchors += 1
                    assert slack in (0,1)
                    for extra in range(6) if slack else (-1,):
                        cap = lo[:]
                        outside = int(extra == 5)
                        if 0 <= extra < 5:
                            cap[extra] += 1
                        # Ensures at least three vertices outside any pivot fiber.
                        assert max(cap) <= 2*t-9
                        profiles_here = candidates(t,q,cap,outside)
                        # Unique population; no earlier sum-index values needed.
                        assert profiles_here == {f}, (q,t,a,b,c,extra,profiles_here)
                        # At least one endpoint has a saturated self and adjacent
                        # cross palette, with both fibers of size >=2.
                        assert ((a>=2 and b>=2 and cap[0]==2*a-3
                                 and cap[1]==a+b-1)
                                or (c>=2 and b>=2 and cap[4]==2*c-3
                                    and cap[3]==b+c-1))
                        cases += 1
                        profiles += len(profiles_here)
            print(t, anchors, cases, profiles)
            total_cases += cases
    assert total_cases == 632
    print('PASS:', total_cases, 'capacity cases; unique profile and saturated endpoint in each')


if __name__ == '__main__':
    main()
