#!/usr/bin/env python3
"""Independent Agent44 verification of the frozen Agent79 positive certificate.

This program reads the manuscript table, not the author's checker or its output.
It uses residue membership at every interval point, separate progression masks,
pairwise modular arithmetic, and exact rational/integer heft certificates.
"""
from collections import Counter
from fractions import Fraction
from hashlib import sha1
from itertools import combinations
from math import gcd
from pathlib import Path
import json
import re
import sys

SOURCE = (Path(sys.argv[1]) if len(sys.argv) > 1 else
          Path(__file__).resolve().parents[1] / 'im-results' / 'heft-below-one-agent79.md')
raw = SOURCE.read_bytes()
pin = sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest()
assert pin == '727ff3d7c4e910eba83794f45c4c0eb531087f6e', pin
rows = [tuple(map(int, row)) for row in re.findall(
    r'^\| (\d+) \| (\d+) \| (\d+) \| (\d+) \|$', raw.decode(), re.M)]
assert len(rows) == 56
moduli = [m for m, r, k, b in rows]
assert len(set(moduli)) == 56
assert set(moduli) == set(range(17, 136, 2)) - {21, 121, 125, 129}
assert all(m > 1 and m % 2 for m in moduli)

# Independent full-interval memberships: no reliance on a class-size formula.
owner = {}
masks = []
sizes = []
for m, r, declared_size, declared_ceiling in rows:
    assert 1 <= r <= m
    points = [x for x in range(1, 201) if (x-r) % m == 0]
    assert len(points) == declared_size >= 2
    assert points == list(range(r, 201, m))
    sizes.append(len(points))
    S = sum(1 << (x-1) for x in points)
    masks.append(S)
    for x in points:
        assert x not in owner, (x, owner[x], (m, r))
        owner[x] = (m, r)
    assert declared_ceiling == (100000+m-1)//m
assert set(owner) == set(range(1, 201))
assert sum(sizes) == 200 and min(sizes) == 2
assert sum(masks) == (1 << 200)-1
assert all(not (a & b) for a, b in combinations(masks, 2))

# A distinct CRT computation checks compatibility and first positive meeting.
incompatible = 0
meetings = []
for (m, r, _, _), (n, s, _, _) in combinations(rows, 2):
    g = gcd(m, n)
    if (r-s) % g:
        incompatible += 1
        continue
    modulus = n//g
    t = ((s-r)//g * pow(m//g, -1, modulus)) % modulus
    lcm = m*modulus
    x = (r+m*t-1) % lcm + 1
    assert x % m == r % m and x % n == s % n
    assert 200 < x <= lcm
    meetings.append(x)
assert incompatible == 209
assert len(meetings) == 1331 and min(meetings) == 202

heft = sum((Fraction(1, m) for m in moduli), Fraction())
ceiling_sum = sum((100000+m-1)//m for m in moduli)
assert ceiling_sum == 99834
assert heft <= Fraction(ceiling_sum, 100000) < 1
assert heft == Fraction(
    10782972696676838101927148441837033607917943764050372,
    10803742884885504674542311918118027341110377483537725)
assert 1-heft == Fraction(
    20770188208666572615163476280993733192433719487353,
    10803742884885504674542311918118027341110377483537725)

out = dict(
    status='PASS', frozen_git_blob=pin,
    interval=[1, 200], classes=56, minimum_modulus=min(moduli),
    all_moduli_odd=True, distinct_moduli=True, full_interval_classes=True,
    coverage_multiplicity_min=1, coverage_multiplicity_max=1,
    minimum_class_size=min(sizes), sum_class_sizes=sum(sizes),
    class_size_distribution=dict(sorted(Counter(sizes).items())),
    pair_count=1540, incompatible_CRT_pairs=incompatible,
    compatible_pairs_first_meeting_above_200=len(meetings),
    least_positive_CRT_meeting=min(meetings),
    heft_numerator=heft.numerator, heft_denominator=heft.denominator,
    ceiling_sum=ceiling_sum, upper_bound='49917/50000',
    positive_shortfall_numerator=(1-heft).numerator,
    positive_shortfall_denominator=(1-heft).denominator)
print(json.dumps(out, indent=2))
