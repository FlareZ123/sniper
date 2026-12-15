#!/usr/bin/env python3
"""Exact small-instance search for joint weighted-prefix replacement.

The alphabet is {a,b}; rank is the number of b's and a word of length k
and rank j contributes weight 2^(k-j).  This program enumerates genuine
uniquely decipherable short codes with 1 or 2 b's per word, adjoins a
sufficiently long pure-a marker, and computes the exact minimum number of
leaves in a weighted prefix replacement.

This is finite experimental evidence only.  It does not prove a uniform
linear bound for arbitrary rank-two UD inputs.
"""
from itertools import combinations
from math import comb


def uniquely_decipherable(code):
    """Sardinas-Patterson decision procedure for a finite code."""
    code = set(code)
    residuals = {
        v[len(u):]
        for u in code
        for v in code
        if len(v) > len(u) and v.startswith(u)
    }
    seen = set()
    while residuals:
        if "" in residuals or any(s in code for s in residuals):
            return False
        residuals -= seen
        if not residuals:
            return True
        seen |= residuals
        residuals = (
            {v[len(s):] for s in residuals for v in code if v.startswith(s)}
            | {s[len(v):] for s in residuals for v in code if s.startswith(v)}
        )
    return True


def exact_selections(stock, demand):
    """All rank histograms x <= stock with sum_j x[j]*2^j=demand."""
    selected = [0] * len(stock)
    result = []

    def visit(rank, remaining):
        if rank == len(stock):
            if remaining == 0:
                result.append(tuple(selected))
            return
        coin = 1 << rank
        for amount in range(min(stock[rank], remaining // coin) + 1):
            selected[rank] = amount
            visit(rank + 1, remaining - amount * coin)
        selected[rank] = 0

    visit(0, demand)
    return result


def marker_leaf_count(stock_at_k, k, marker_depth):
    """Minimum leaves for weight 2^N after expanding unused stock to N."""
    gap = marker_depth - k
    stock_at_n = [0] * (marker_depth + 1)
    for rank, amount in enumerate(stock_at_k):
        for added_a in range(gap + 1):
            stock_at_n[rank + added_a] += amount * comb(gap, added_a)

    remaining = 1 << marker_depth
    leaves = 0
    # Bounded binary coins: largest-denomination-first is cardinality optimal.
    for rank in range(marker_depth, -1, -1):
        take = min(stock_at_n[rank], remaining // (1 << rank))
        remaining -= take * (1 << rank)
        leaves += take
    return leaves if remaining == 0 else None


def exact_joint_optimum(depth_demands, marker_depth):
    """DP over exact prefix-tree rank stocks; returns the true joint optimum.

    A stock vector records the number of currently available prefixes of each
    b-rank. At a depth, select leaves whose weighted sum is the demand. Every
    unselected prefix has one a-child (rank + 1) and one b-child (same rank).
    States with the same stock retain only the least accumulated leaf count.
    """
    states = {(1, 1): 0}  # depth one: the prefixes b and a
    max_depth = len(depth_demands)

    for depth, demand in enumerate(depth_demands, start=1):
        next_states = {}
        for stock, cost in states.items():
            if len(stock) < depth + 1:
                stock = stock + (0,) * (depth + 1 - len(stock))
            for selected in exact_selections(stock, demand):
                new_cost = cost + sum(selected)
                if depth == max_depth:
                    residual = tuple(s - x for s, x in zip(stock, selected))
                else:
                    residual = []
                    for rank in range(depth + 2):
                        here = stock[rank] if rank < len(stock) else 0
                        parent = stock[rank - 1] if 0 < rank <= len(stock) else 0
                        used_here = selected[rank] if rank < len(selected) else 0
                        used_parent = selected[rank - 1] if 0 < rank <= len(selected) else 0
                        residual.append((here - used_here) + (parent - used_parent))
                    residual = tuple(residual)
                if new_cost < next_states.get(residual, 10**30):
                    next_states[residual] = new_cost
        states = next_states
        if not states:
            return None

    best = None
    for stock, short_cost in states.items():
        marker_cost = marker_leaf_count(stock, max_depth, marker_depth)
        if marker_cost is not None:
            candidate = short_cost + marker_cost
            best = candidate if best is None else min(best, candidate)
    return best


def source_words(max_depth):
    """All nonempty words through max_depth with exactly 1 or 2 b's."""
    words = []
    for depth in range(1, max_depth + 1):
        for value in range(1 << depth):
            word = format(value, f"0{depth}b")
            if word.count("1") in (1, 2):
                words.append(word)
    return words


def demand_profile(code, max_depth):
    """W_k = sum_{w in D, |w|=k} 2^(number of a's in w)."""
    return [
        sum(1 << (len(w) - w.count("1")) for w in code if len(w) == depth)
        for depth in range(1, max_depth + 1)
    ]


def run_census():
    checked = 0
    tested = 0
    worst_ratio = 0.0
    worst_case = None
    nonprefix_count = 0
    worst_nonprefix = (0.0, None)
    for max_depth in range(2, 6):
        words = source_words(max_depth)
        for size in range(1, 5):
            for code_tuple in combinations(words, size):
                tested += 1
                if not uniquely_decipherable(code_tuple):
                    continue
                marker_depth = 2 * max_depth + 1
                augmented = tuple(code_tuple) + ("0" * marker_depth,)
                if not uniquely_decipherable(augmented):
                    raise AssertionError(("marker extension failed", code_tuple))
                demands = demand_profile(code_tuple, max_depth)
                optimum = exact_joint_optimum(demands, marker_depth)
                if optimum is None:
                    raise AssertionError(("no replacement", code_tuple, demands))
                checked += 1
                ratio = optimum / size
                if ratio > worst_ratio:
                    worst_ratio = ratio
                    worst_case = (code_tuple, demands, optimum)
                is_prefix = all(
                    not (v != u and v.startswith(u))
                    for u in code_tuple for v in code_tuple
                )
                if not is_prefix:
                    nonprefix_count += 1
                    if ratio > worst_nonprefix[0]:
                        worst_nonprefix = (ratio, (code_tuple, demands, optimum))
                if optimum > 2 * size:
                    raise AssertionError(("2n finite gate failed", code_tuple, optimum))
    print(
        f"PASS: {checked} UD codes among {tested} subsets; "
        f"all have exact joint optimum <= 2|D|; worst ratio={worst_ratio:g}; "
        f"witness={worst_case}; nonprefix={nonprefix_count}; "
        f"worst nonprefix={worst_nonprefix}"
    )


if __name__ == "__main__":
    run_census()
