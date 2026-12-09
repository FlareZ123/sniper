#!/usr/bin/env python3
"""Exact coverage for the order-independent analytic reuse note.

Checks finite coverage, not the mathematics of the cited exchange lemmas.
The original compact decoders check their frozen blobs and consume all bytes.
"""
from collections import Counter
import contextlib
import io
from pathlib import Path

with contextlib.redirect_stdout(io.StringIO()):
    import check_three_marker_confinement_agent52 as three
from replay_leaf_agent36 import records
from check_regular_two_marker_agent52 import records as compact_records, regular
from check_nonregular_z_exchange_agent36 import excluded as z_exchange
from check_single_strict_tight_agent45 import excluded as single_strict
from check_strict_tied_agent45 import excluded as strict_tied
from check_final_two_marker_agent11 import cases as final_cases


def m3_rule(p):
    a, u, z, b, s, t = p
    if u == 0 and a + b == 2 and s <= 6:
        return 'three-marker-main'
    if tuple(p) == (0, 0, 2, 1, 3, 4):
        return 'three-marker-exception'
    return 'finite'


def m2_rule(p):
    if z_exchange(p):
        return 'z-exchange'
    if single_strict(p):
        return 'single-strict'
    if strict_tied(p):
        return 'strict-tied'
    if any(final_cases(p)):
        return 'final-six-cases'
    return 'finite'


def main():
    m3_finite = [(h, tuple(p)) for h, rows in three.rows.items() for p in rows if m3_rule(p) == 'finite']
    assert m3_finite == [
        (13, (0, 0, 1, 1, 3, 2)),
        (15, (0, 0, 1, 1, 3, 2)), (15, (0, 0, 1, 1, 4, 2)), (15, (1, 0, 0, 0, 4, 2)),
        (17, (0, 0, 1, 1, 4, 2)), (17, (1, 0, 1, 0, 4, 3)),
    ]
    total = Counter(m3_rule(p) for rows in three.rows.values() for p in rows)
    assert total == {'three-marker-main': 50, 'three-marker-exception': 3, 'finite': 6}
    for h, rows in three.rows.items():
        print('m3', h, dict(Counter(m3_rule(p) for p in rows)))
    manifest = Path(__file__).resolve().parent.parent / 'im-results/leaf-matching-agent36.txt'
    leaf = list(records(manifest))
    assert len(leaf) == 194 and len({r[:3] for r in leaf}) == 194
    old_m2 = {(h, tuple(p)) for h, m, p, solver, count in leaf if m == 2}
    compact_m2 = {(h, tuple(p)) for h, p in compact_records(2) if h <= 15 and not regular(p)}
    assert old_m2 == compact_m2 and len(old_m2) == 80
    m2_finite = sorted((h, p) for h, p in old_m2 if m2_rule(p) == 'finite')
    assert m2_finite == [
        (13, (0, 0, 0, 1, 4, 0)), (13, (0, 0, 0, 1, 5, 0)),
        (13, (0, 1, 0, 1, 2, 1)), (13, (0, 1, 0, 1, 4, 0)),
        (13, (0, 1, 1, 1, 2, 2)), (13, (0, 1, 1, 1, 3, 1)),
        (13, (1, 1, 0, 0, 1, 2)),
        (15, (0, 0, 0, 0, 2, 0)), (15, (0, 0, 0, 1, 2, 0)),
        (15, (0, 0, 0, 1, 4, 0)), (15, (0, 0, 0, 1, 5, 0)),
        (15, (0, 1, 1, 1, 2, 2)), (15, (1, 0, 0, 0, 2, 0)),
    ]
    total2 = Counter(m2_rule(p) for h, p in old_m2)
    assert total2 == {'z-exchange': 25, 'single-strict': 15, 'strict-tied': 12, 'final-six-cases': 15, 'finite': 13}
    for h in (13, 15):
        print('m2', h, dict(Counter(m2_rule(p) for hh, p in old_m2 if hh == h)))
    print('PASS m3: 59 = 50 main + 3 exceptional + 6 finite.')
    print('PASS early m2: 80 = 67 analytic + 13 finite.')
    print('The 194-row leaf manifest reduces to 114 m1 + 13 m2 = 127 finite rows.')


if __name__ == '__main__':
    main()
