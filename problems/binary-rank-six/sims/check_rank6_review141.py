#!/usr/bin/env python3
"""Run independent integer traversal and check all exact aggregate counts."""
import collections
import pathlib
import re
import subprocess
import sys

exe = pathlib.Path(sys.argv[1]).resolve()
catalog = pathlib.Path(sys.argv[2]).resolve()
expected = {
    1: (6471002, 61157, 26977, 22270, 49899526, 15348697, 23039, 12720),
    2: (3819816, 55534, 31104, 20890, 8410429, 1736974, 11495, 6002),
    3: (749398, 9915, 6084, 2686, 136615, 6282, 965, 280),
    4: (20349, 254, 143, 22, 1261, 109, 0, 0),
    5: (6, 2, 2, 0, 0, 0, 0, 0),
    6: (0, 0, 0, 0, 0, 0, 0, 0),
}
keys = ('choices', 'canonical', 'independent', 'eligible', 'visited', 'large', 'exceptions', 'unique')
totals = collections.Counter()
unique = set()
for w, want in expected.items():
    out = subprocess.check_output([str(exe), str(catalog), str(w)], text=True).splitlines()
    print(out[0], flush=True)
    got = {k:int(v) for k,v in re.findall(r'(\w+)=(\d+)',out[0])}
    assert tuple(got[k] for k in keys) == want
    masks = {int(x,16) for x in out[1:]}
    assert len(out)-1 == len(masks) == got['unique'] == got['certified']
    assert not unique.intersection(masks)
    unique |= masks
    totals.update({k:got[k] for k in keys})
assert totals['canonical'] == 126862
assert totals['independent'] == 64310
assert totals['eligible'] == 45868
assert totals['large'] == 17092062
assert totals['exceptions'] == 35499
assert len(unique) == 19002
print('PASS independent rank-six census: 17092062 oriented contexts, 19002 certified exception orbits', flush=True)
