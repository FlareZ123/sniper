#!/usr/bin/env python3
"""Bounded actual-order integration of the n25/n26 high-invariant branches.

Run beside the pinned canonical modules in this repository's sims directory.
Graph-theoretic closures are in order26-frontier-agent30.md; a surviving
relaxation row is not a graph obstruction.
"""
import json
import order27_global_trace_agent30 as P
from scan_order27_agent30 import scan

rows = P.global_rows(26, 8, 9, 4)
assert rows == [(5, 2), (6, 2), (7, 2), (8, 3), (11, 4)], rows
print('GLOBAL_N26_B8_A9_T4', json.dumps(rows))
for n, b, A in [(25, 8, 9), (25, 9, 8), (26, 9, 8)]:
    result = scan(n, b, A)
    assert all(x.get('closed') for x in result['branches']), result
    print('CLOSED_CANONICAL', json.dumps(result))
print('PASS: n25 b8/b9 and n26 b9 reductions; n26 b8 global rows exactly identified')
