#!/usr/bin/env python3
"""Exact small-board witness that a two-site separator needs rank four."""
from fractions import Fraction
from itertools import combinations, permutations, product
import json

N = 8
METER = 4
LOW_CAP = 3
SEP0, SEP1 = 3, 4
HIGH_START = 5
CATS = {
    "L": tuple(range(LOW_CAP)),
    "S0": (SEP0,),
    "S1": (SEP1,),
    "H": tuple(range(HIGH_START, N)),
}


def valid_context(s):
    return s.count("S0") <= 1 and s.count("S1") <= 1


def local_tuples(s, category):
    return list(permutations(CATS[category], s.count(category))) if s.count(category) else [()]


def make_state(s, low, high):
    il = ih = 0
    q = []
    for category in s:
        if category == "L":
            q.append(low[il]); il += 1
        elif category == "H":
            q.append(high[ih]); ih += 1
        elif category == "S0":
            q.append(SEP0)
        else:
            q.append(SEP1)
    assert il == len(low) and ih == len(high)
    assert len(set(q)) == len(q)
    return tuple(q)


def category(site):
    if site < LOW_CAP:
        return "L"
    if site == SEP0:
        return "S0"
    if site == SEP1:
        return "S1"
    return "H"


def context(q):
    return tuple(category(site) for site in q)


def local(q, wanted):
    return tuple(site for site in q if category(site) == wanted)


def v_factor(s, low):
    code = sum((i + 1) * sum(map(ord, c)) for i, c in enumerate(s))
    return 1 + (sum((i + 3) * (site + 2) for i, site in enumerate(low)) + code) % 13


def w_factor(s, high):
    code = sum((i + 2) * sum(map(ord, c)) for i, c in enumerate(s))
    return 1 + (sum((i + 5) * (site + 1) for i, site in enumerate(high)) + code) % 17


def transfer(q):
    occupied = set(q)
    vacancies = [site for site in range(N) if site not in occupied]
    total = 0
    for i, y in enumerate(vacancies):
        next_vacancy = vacancies[i + 1] if i + 1 < len(vacancies) else N
        multiplicity = next_vacancy - y
        successor = q[1:] + (y,)
        s2 = context(successor)
        total += multiplicity * v_factor(s2, local(successor, "L")) * w_factor(s2, local(successor, "H"))
    return total


def gap_multiplicity(q, y):
    vacancies = [site for site in range(N) if site not in set(q)]
    i = vacancies.index(y)
    next_vacancy = vacancies[i + 1] if i + 1 < len(vacancies) else N
    return next_vacancy - y


def separator_rank_transfer(q):
    """Exact rank<=4 nonfull and rank<=3 full-separator decomposition."""
    occupied = set(q)
    separator_holes = [z for z in (SEP0, SEP1) if z not in occupied]
    dropped = q[1:]
    base_context = context(dropped)

    low_context = base_context + ("L",)
    low_high = local(dropped, "H")
    low_vacancies = [y for y in range(LOW_CAP) if y not in occupied]
    high_context = base_context + ("H",)
    high_low = local(dropped, "L")
    high_vacancies = [y for y in range(HIGH_START, N) if y not in occupied]
    high_sum = sum(gap_multiplicity(q, y) * w_factor(high_context, local(dropped + (y,), "H")) for y in high_vacancies)
    high_term = v_factor(high_context, high_low) * high_sum

    if separator_holes:
        low_sum = sum(gap_multiplicity(q, y) * v_factor(low_context, local(dropped + (y,), "L")) for y in low_vacancies)
        low_term = low_sum * w_factor(low_context, low_high)
        separator_terms = []
        for z in separator_holes:
            successor = dropped + (z,)
            sz = context(successor)
            separator_terms.append(
                v_factor(sz, local(successor, "L"))
                * gap_multiplicity(q, z)
                * w_factor(sz, local(successor, "H"))
            )
        return low_term + high_term + sum(separator_terms)

    # Full separator: only the last low vacancy can have a gap crossing
    # the separator. Split its gap into the fixed separator distance plus
    # the high leading occupied run.
    low_sum = 0
    for i, y in enumerate(low_vacancies):
        if i + 1 < len(low_vacancies):
            base_gap = low_vacancies[i + 1] - y
        else:
            base_gap = HIGH_START - y
        low_sum += base_gap * v_factor(low_context, local(dropped + (y,), "L"))
    low_term = low_sum * w_factor(low_context, low_high)
    if low_vacancies:
        last = low_vacancies[-1]
        last_factor = v_factor(low_context, local(dropped + (last,), "L"))
        leading_run = 0
        for y in range(HIGH_START, N):
            if y in occupied:
                leading_run += 1
            else:
                break
        spill_term = last_factor * leading_run * w_factor(low_context, low_high)
    else:
        spill_term = 0
    return low_term + spill_term + high_term

