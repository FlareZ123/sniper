#!/usr/bin/env python3
"""Exact five-flip prefix search for a second fan-balanced C(19,4) pair.

Exhausts every flip endpoint within five flips of U, then checks all 19
common-fan interval routes from T to each endpoint. This is not a full
flip-graph distance computation and does not prove diameter 176.
"""
from itertools import combinations
import json

N = 19
K = 105
DIGITS = "0123456789abcdefghi"
A = """03d 03e 03f 04d 05d 06b 06c 06d 07a 07b 08a 08b 13d 13e 13f 13h 13i 14d 15a 15b 15c 15d 16a 16b 16c 16d 17a 17b 18a 1fh 1fi 1gi 24a 24b 24c 24d 25a 25b 25c 25d 269 26a 279 27a 28a 2fh 359 35a 369 36a 379 3di 3ei 3fh 3fi 468 469 479 4di 4eh 4ei 4fh 4fi 5di 5eg 5eh 5ei 5fh 6bi 6ch 6ci 6dg 6dh 6di 6eg 6eh 6ei 7bi 7cf 7cg 7ch 7ci 7df 7dg 7dh 7eg 8ah 8ai 8bh 8bi 8ce 8cf 8cg 8ch 8ci 8df 9bg 9bh 9ce 9cf 9cg 9ch ace acf acg"""
B = """024 025 06h 07h 08h 09f 09g 09h 0ae 0af 0ag 0ah 0bd 0be 0bf 0bg 0ce 0cf 0cg 15i 16h 16i 17g 17h 18g 18h 19f 19g 19h 1ae 1af 1bd 1be 24i 25h 25i 26g 26h 26i 27g 27h 28g 29e 29f 29g 2ae 2af 2bd 2be 35h 35i 36g 36h 37g 38e 38f 38g 39e 39f 39g 3ad 3ae 3bd 3be 46g 46h 47f 47g 48b 48c 48d 48e 48f 48g 49b 49c 49d 49e 4ac 4ad 4ae 4bd 57b 57c 57d 57e 57f 57g 58b 58c 58d 58e 58f 59b 68b 69b 79b agi bgi cei cfi cgi dfh dfi dgi"""

def decode(encoded):
    out = set()
    for token in encoded.split():
        face = tuple(DIGITS.index(ch) for ch in token)
        assert len(face) == 3 and tuple(sorted(face)) == face
        out.add(face)
    return out

def separated(face):
    a, b, c = face
    return min(b - a, c - b, N + a - c) >= 2

def intertwines(a, b):
    return (
        a[0] < b[0] < a[1] < b[1] < a[2] < b[2]
        or b[0] < a[0] < b[1] < a[1] < b[2] < a[2]
    )

T, U = decode(A), decode(B)
faces = [f for f in combinations(range(N), 3) if separated(f)]
index = {f: i for i, f in enumerate(faces)}
assert len(faces) == 665 and len(T) == len(U) == K
assert all(not intertwines(x, y) for x, y in combinations(sorted(T), 2))
assert all(not intertwines(x, y) for x, y in combinations(sorted(U), 2))
assert not (T & U)

def mask(S):
    out = 0
    for face in S:
        out |= 1 << index[face]
    return out

TM, UM = mask(T), mask(U)
conf = [0] * len(faces)
for i, face in enumerate(faces):
    bits = 0
    for j, other in enumerate(faces):
        if i != j and intertwines(face, other):
            bits |= 1 << j
    conf[i] = bits

def neighbors(state):
    """All legal one-face exchanges from a size-105 independent set."""
    out = []
    missing = ((1 << len(faces)) - 1) ^ state
    while missing:
        bit = missing & -missing
        missing ^= bit
        i = bit.bit_length() - 1
        blockers = conf[i] & state
        if blockers and blockers & (blockers - 1) == 0:
            out.append((state ^ blockers) | bit)
    return out

