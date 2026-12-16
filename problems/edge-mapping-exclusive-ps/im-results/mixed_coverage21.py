#!/usr/bin/env python3
"""Exact canonical coverage of the completed mixed q4/q4/q8 branch.

This checks the bookkeeping of inherited and new exclusions, not their
mathematical bridges. The five new formulas have separate proof replays.
"""
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent
PAIRS = [(i, j) for i in range(3) for j in range(3) if i != j]


def swap_units(mask):
    permutation = [1, 0, 2]
    return sum(1 << PAIRS.index((permutation[i], permutation[j]))
               for bit, (i, j) in enumerate(PAIRS) if mask >> bit & 1)


def recorded(filename):
    rows = [json.loads(line) for line in (HERE / filename).read_text().splitlines() if line]
    return {r['mask'] for r in rows if r['sites'] == 3 and r.get('verified') is True}


canonical = {min(mask, swap_units(mask)) for mask in range(64)}
groups = {
    'A127 checked formulas': recorded('Frontier127-v1-manifest.jsonl'),
    'A36 checked formulas': recorded('Frontier36-manifest.jsonl'),
    'A35 analytic anchors': {1, 2, 3, 5, 16, 18, 19, 21, 22, 26},
    'A36 clean mixed theorem': {0},
    'A91 mutual mixed theorem': {50},
    'A109 no-incoming-q8 theorem': {24, 25},
    'A21 new completion': {17, 20, 48, 49},
}
assert len(canonical) == 36
assert sum(map(len, groups.values())) == 36
assert set().union(*groups.values()) == canonical
assert all(a.isdisjoint(b) for i, a in enumerate(groups.values())
           for j, b in enumerate(groups.values()) if i < j)
expected = {'mixed17-odd': (17, 1, True), 'mixed20-odd': (20, 1, True),
            'mixed48-odd': (48, 1, True), 'mixed49-even': (49, 0, False),
            'mixed49-odd': (49, 1, False)}
for ident, parameters in expected.items():
    data = json.loads((HERE / 'mixed_completion21' / (ident + '.json')).read_text())
    assert data['id'] == ident
    assert (data['mask'], data['q'], data['ordinary']) == parameters
print(json.dumps({'canonical_masks': 36, 'groups': {k: sorted(v) for k, v in groups.items()},
                  'new_parity_cases': 5,
                  'result': 'PASS: exact coverage; graph and proof obligations cited separately'},
                 indent=2))
