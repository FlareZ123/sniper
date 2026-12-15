#!/usr/bin/env python3
"""Exact GF(2) witness that the multiple-mark atom budget is necessary."""
from itertools import combinations

N, K, J = 4, 1, 2
PARENTS = [(), (0,), (0,), (0,)]  # saturated 1-degenerate ordering
MARKS = [{0}, {1}, {2}, {3}]
ACTIVE_SUBSPACE = {1}  # span of the nonzero vector 1 in F_2


def gf2_rank(vectors):
    pivots = {}
    for vector in vectors:
        x = vector
        while x:
            p = x.bit_length() - 1
            if p in pivots:
                x ^= pivots[p]
            else:
                pivots[p] = x
                break
    return len(pivots)


def source_mask(parent_lists, S):
    mask = 0
    for h, v in enumerate(S[1:]):
        if not (set(parent_lists[v]) & set(S[:h + 1])):
            mask |= 1 << h
    return mask


def rho(mask):
    return gf2_rank([1] if mask & 1 else [])


def path_rank_sum(t):
    path_parents = [tuple(range(max(0, v - K), v)) for v in range(t)]
    return sum(rho(source_mask(path_parents, S)) for S in combinations(range(t), J))


assert all(len(PARENTS[v]) == min(K, v) for v in range(N))
assert gf2_rank(ACTIVE_SUBSPACE) == 1
atoms = {tuple(i for i, A in enumerate(MARKS) if v in A)
         for v in range(N) if any(v in A for A in MARKS)}
assert len(atoms) == 4
active_positions = 1
assert active_positions + len(atoms) == 5 > J + 1 == 3

actual = sum(rho(source_mask(PARENTS, S))
             for S in combinations(range(N), J)
             if all(set(S) & A for A in MARKS))
assert actual == 0

path_values = [path_rank_sum(t) for t in range(N + 1)]
assert path_values == [0, 0, 0, 1, 3]
terms = []
for mask in range(1 << len(MARKS)):
    selected = [i for i in range(len(MARKS)) if mask >> i & 1]
    union_size = len(selected)  # four disjoint singleton marks
    value = path_rank_sum(N - union_size)
    terms.append((len(selected), union_size, value,
                  (-1) ** len(selected) * value))
rhs = sum(row[-1] for row in terms)
assert rhs == -1

print("PASS: saturated 1-degenerate graph on four vertices")
print("PASS: j=2, one active rank position, four disjoint nonempty mark atoms")
print("PASS: m+b=5 exceeds j+1=3")
print("PASS: representable rank over F_2: rho(empty)=0, rho({1})=1")
print("PASS: actual weighted sum =", actual)
print("Path rank sums R(t), t=0..4:", path_values)
print("Inclusion-exclusion (number of marks, union size, R, signed term):")
for row in terms:
    print(row)
print("RHS =", rhs, "; the unrestricted formula would assert 0 <= -1.")