def fan_data(apex):
    F = sum(1 << i for i, face in enumerate(faces) if apex in face)
    left = [i for i in range(len(faces)) if (TM >> i) & 1 and not ((F >> i) & 1)]
    right = [i for i in range(len(faces)) if (F >> i) & 1 and not ((TM >> i) & 1)]
    adj = [[j for j, r in enumerate(right) if (conf[l] >> r) & 1] for l in left]
    match_right = [-1] * len(right)

    def augment(i, seen):
        for j in adj[i]:
            if j in seen:
                continue
            seen.add(j)
            if match_right[j] < 0 or augment(match_right[j], seen):
                match_right[j] = i
                return True
        return False

    assert len(left) == len(right)
    for i in range(len(left)):
        assert augment(i, set())
    match_left = [-1] * len(left)
    for j, i in enumerate(match_right):
        match_left[i] = j
    arcs = [
        [match_right[j] for j in adj[i] if j != match_left[i]]
        for i in range(len(left))
    ]
    color = [0] * len(left)

    def visit(i):
        if color[i] == 1:
            return False
        if color[i] == 2:
            return True
        color[i] = 1
        if not all(visit(j) for j in arcs[i]):
            return False
        color[i] = 2
        return True

    assert all(visit(i) for i in range(len(left)))
    left_pos = {face_index: i for i, face_index in enumerate(left)}
    return F, left, adj, match_right, left_pos

FAN = [fan_data(v) for v in range(N)]

def common_fan_route(state, apex):
    F, left, adj, match_right, left_pos = FAN[apex]
    tT = (TM & F).bit_count()
    tU = (state & F).bit_count()
    common = TM & state & ~F
    remaining = {
        left_pos[i] for i in left if (common >> i) & 1
    }
    changed = True
    while changed:
        changed = False
        for i in tuple(remaining):
            if any(match_right[j] not in remaining for j in adj[i]):
                remaining.remove(i)
                changed = True
    return 2 * K - tT - tU - 2 * len(remaining)

incidence = [
    sum(v in face for face in T | U)
    for v in range(N)
]
assert sum(incidence) == 630 and max(incidence) == 34
maximizing_apexes = [v for v, count in enumerate(incidence) if count == 34]
initial_routes = [common_fan_route(UM, v) for v in range(N)]
assert min(initial_routes) == 176

# No single exchange from U to a face of T gives the earlier bridge
# improvement at any apex attaining combined incidence 34.
one_flip_bridges = []
for apex in maximizing_apexes:
    F = FAN[apex][0]
    for face in T:
        i = index[face]
        if (F >> i) & 1:
            continue
        blockers = conf[i] & UM
        if blockers and blockers & (blockers - 1) == 0:
            j = blockers.bit_length() - 1
            if not ((F >> j) & 1):
                one_flip_bridges.append((apex, face, faces[j]))
assert not one_flip_bridges

# Exhaust every distinct endpoint at prefix distance 1 through 5.
# For endpoints disjoint from T, the Hall-tight common set is empty, so
# the fan route is simply 2K - t_apex(T) - t_apex(endpoint).
seen = {UM}
frontier = {UM}
counts = []
best = (10**9, None, None)
for depth in range(1, 6):
    nxt = set()
    for state in frontier:
        nxt.update(neighbors(state))
    nxt.difference_update(seen)
    seen.update(nxt)
    frontier = nxt
    counts.append(len(frontier))
    for state in frontier:
        if not (state & TM):
            for apex, (F, *_rest) in enumerate(FAN):
                route = 2 * K - (TM & F).bit_count() - (state & F).bit_count()
                total = depth + route
                if total < best[0]:
                    best = (total, depth, apex)
        else:
            for apex in range(N):
                route = common_fan_route(state, apex)
                total = depth + route
                if total < best[0]:
                    best = (total, depth, apex)

assert counts == [38, 720, 9088, 86096, 653735]
assert best[0] == 176, best
print(json.dumps({
    "triangulations": 2,
    "faces_per_triangulation": K,
    "universe_faces": len(faces),
    "incidence": incidence,
    "maximum_incidence": max(incidence),
    "maximizing_apexes": maximizing_apexes,
    "initial_best_fan_route": min(initial_routes),
    "one_flip_bridges_at_maximizing_apexes": len(one_flip_bridges),
    "new_states_at_depth_1_2_5": counts,
    "states_evaluated": sum(counts),
    "best_prefix_plus_common_fan_route_through_depth_5": best[0],
    "best_route_depth": best[1],
    "best_route_apex": best[2],
    "full_flip_distance": "unknown",
}, sort_keys=True))
