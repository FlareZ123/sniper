#!/usr/bin/env python3
"""Exact rank-4 binary-code consistency test for the ten-row cyclic projection.

Input: the A142 unary-mask dump produced by the A40 patch, plus shapes16.txt.
This tests the full 15-word linear-code condition, not merely the
coordinate-wise forced-bit matching relaxation used in core_code40.py.
A no-solution result is a sound exclusion under the inherited A142 cover.
"""
from collections import Counter
from itertools import combinations_with_replacement
from pathlib import Path
import re
import sys

N = 10
LAMBDAS = tuple(range(1, 16))


def parity(x):
    return x.bit_count() & 1


def get_projection(rows, target_size=N):
    typ = [int(x, 16) for x in rows]
    core_type, k = Counter(typ).most_common(1)[0]
    assert k == target_size, (k, target_size)
    core = [i for i, x in enumerate(typ) if x == core_type]
    z = [sum(((x >> b) & 1) << j for j, x in enumerate(typ)) for b in range(4)]
    pivots = {}
    for x in z:
        while x:
            h = x.bit_length() - 1
            if h in pivots:
                x ^= pivots[h]
            else:
                pivots[h] = x
                break
    assert len(pivots) == 4
    pivot_positions = set(pivots)
    free = [i for i in range(len(rows)) if i not in pivot_positions]
    cols = []
    for i in free:
        a = sum((i == j) << h for h, j in enumerate(core))
        cols.append(a ^ ((a << 1) & ((1 << k) - 1)) ^ (a >> (k - 1)))
    p = [0] * (1 << len(free))
    for x in range(1, len(p)):
        p[x] = p[x & (x - 1)] ^ cols[(x & -x).bit_length() - 1]
    return p, core


def parse_dump(shape_file, dump_file):
    rows = {int(line.split()[0]): line.split()[-1]
            for line in Path(shape_file).read_text().splitlines() if line.strip()}
    got = {}
    raw = []
    for line in Path(dump_file).read_text().splitlines():
        if line.startswith("L "):
            parts = line.split()
            assert len(parts) == 3 and int(parts[1]) == len(raw) + 1, line[:100]
            raw.append(parts[2])
            continue
        if not line.strip():
            continue
        parts = line.split()
        assert parts[0].isdigit(), line[:100]
        ident = int(parts[0])
        assert ident in rows and ident not in got and len(raw) == 15, (ident, len(raw))
        stats = {k: int(v) for k, v in re.findall(r"(states|full|stopped)=(\d+)", line)}
        assert all(len(s) == 1 << (len(rows[ident]) - 4) for s in raw)
        assert all(set(s) <= set("0123") for s in raw)
        p, core = get_projection(rows[ident])
        allowed = [set()] + [
            {p[j] for j, digit in enumerate(raw[l - 1]) if digit != "0"}
            for l in LAMBDAS
        ]
        got[ident] = (allowed, core, stats)
        raw = []
    assert not raw, "trailing incomplete shape dump"
    return rows, got


def multiplicities_from_weights(weights, n=N):
    nums = [0] * 16
    for v in LAMBDAS:
        z = -sum(weights[l] * (-1 if parity(l & v) else 1) for l in LAMBDAS)
        if z < 0 or z % 8:
            return None
        nums[v] = z // 8
    nnz = sum(nums[1:])
    if nnz > n:
        return None
    return [n - nnz] + nums[1:]


def has_matching(domains, counts, n=N):
    copies = [v for v, c in enumerate(counts) for _ in range(c)]
    if len(copies) != n:
        return False
    matched = {}

    def augment(j, seen):
        for i, v in enumerate(copies):
            if i in seen or v not in domains[j]:
                continue
            seen.add(i)
            if i not in matched or augment(matched[i], seen):
                matched[i] = j
                return True
        return False

    return all(augment(j, set()) for j in range(n))


def exact_assignment(words, counts, n=N, node_limit=20_000_000):
    """Find columns v_j with prescribed multiset and all 15 words in words.

    words[l] is the set of permitted n-bit words for the linear functional l.
    Uses exact partial-projection compatibility; returns (columns, nodes, complete).
    """
    if any(not words[l] for l in range(1, 16)):
        return None, 0, True
    domains = []
    for j in range(n):
        d = []
        for v in range(16):
            ok = True
            for l in range(1, 16):
                bset = {(w >> j) & 1 for w in words[l]}
                if len(bset) == 1 and next(iter(bset)) != parity(l & v):
                    ok = False
                    break
            if ok:
                d.append(v)
        domains.append(d)
        if not d:
            return None, 0, True
    if not has_matching(domains, counts, n):
        return None, 0, True

    # For each lambda and assigned-position mask, cache exactly the projections
    # of allowed words. A partial column assignment survives iff every one of
    # its 15 projected words occurs in the corresponding projection set.
    proj_cache = {}

    def projection(l, mask):
        key = (l, mask)
        value = proj_cache.get(key)
        if value is None:
            value = {w & mask for w in words[l]}
            proj_cache[key] = value
        return value

    remaining = list(counts)
    patterns = [0] * 16
    chosen = [-1] * n
    failed = set()
    nodes = 0
    complete = True
    parity_table = [[parity(l & v) for l in range(16)] for v in range(16)]

    def dfs(mask):
        nonlocal nodes, complete
        nodes += 1
        if nodes > node_limit:
            complete = False
            return False
        if mask == (1 << n) - 1:
            return True
        key = (mask, tuple(remaining), tuple(patterns[1:]))
        if key in failed:
            return False

        best_j = -1
        best_opts = None
        for j in range(n):
            if mask >> j & 1:
                continue
            opts = [v for v in range(16) if remaining[v] and v in domains[j]]
            if not opts:
                failed.add(key)
                return False
            if best_opts is None or len(opts) < len(best_opts):
                best_j, best_opts = j, opts
                if len(opts) == 1:
                    break

        bit = 1 << best_j
        new_mask = mask | bit
        for v in best_opts:
            for l in range(1, 16):
                if parity_table[v][l]:
                    patterns[l] |= bit
            feasible = all(patterns[l] in projection(l, new_mask) for l in range(1, 16))
            if feasible:
                remaining[v] -= 1
                chosen[best_j] = v
                if dfs(new_mask):
                    return True
                chosen[best_j] = -1
                remaining[v] += 1
            for l in range(1, 16):
                if parity_table[v][l]:
                    patterns[l] ^= bit
            if not complete:
                return False
        failed.add(key)
        return False

    found = dfs(0)
    return (chosen.copy() if found else None), nodes, complete


