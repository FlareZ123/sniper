#!/usr/bin/env python3
"""Independent exact coverage and neighbor audit of the frozen NTT output.

This verifies the finite reduction to the selected positive-rank certificates;
it does not infer actual congruence from a zero Tunnell residue.
"""

from collections import Counter
from math import isqrt, prod
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
STARTS = [0,34,1154,5,28,20,133,884,7995,16146,8783194,957317,7789,20308,129875,113099,5460]
EARLIER = [0,15,473,0,2,0,0,0,14,16,584,117,5,4,5,2,0]


def squarefree_part(n):
    assert n > 0
    result, divisor = 1, 2
    while divisor * divisor <= n:
        parity = 0
        while n % divisor == 0:
            n //= divisor
            parity ^= 1
        if parity:
            result *= divisor
        divisor += 1
    return result * n


def tunnell_count(m, c, j):
    count = 0
    for z in range(isqrt(m // j) + 1):
        left = m - j * z * z
        for x in range(isqrt(left // c) + 1):
            square = left - c * x * x
            y = isqrt(square)
            if y * y == square:
                count += (1 if x == 0 else 2) * (1 if y == 0 else 2) * (1 if z == 0 else 2)
    return count


def main():
    rows = [tuple(map(int, row.split())) for row in (HERE / 'windows.txt').read_text().splitlines()]
    assert len(rows) == len(set((k,n) for k,n,a,b in rows)) == 1253
    counts = Counter(k for k,n,a,b in rows)
    assert all(counts[k] == EARLIER[k] + 1 for k in range(1,17))
    assert all((k,STARTS[k],0,0) in rows for k in range(1,17))
    neighbors, ten_neighbors, decisions = set(), set(), []
    for k,n,a,b in rows:
        assert 1 <= k <= 16 and 1 <= n <= STARTS[k]
        assert a == 0 or a == squarefree_part(n-1)
        assert b == 0 or b == squarefree_part(n+k)
        if n == STARTS[k]:
            assert a == b == 0
            continue
        assert n > 1
        admissible = [x for x in (a,b) if x > 0]
        odd_sign = [x for x in admissible if x % 8 in (5,6,7)]
        chosen = min(odd_sign or admissible)
        assert chosen in (a,b)
        neighbors.add(chosen)
        decisions.append([k,n,chosen])
        if k == 10:
            original_choice = min(odd_sign) if odd_sign else 5465
            assert original_choice in (a,b)
            ten_neighbors.add(original_choice)
    assert len(neighbors) == 887 and len(ten_neighbors) == 584
    interior = {squarefree_part(n+i) for k,n in enumerate(STARTS[1:],1) for i in range(k)}
    boundary = {squarefree_part(x) for k,n in enumerate(STARTS[1:],1) for x in (n-1,n+k)}
    assert len(interior) == 130 and len(boundary) == 27
    boundary_counts = []
    for d in sorted(boundary):
        m,c = (d,2) if d % 2 else (d//2,4)
        a8, a32 = tunnell_count(m,c,8), tunnell_count(m,c,32)
        assert a8 != 2*a32
        boundary_counts.append([d,a8,a32])
    points = json.loads((HERE/'sims/run_minima_points48.json').read_text())
    assert len(points) == 50
    explicit = set()
    for d,ds,us in points:
        assert len(ds) == len(us) == 4 and min(ds+us) > 0
        assert d not in explicit and squarefree_part(d) == d and prod(ds) == d
        a,b,c,e = [di*ui*ui for di,ui in zip(ds,us)]
        assert a+b == c and a-b == e > 0
        legs = [a*a-b*b,2*a*b,a*a+b*b]
        assert min(legs) > 0 and legs[0]**2+legs[1]**2 == legs[2]**2
        assert legs[0]*legs[1] == 2*d*prod(us)**2
        explicit.add(d)
    d,x,y,z = 5465,-15376,-114508668,13
    assert y != 0 and y*y == x**3-d*d*x*z**4 and z > 0
    assert d not in explicit and squarefree_part(d) == d
    explicit.add(d)
    needed = interior | neighbors
    assert len(needed) == 951 and explicit <= needed
    analytic = sorted(needed-explicit)
    assert len(analytic) == 900
    assert all(squarefree_part(d) == d and d % 8 in (5,6,7) for d in analytic)
    original_four = {2195799,8783197,8783198,975911}
    assert original_four <= set(analytic)
    ten_explicit = {60119,1623246,5144919,8477399,5465}
    assert ten_explicit <= ten_neighbors
    ten_analytic = ten_neighbors-ten_explicit
    assert len(ten_analytic) == 579 and ten_analytic <= set(analytic)
    (HERE/'analytic-parts.txt').write_text(''.join(f'{d}\n' for d in analytic))
    (HERE/'ten-analytic-parts.txt').write_text(''.join(f'{d}\n' for d in sorted(ten_analytic)))
    report = {
        'window_count':len(rows), 'earlier_window_count':sum(EARLIER),
        'earlier_count_by_length':EARLIER[1:],
        'selected_neighbor_count':len(neighbors), 'interior_count':len(interior),
        'positive_parts':len(needed), 'explicit_parts':len(explicit), 'analytic_parts':len(analytic),
        'ten_selected_neighbor_count':len(ten_neighbors), 'ten_analytic_parts':len(ten_analytic),
        'original_four_analytic_parts_covered':sorted(original_four),
        'boundary_counts_D_A8_A32':boundary_counts,
        'windows_sha256':hashlib.sha256((HERE/'windows.txt').read_bytes()).hexdigest(),
        'selected_neighbor_decisions':decisions,
        'verdict':'PASS finite reduction; actual positivity of all analytic parts is a separate certificate obligation',
    }
    (HERE/'window-audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({key:value for key,value in report.items() if key != 'selected_neighbor_decisions'},indent=2))


if __name__ == '__main__':
    main()
