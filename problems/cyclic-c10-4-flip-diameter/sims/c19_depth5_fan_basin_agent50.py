"""Exact radius-five fan-basin search around a C(19,4) candidate.

For every triangulation X in the graph ball of radius at most five around S,
compute a lower bound on the length of a route that starts at S, reaches X,
then goes from X to T through some vertex fan. Since the common-fan interval
R*_v is contained in (T intersect X) outside that fan, replacing |R*_v| by
the size of that whole common set gives a rigorous lower bound on each
fan-mediated route. This is not a lower bound on arbitrary flip paths.
"""
from itertools import combinations
from pathlib import Path
from runpy import run_path
import json

N = 19
K = 105
source = Path(__file__).with_name("verify_c19_fanbalanced_agent50.py")
data = run_path(str(source))
T = set(data["left"])
U = set(data["right"])
remove = {
    (2, 10, 15), (3, 8, 14), (3, 9, 16),
    (4, 6, 17), (7, 9, 11),
}
add = {
    (1, 9, 14), (2, 8, 15), (3, 5, 16),
    (4, 9, 15), (6, 8, 10),
}
S = (U - remove) | add
assert len(T) == len(U) == len(S) == K
assert not (T & S)


def separated(face):
    a, b, c = face
    return b - a >= 2 and c - b >= 2 and N + a - c >= 2


def intertwines(x, y):
    return (
        x[0] < y[0] < x[1] < y[1] < x[2] < y[2]
        or y[0] < x[0] < y[1] < x[1] < y[2] < x[2]
    )


faces = [
    (i, j, k)
    for i in range(N)
    for j in range(i + 1, N)
    for k in range(j + 1, N)
    if separated((i, j, k))
]
assert len(faces) == 665
index = {face: i for i, face in enumerate(faces)}
bits = [1 << i for i in range(len(faces))]
conflicts = [0] * len(faces)
for i, x in enumerate(faces):
    for j in range(i + 1, len(faces)):
        if intertwines(x, faces[j]):
            conflicts[i] |= bits[j]
            conflicts[j] |= bits[i]

T_mask = sum(bits[index[face]] for face in T)
fan_masks = [
    sum(bits[i] for i, face in enumerate(faces) if v in face)
    for v in range(N)
]
t_T = [(T_mask & fan).bit_count() for fan in fan_masks]


def fan_route_lower(state):
    best = 10**9
    for v, fan in enumerate(fan_masks):
        t_X = (state & fan).bit_count()
        common_outside_fan = (T_mask & state & ~fan).bit_count()
        lower = 2 * K - t_T[v] - t_X - 2 * common_outside_fan
        best = min(best, lower)
    return best


def neighbors(state):
    for i, bit in enumerate(bits):
        if state & bit:
            continue
        blocker = conflicts[i] & state
        if blocker and blocker & (blocker - 1) == 0:
            yield (state ^ blocker) | bit


S_mask = sum(bits[index[face]] for face in S)
frontier = {S_mask}
visited = {S_mask}
counts = []
minimum_totals = []
hits = []
for depth in range(1, 6):
    next_frontier = set()
    for state in frontier:
        for neighbor in neighbors(state):
            if neighbor not in visited:
                next_frontier.add(neighbor)
    visited.update(next_frontier)
    best_total = min(
        depth + fan_route_lower(state)
        for state in next_frontier
    )
    hit_count = sum(
        depth + fan_route_lower(state) <= 175
        for state in next_frontier
    )
    counts.append(len(next_frontier))
    minimum_totals.append(best_total)
    hits.append(hit_count)
    frontier = next_frontier

assert counts == [40, 786, 10163, 97656, 746262]
assert minimum_totals == [176, 176, 176, 176, 176]
assert hits == [0, 0, 0, 0, 0]
print(json.dumps({
    "candidate": "C19 depth-five disjoint pair",
    "separated_internal_faces": len(faces),
    "exact_radius_shell_counts": counts,
    "minimum_prefix_plus_fan_route_lower_bound": minimum_totals,
    "states_with_fan_mediated_route_at_most_175": hits,
    "scope": "radius-five fan-mediated routes only; arbitrary paths not excluded",
}))