def candidate_weights(allowed, n=N):
    weight_sets = {l: sorted({w.bit_count() for w in allowed[l]}) for l in range(1, 16)}
    if any(not weight_sets[l] for l in range(1, 16)):
        return
    mins = [0] + [min(weight_sets[l]) for l in range(1, 16)]
    assert all(w % 2 == 0 for w in mins[1:]), mins
    total = sum(mins[1:])
    for nnz in range((total + 7) // 8, n + 1):
        slack = 8 * nnz - total
        if slack < 0 or slack % 2:
            continue
        for inc in combinations_with_replacement(range(1, 16), slack // 2):
            weights = mins.copy()
            for l in inc:
                weights[l] += 2
            if any(weights[l] > n or weights[l] not in weight_sets[l] for l in range(1, 16)):
                continue
            counts = multiplicities_from_weights(weights, n)
            if counts is not None:
                yield weights, counts


def solve_shape(allowed, n=N, node_limit=20_000_000):
    if any(not allowed[l] for l in range(1, 16)):
        return {"status": "excluded-empty-unary", "weight_patterns": 0,
                "matching_patterns": 0, "exact_patterns": 0, "nodes": 0}
    patterns = matching = exact = nodes = 0
    incomplete = False
    for weights, counts in candidate_weights(allowed, n):
        patterns += 1
        words = {l: {w for w in allowed[l] if w.bit_count() == weights[l]} for l in range(1, 16)}
        if any(not words[l] for l in range(1, 16)):
            continue
        cols, used, done = exact_assignment(words, counts, n, node_limit - nodes)
        nodes += used
        if not done:
            incomplete = True
            break
        if used > 0:
            matching += 1
        if cols is not None:
            exact += 1
            return {"status": "exact-code-survivor", "weight_patterns": patterns,
                    "matching_patterns": matching, "exact_patterns": exact,
                    "nodes": nodes, "weights": weights, "column_types": cols}
    if incomplete:
        status = "unknown-node-budget"
    else:
        status = "excluded-exact-code" if patterns else "excluded-no-weight-pattern"
    return {"status": status, "weight_patterns": patterns,
            "matching_patterns": matching, "exact_patterns": exact, "nodes": nodes}


def selftest():
    # The XOR of the ten columns is zero, so every generated codeword has even weight.
    cols = [0, 1, 2, 4, 7, 0, 1, 2, 4, 7]
    words = {l: sum(parity(l & v) << j for j, v in enumerate(cols)) for l in range(1, 16)}
    counts = [0] * 16
    for v in cols:
        counts[v] += 1
    allowed = {l: {words[l]} for l in range(1, 16)}
    got, nodes, done = exact_assignment(allowed, counts)
    assert done and got is not None and got == cols, (got, nodes)
    weights = [0] * 16
    for l in range(1, 16):
        weights[l] = words[l].bit_count()
    assert multiplicities_from_weights(weights) == counts
    generated = list(candidate_weights(allowed))
    assert any(w == weights and c == counts for w, c in generated)
    bad = {l: set(allowed[l]) for l in range(1, 16)}
    bad[1] = {words[1] ^ 1}
    got, nodes, done = exact_assignment(bad, counts)
    assert done and got is None, (got, nodes)
    print("SELFTEST PASS: exact 15-word code membership, Fourier inversion, and contradiction")


def replay(shape_file, dump_file, node_limit=20_000_000):
    rows, got = parse_dump(shape_file, dump_file)
    expected = {2428, 2430, 2433, 2434, 2455, 2496, 2565, 2670}
    assert set(got) == expected, (sorted(got), sorted(expected))
    all_excluded = True
    for ident in sorted(got):
        allowed, core, stats = got[ident]
        if stats.get("stopped", 0) and not stats.get("full", 0):
            result = {"status": "unknown-incomplete-order-cover"}
        else:
            result = solve_shape(allowed, N, node_limit)
        if result["status"] not in ("excluded-empty-unary", "excluded-exact-code", "excluded-no-weight-pattern"):
            all_excluded = False
        print("shape", ident, "core", core, "cover", stats, "result", result, flush=True)
    print("EXACT_CODE_CENSUS", "ALL_EIGHT_EXCLUDED" if all_excluded else "RESIDUAL_OR_INCOMPLETE")


if __name__ == "__main__":
    if len(sys.argv) == 2 and sys.argv[1] == "selftest":
        selftest()
    elif len(sys.argv) in (4, 5) and sys.argv[1] == "replay":
        replay(sys.argv[2], sys.argv[3], int(sys.argv[4]) if len(sys.argv) == 5 else 20_000_000)
    else:
        raise SystemExit("usage: exact_code_search113.py selftest | replay shapes16.txt dump.txt [node_limit]")
