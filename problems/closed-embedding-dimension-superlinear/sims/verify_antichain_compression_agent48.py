"""Independent exact combinatorial/witness diagnostic for antichain compression.

This verifies all labelled antichains with >=2 members on at most five labels.
It is a diagnostic only: the dimension lower bound uses the analytic theorem.
"""
from collections import Counter
from itertools import combinations
import json


def antichains(m):
    # Each recursion chooses the least remaining member or omits it.  Eliminate
    # comparable later members after an inclusion, so every antichain occurs once.
    members = tuple(range(1, (1 << m) - 1))
    def rec(candidates, chosen):
        if not candidates:
            if len(chosen) >= 2:
                yield chosen
            return
        a, *rest = candidates
        yield from rec(rest, chosen)
        yield from rec([b for b in rest if a & b not in (a, b)], chosen + (a,))
    yield from rec(members, ())


def code_and_witnesses(m, fs):
    top = (1 << m) - 1
    meet_witness = {}
    for r in range(1, len(fs) + 1):
        for indices in combinations(range(len(fs)), r):
            meet = top
            for i in indices:
                meet &= fs[i]
            meet_witness.setdefault(meet, indices)
    y, z = 1 << m, 1 << (m + 1)
    code = {0, top, top | y}
    code.update(s | y | extra for s in meet_witness for extra in (0, z))
    return code, meet_witness


def decode(word, m, fs):
    d = len(fs)
    bars = sum(1 << i for i, f in enumerate(fs) if word & f == f)
    unbars = bars << d if word & (1 << m) else 0
    cross = 1 << (2 * d) if word & (1 << (m + 1)) else 0
    return bars | unbars | cross


def expected_decoded(d):
    bars = (1 << d) - 1
    cross = 1 << (2 * d)
    result = {0, cross, bars, bars | (bars << d)}
    for i in range(d):
        petal = (1 << i) | (1 << (d + i))
        result |= {petal, petal | cross}
    return result


def realized_word(nums, scale, m, fs, interiors):
    d = len(fs)
    if any(v <= 0 if interiors else v < 0 for v in nums):
        return 0
    word = 0
    for j in range(m):
        allowed = all(
            (v < scale if interiors else v <= scale)
            for v, f in zip(nums, fs) if not f & (1 << j)
        )
        if allowed:
            word |= 1 << j
    total = sum(nums)
    if total > scale if interiors else total >= scale:
        word |= 1 << m
    low, high = 2 * d * scale, (2 * d + 1) * scale
    if low < total < high if interiors else low <= total <= high:
        word |= 1 << (m + 1)
    return word


def run(max_m=5):
    families = Counter()
    checked_words = checked_witnesses = checked_boundaries = 0
    for m in range(2, max_m + 1):
        top, y, z = (1 << m) - 1, 1 << m, 1 << (m + 1)
        for fs in antichains(m):
            d, scale = len(fs), 8 * len(fs)
            families[m] += 1
            code, meets = code_and_witnesses(m, fs)
            assert {decode(c, m, fs) for c in code} == expected_decoded(d)
            checked_words += len(code)
            witnesses = [(0, [-1] + [1] * (d - 1)),
                         (top, [4] * d), (top | y, [6 * d] * d)]
            for meet, indices in meets.items():
                nums = [10 * d if i in indices else 1 for i in range(d)]
                witnesses.append((meet | y, nums))
                znums = nums.copy()
                znums[indices[0]] += 16 * d * d + 4 * d - sum(znums)
                witnesses.append((meet | y | z, znums))
            for word, nums in witnesses:
                for interiors in (False, True):
                    assert realized_word(nums, scale, m, fs, interiors) == word
                    checked_witnesses += 1
            # Every threshold support at x_F=1 vs small-positive others is
            # checked with both closed and interior conventions; also x_F=0
            # orthant faces.  These are boundary diagnostics, not exhaustion
            # of the unbounded continuous realization.
            for mask in range(1 << d):
                for low in (0, 1):
                    nums = [scale if mask & (1 << i) else low for i in range(d)]
                    for interiors in (False, True):
                        assert realized_word(nums, scale, m, fs, interiors) in code
                        checked_boundaries += 1
    assert dict(families) == {2: 1, 3: 11, 4: 151, 5: 7548}
    result = {"status": "PASS", "families_by_m": dict(families),
              "families": sum(families.values()), "decoded_words": checked_words,
              "exact_witness_checks": checked_witnesses,
              "threshold_and_orthant_checks": checked_boundaries}
    print(json.dumps(result, sort_keys=True))


if __name__ == "__main__":
    run()
