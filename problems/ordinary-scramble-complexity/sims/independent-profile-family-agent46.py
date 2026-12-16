#!/usr/bin/env python3
"""Independent exact check of Agent 43's fragile four-junction example.

Checks profile E and all cuts splitting W for k=5, p=b=3, r=3.
This is a finite example check, not a proof of the profile theorem.
"""
from collections import deque
from itertools import combinations

K = 5
R = 3
N_JUNCTIONS = 4
N = N_JUNCTIONS + 4 * R
W = {0, 1, 2}
GROUPS = ({0}, {1}, {2})

EDGES = []
for j in range(4):
    nxt = (j + 1) % 4
    for copy in range(R):
        middle = N_JUNCTIONS + j * R + copy
        EDGES.extend(((j, middle), (middle, nxt)))

ADJ = [set() for _ in range(N)]
for u, v in EDGES:
    ADJ[u].add(v)
    ADJ[v].add(u)


def components(deleted):
    seen = set(deleted)
    result = []
    for start in range(N):
        if start in seen:
            continue
        seen.add(start)
        component = {start}
        queue = deque([start])
        while queue:
            u = queue.popleft()
            for v in ADJ[u]:
                if v not in seen:
                    seen.add(v)
                    component.add(v)
                    queue.append(v)
        result.append(component)
    return result


deletions_checked = 0
for h in range(3):
    for deleted_tuple in combinations(range(N), h):
        deleted = set(deleted_tuple)
        required_groups = 3 - h
        eligible = any(
            component & W and sum(bool(component & group) for group in GROUPS) >= required_groups
            for component in components(deleted)
        )
        assert eligible, (deleted, required_groups)
        deletions_checked += 1

minimum_split_cut = None
split_cuts_checked = 0
for mask in range(1 << N):
    side = {v for v in range(N) if (mask >> v) & 1}
    if not (side & W) or not (W - side):
        continue
    capacity = sum((u in side) != (v in side) for u, v in EDGES)
    minimum_split_cut = capacity if minimum_split_cut is None else min(minimum_split_cut, capacity)
    assert capacity >= K, (side, capacity)
    split_cuts_checked += 1

print(
    "PASS: edge-profile deletions={}; W-splitting cuts={}; minimum split cut={}; "
    "boundary dominance is immediate (all boundary endpoints lie in W)".format(
        deletions_checked, split_cuts_checked, minimum_split_cut
    )
)
