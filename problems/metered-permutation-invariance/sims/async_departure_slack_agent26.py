#!/usr/bin/env python3
"""Exhaustive exact checks for FIFO suffix-slack insertion/deletion identities.

This is a finite regression, not a proof of the n=18 all-length comparison.
"""
from itertools import combinations, product


def tail(mask, h, n):
    return sum((mask >> i) & 1 for i in range(h, n))


def tail_dominates(c, d, n):
    return all(tail(c, h, n) <= tail(d, h, n) for h in range(n + 1))


def first_free(mask, a, n):
    return next((i for i in range(a, n) if not ((mask >> i) & 1)), None)


def subsets(n):
    return range(1 << n)


def check_insertions():
    checked = 0
    for n in range(1, 9):
        for c in subsets(n):
            for d in subsets(n):
                if not tail_dominates(c, d, n):
                    continue
                for a in range(n + 1):
                    y = first_free(d, a, n)
                    if y is None:
                        continue
                    x = first_free(c, a, n)
                    assert x is not None, (n, c, d, a, x, y)
                    cp, dp = c | (1 << x), d | (1 << y)
                    assert tail_dominates(cp, dp, n), (n, c, d, a, x, y)
                    checked += 1
    return checked


def check_deletions():
    checked = 0
    for n in range(1, 8):
        for c in subsets(n):
            for d in subsets(n):
                if not tail_dominates(c, d, n):
                    continue
                for z in range(n):
                    if not ((c >> z) & 1):
                        continue
                    for y in range(n):
                        if not ((d >> y) & 1):
                            continue
                        cp, dp = c ^ (1 << z), d ^ (1 << y)
                        for h in range(n + 1):
                            old_slack = tail(d, h, n) - tail(c, h, n)
                            new_slack = tail(dp, h, n) - tail(cp, h, n)
                            exact = old_slack + int(h <= z) - int(h <= y)
                            assert new_slack == exact, (n, c, d, z, y, h)
                            if y <= z:
                                assert new_slack >= 0, (n, c, d, z, y, h)
                            elif z < h <= y and old_slack == 0:
                                assert new_slack == -1, (n, c, d, z, y, h)
                        expected_safe = y <= z or all(
                            tail(d, h, n) - tail(c, h, n) >= 1
                            for h in range(z + 1, y + 1)
                        )
                        assert tail_dominates(cp, dp, n) == expected_safe, (n, c, d, z, y)
                        checked += 1
    return checked


def fifo_trace(preferences, n, meter):
    queue = []
    occupied = set()
    rows = []
    for i, a in enumerate(preferences, 1):
        site = next((p for p in range(a, n) if p not in occupied), None)
        if site is None:
            rows.append({"arrival": i, "failed": True, "occupied": set(occupied)})
            return rows
        queue.append((i, site))
        occupied.add(site)
        before_departure = set(occupied)
        departed = None
        if len(queue) > meter:
            departed = queue.pop(0)
            occupied.remove(departed[1])
        rows.append({
            "arrival": i, "parked": site, "before_departure": before_departure,
            "departed": departed, "occupied": set(occupied),
        })
    return rows


def fifo_success(preferences, n, meter):
    queue = []
    occupied = set()
    for a in preferences:
        site = next((p for p in range(a, n) if p not in occupied), None)
        if site is None:
            return False
        queue.append(site)
        occupied.add(site)
        if len(queue) > meter:
            occupied.remove(queue.pop(0))
    return True


def check_parametric_counterexamples():
    checked = 0
    for meter in range(1, 13):
        streets = {meter + 2}
        if meter + 2 <= 18:
            streets.add(18)
        for n in streets:
            offset = n - meter - 2
            preferences = [offset] * (2 * meter + 2) + [offset + 1, offset + 2]
            small = fifo_trace(preferences, n, meter)
            large = fifo_trace(preferences, n, meter + 1)
            assert small[-1]["failed"] is True, (n, meter, preferences)
            assert large[-1]["parked"] == n - 1, (n, meter, preferences)
            assert small[2 * meter + 1]["occupied"] == set(range(offset + 1, offset + meter + 1))
            assert large[2 * meter + 1]["occupied"] == (
                set(range(offset, offset + meter)) | {offset + meter + 1}
            )
            assert small[2 * meter + 2]["parked"] == offset + meter + 1
            assert large[2 * meter + 2]["parked"] == offset + meter
            assert small[2 * meter + 2]["departed"][1] == offset + 1
            assert large[2 * meter + 2]["departed"][1] == offset + meter + 1
            checked += 1
    return checked


def check_small_aggregate_balance():
    rows = []
    first_bad = None
    for m in range(1, 9):
        small = large = both = large_only = 0
        for word in product(range(4), repeat=m):
            a = fifo_success(word, 4, 2)
            b = fifo_success(word, 4, 3)
            small += int(a)
            large += int(b)
            both += int(a and b)
            large_only += int(b and not a)
            if b and not a and first_bad is None:
                first_bad = m
        rows.append((m, small, large, both, large_only))
    assert first_bad == 8
    assert rows[-1] == (8, 17398, 3000, 2894, 106)
    return rows


def check_fifo_counterexample():
    # Forward coordinates, first vacant site >= preference.
    preferences = [2, 1, 0, 2, 1, 1, 0, 3]
    small = fifo_trace(preferences, 4, 2)
    large = fifo_trace(preferences, 4, 3)
    assert small[-1]["failed"] is True
    assert large[-1]["parked"] == 3
    # At arrival 7, after both parking insertions but before releases,
    # the cut h=3 has zero slack. The smaller releases site 1, the larger
    # releases site 3, consuming that zero slack and breaking domination.
    srow, lrow = small[6], large[6]
    c, d = srow["before_departure"], lrow["before_departure"]
    assert c == {0, 1, 3} and d == {0, 1, 2, 3}
    assert tail(sum(1 << x for x in c), 3, 4) == 1
    assert tail(sum(1 << x for x in d), 3, 4) == 1
    assert srow["departed"] == (5, 1)
    assert lrow["departed"] == (4, 3)
    assert tail(sum(1 << x for x in srow["occupied"]), 3, 4) == 1
    assert tail(sum(1 << x for x in lrow["occupied"]), 3, 4) == 0
    return preferences


if __name__ == "__main__":
    ni = check_insertions()
    nd = check_deletions()
    witness = check_fifo_counterexample()
    rows = check_small_aggregate_balance()
    family = check_parametric_counterexamples()
    print(f"INSERTION PASS: {ni} exact dominated-set/preference cases, n<=8")
    print(f"DELETION PASS: {nd} exact dominated-set/departure-pair cases, n<=7")
    print(f"FIFO COUNTEREXAMPLE PASS: n=4, meters 2/3, preferences={witness}; larger succeeds, smaller fails")
    print(f"AGGREGATE PASS: first pointwise counterexample at m={rows[-1][0]}, A2={rows[-1][1]}, A3={rows[-1][2]}, both={rows[-1][3]}, large-only={rows[-1][4]}")
    print(f"PARAMETRIC PASS: {family} shifted 2t+4 counterexamples, including n=18,t=10")
