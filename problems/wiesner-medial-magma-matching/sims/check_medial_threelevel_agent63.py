#!/usr/bin/env python3
"""Exact standard-library checker for Agent 63's 96-bin medial-magma bound."""
from fractions import Fraction

SCALE = 1_000_000
GRID = 192
RHS_SCALE = 1536
NU = 5_283_892

HEIGHTS = [
    2683092,2683091,2683091,2683091,2683091,2683091,2683091,2683091,2683091,2683091,2683091,2683091,
    2683091,2683091,2683091,2683091,2683091,2683091,2683089,2683089,2683089,2683089,2683089,2683089,
    2683089,2683089,2683088,2650939,2619188,2589638,2562048,2536239,2512044,2359733,2359733,2192602,
    2192602,2192568,2192565,2088641,2088641,2088641,2088641,2088641,2088641,2088641,2085984,2002342,
    1997251,1654888,1654851,1654845,1598625,1598625,1598625,1598603,1598603,1598603,1598594,1598590,
    1596566,1532138,1532129,1532127,1532118,1532118,1532118,1532118,1532118,1532118,1532118,1532118,
    1422920,1422920,1419611,1419611,1419611,1419610,1419610,1419610,1419610,1419610,1419610,1419610,
    1419610,1419610,1419610,1419610,1419610,1419610,1354607,1354607,1354607,1354607,1354607,1354607,
]

# (kind, t, s, w, cap, multiplier); for kind 3, cap is the third threshold.
ROWS = [
    (0,64,0,0,0,82269), (0,48,0,0,0,0),
    (1,27,0,0,0,16331), (1,28,0,0,0,29093), (1,29,0,0,0,38219),
    (1,30,0,0,0,44582), (1,31,0,0,0,48831), (1,32,0,0,0,51467),
    (1,34,0,0,0,0),
    (2,33,93,3,15,26584), (2,33,94,3,15,9824), (2,34,90,3,15,28387),
    (2,35,87,3,15,24408), (2,36,84,3,15,24408), (2,37,81,3,15,24461),
    (2,38,78,3,15,24461), (2,39,77,4,16,40967), (2,40,76,4,16,46351),
    (2,40,79,4,16,40967), (2,42,75,4,16,46351), (2,44,74,4,16,46351),
    (2,46,73,4,16,26061), (2,49,94,4,12,28997), (2,49,95,4,12,28997),
    (2,50,92,4,12,40170), (2,51,90,4,12,41372), (2,52,88,4,12,51428),
    (2,53,86,4,12,51428), (2,54,84,4,12,51428), (2,55,82,4,12,51463),
    (2,56,80,4,12,51463), (2,58,77,4,12,34328), (2,59,74,4,12,32225),
    (2,60,72,4,12,34336), (2,61,71,4,12,48358), (2,62,68,4,12,48358),
    (2,63,68,4,12,48358),
    (3,38,48,0,72,19425), (3,37,48,0,72,19425), (3,36,48,0,72,19425),
    (3,35,47,0,85,7505), (3,35,47,0,84,7505), (3,35,47,0,83,7541),
    (3,35,47,0,82,7541), (3,35,47,0,81,7541), (3,35,47,0,80,7541),
    (3,35,47,0,79,7541), (3,35,47,0,78,7541),
]


def coeff(row, i):
    kind, t, s, w, cap, _ = row
    lower = i - 1
    if kind == 0:
        return -GRID if i <= t else 0
    if kind == 1:
        return lower if t <= lower else 0
    if kind == 2:
        return (32*w if t <= lower else 0) + (32*(6-w) if s <= lower else 0)
    return (64 if t <= lower else 0) + (64 if s <= lower else 0) + (64 if cap <= lower else 0)


def bound(row):
    kind, t, _, _, cap, _ = row
    if kind == 0:
        return -384 if t == 64 else -192
    if kind == 1:
        return 672 - t
    if kind == 2:
        return 768 + 32*cap
    return 1280


def check_two_level(row):
    _, t, s, w, cap, _ = row
    for h in range(6):
        for l in range(6):
            if h*s + l*t >= 192 or h+l <= 1:
                continue
            if h == 0:
                assert l*w <= cap
            else:
                x = 6*(h-1) + w*l
                q = 36*(h-1) + w*w*l
                assert 12*x + x*x - q <= cap*x


def check_three_level(row):
    _, t, s, _, v, _ = row
    best = Fraction(0, 1)
    witness = None
    cases = 0
    for a in range(6):
        for b in range(6-a):
            for c in range(6-a-b):
                if a+b+c < 2 or a*t+b*s+c*v >= 192:
                    continue
                total = 2*a + 4*b + 6*c
                squares = 4*a + 16*b + 36*c
                maximum = 6 if c else 4 if b else 2
                assert total*total - squares <= 16*(total-maximum)
                ratio = Fraction(total*total-squares, 6*(total-maximum))
                cases += 1
                if ratio > best:
                    best, witness = ratio, (a,b,c)
    assert best == Fraction(8,3), (row, best, witness)
    assert witness == (0,2,1)
    assert 2*s+v < 192
    return cases


def main():
    assert len(HEIGHTS) == 96 and len(ROWS) == 48
    assert all(x >= 0 for x in HEIGHTS)
    assert all(HEIGHTS[i] >= HEIGHTS[i+1] for i in range(95))
    assert all(r[-1] >= 0 for r in ROWS)
    two = three = 0
    for row in ROWS:
        if row[0] == 2:
            check_two_level(row); two += 1
        elif row[0] == 3:
            three += check_three_level(row)
    assert sum(1 for r in ROWS if r[0] == 3) == 11

    for i in range(1,97):
        prefix = sum(HEIGHTS[:i])
        A = sum(row[-1]*coeff(row,i) for row in ROWS)
        assert 2*GRID*prefix + i*A >= i*GRID*NU, i

    bsum = sum(row[-1]*bound(row) for row in ROWS)
    wsq = sum(w*w for w in HEIGHTS)
    assert bsum == 1526297175
    assert wsq == 411860478548173
    objective = (Fraction(NU,SCALE) - Fraction(bsum,SCALE*RHS_SCALE)
                 - Fraction(wsq,192*SCALE*SCALE))
    expected = Fraction(411859638576827,192000000000000)
    old = Fraction(137237906028759,64000000000000)
    assert objective == expected
    assert objective > old > Fraction(15,7)
    print('PASS: 96 bins, 37 original rows, 11 sharp three-level rows, 96 dual bins')
    print('two-level rows:', two, 'three-level feasible count checks:', three)
    print('bsum:', bsum, 'wsq:', wsq)
    print('objective:', objective, '=', float(objective))
    print('improvement over A15:', objective-old, '=', float(objective-old))
    print('margin over 15/7:', objective-Fraction(15,7), '=', float(objective-Fraction(15,7)))


if __name__ == '__main__':
    main()