def matrix_rank(matrix):
    a = [[Fraction(x) for x in row] for row in matrix]
    if not a:
        return 0
    rows, cols = len(a), len(a[0])
    rank = 0
    for col in range(cols):
        pivot = next((r for r in range(rank, rows) if a[r][col]), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        p = a[rank][col]
        a[rank] = [x / p for x in a[rank]]
        for r in range(rows):
            if r != rank and a[r][col]:
                f = a[r][col]
                a[r] = [x - f*y for x, y in zip(a[r], a[rank])]
        rank += 1
        if rank == rows:
            break
    return rank


def det4(a):
    assert len(a) == 4 and all(len(row) == 4 for row in a)
    out = 0
    for p in permutations(range(4)):
        inversions = sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4))
        term = 1
        for i in range(4):
            term *= a[i][p[i]]
        out += (-1 if inversions % 2 else 1) * term
    return out


nonfull_states_checked = 0
full_states_checked = 0
for q in permutations(range(N), METER):
    assert separator_rank_transfer(q) == transfer(q)
    if SEP0 in q and SEP1 in q:
        full_states_checked += 1
    else:
        nonfull_states_checked += 1

max_rank = 0
full_sep_max_rank = 0
contexts_checked = 0
both_separator_occupied = 0
for s in product(("L", "S0", "S1", "H"), repeat=METER):
    if not valid_context(s):
        continue
    lows = local_tuples(s, "L")
    highs = local_tuples(s, "H")
    if not lows or not highs:
        continue
    mat = [[transfer(make_state(s, low, high)) for high in highs] for low in lows]
    rank = matrix_rank(mat)
    contexts_checked += 1
    max_rank = max(max_rank, rank)
    if "S0" in s and "S1" in s:
        both_separator_occupied += 1
        full_sep_max_rank = max(full_sep_max_rank, rank)

s = ("L", "L", "H", "H")
lows = local_tuples(s, "L")
highs = local_tuples(s, "H")
mat = [[transfer(make_state(s, low, high)) for high in highs] for low in lows]
minor = None
for rr in combinations(range(len(lows)), 4):
    for cc in combinations(range(len(highs)), 4):
        sub = [[mat[i][j] for j in cc] for i in rr]
        d = det4(sub)
        if d:
            minor = {"rows": rr, "columns": cc, "matrix": sub, "determinant": d}
            break
    if minor:
        break

assert nonfull_states_checked == 1320
assert full_states_checked == 360
assert contexts_checked == 126
assert max_rank == 4
assert both_separator_occupied == 48
assert full_sep_max_rank <= 3
assert minor is not None and minor["determinant"] == 6396
assert matrix_rank(mat) == 4

print(json.dumps({
    "board_size": N,
    "meter": METER,
    "low_capacity": LOW_CAP,
    "separator_sites": [SEP0, SEP1],
    "high_sites": list(range(HIGH_START, N)),
    "nonfull_literal_states_checked": nonfull_states_checked,
    "full_literal_states_checked": full_states_checked,
    "feasible_contexts_checked": contexts_checked,
    "both_separator_sites_occupied_contexts": both_separator_occupied,
    "maximum_exact_matrix_rank": max_rank,
    "maximum_rank_when_separator_full": full_sep_max_rank,
    "sharpness_context": list(s),
    "low_tuples": lows,
    "high_tuples": highs,
    "transfer_matrix": mat,
    "nonzero_4x4_minor": minor,
}, indent=2))
