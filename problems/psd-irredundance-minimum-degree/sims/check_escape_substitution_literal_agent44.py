"""One fixed nine-vertex PSD example; no graph census or external packages."""

import json

NAMES = ("u", "v", "q", "b", "z", "r", "h", "k", "t")
POINTS = ((1, 0, 0), (1, 0, 0), (1, 1, 1), (1, 1, 1),
          (1, 1, 0), (1, 0, 1), (0, 1, 0), (0, 0, 1), (0, 1, 1))
N = len(NAMES)
FULL = (1 << N) - 1
ADJ = [sum(1 << j for j in range(N) if i != j and
           sum(a * b for a, b in zip(POINTS[i], POINTS[j])) % 2)
       for i in range(N)]


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def components(mask):
    result = []
    while mask:
        frontier = mask & -mask
        component = 0
        while frontier:
            component |= frontier
            neighbors = 0
            for i in bits(frontier):
                neighbors |= ADJ[i]
            frontier = neighbors & mask & ~component
        result.append(component)
        mask &= ~component
    return result


def closure(blue):
    while True:
        additions = 0
        for component in components(FULL ^ blue):
            for i in bits(blue):
                neighbors = ADJ[i] & component
                if neighbors and neighbors & (neighbors - 1) == 0:
                    additions |= neighbors
        if not additions:
            return blue
        blue |= additions


CL = [closure(s) for s in range(FULL + 1)]
exchange_checks = 0
for s in range(FULL + 1):
    for x in range(N):
        new = CL[s | (1 << x)] & ~CL[s]
        for y in bits(new):
            exchange_checks += 1
            assert CL[s | (1 << y)] & (1 << x), (s, x, y)

RM = [0] * (FULL + 1)
for s in range(1, FULL + 1):
    x = s & -s
    rest = s ^ x
    RM[s] = RM[rest] + (not bool(CL[rest] & x))
RN = [s.bit_count() + RM[FULL ^ s] - RM[FULL]
      for s in range(FULL + 1)]
assert RN[FULL] == 3


def names(mask):
    return [NAMES[i] for i in bits(mask)]


def span(s):
    return sum(1 << i for i in range(N) if RN[s | (1 << i)] == RN[s])


def cyclic(s):
    return all(RN[s ^ (1 << i)] == RN[s] for i in bits(s))


def witness_data(s):
    return {"vertices": names(s), "rank": RN[s],
            "nullity": s.bit_count() - RN[s], "cyclic": cyclic(s),
            "endpoint_rank_drop": RN[s] - RN[s & ~X]}


X = (1 << 0) | (1 << 1)
C = X
H = sum(1 << i for i in range(N) if not (C & (1 << i)) and not (ADJ[i] & C))
assert span(H) == H and RN[H] == 2
assert span(C) == C and RN[C] == 1
assert ADJ[0] & (1 << 1)
assert all(ADJ[i] & X == X for i in (2, 4))
assert not (H | span(C)) & ((1 << 2) | (1 << 4))
A = X | (1 << 2) | (1 << 3)
REPLACED = X | (1 << 3) | (1 << 4)
assert cyclic(A) and RN[A] == 2 and RN[A] - RN[A & ~X] == 1
assert not (cyclic(REPLACED) and
            RN[REPLACED] - RN[REPLACED & ~X] == 1)

# Verify the precise single-slot condition for every available replacement.
accepted = []
context = X | (1 << 3)
for j in bits(FULL ^ context):
    candidate = context | (1 << j)
    if cyclic(candidate) and RN[candidate] - RN[candidate & ~X] == 1:
        accepted.append(NAMES[j])
        assert RN[(1 << 3) | (1 << j)] == 1
assert accepted == ["q"]

print(json.dumps({
    "status": "PASS", "vertices": N, "all_seed_sets": len(CL),
    "literal_exchange_implications": exchange_checks,
    "primal_rank": RM[FULL], "dual_rank": RN[FULL],
    "orthogonal_flat": names(H), "endpoint_flat": names(span(C)),
    "original": witness_data(A), "replacement": witness_data(REPLACED),
    "valid_single_slot_replacements": accepted,
    "edges": [[NAMES[i], NAMES[j]] for i in range(N)
              for j in range(i + 1, N) if ADJ[i] & (1 << j)],
}, indent=2))
