#!/usr/bin/env python3
"""LP-guided rounding and local search for the fixed H=93, high-modulus 501..593 branch.

The exact fractional checker is run first. Its positive rational certificate is
used only to seed a reproducible randomized search; no heuristic output is a
proof of existence or nonexistence.
"""
import argparse
import importlib.util
import math
from pathlib import Path

import numpy as np
import scipy.linalg


def fractional_seed():
    source = Path(__file__).with_name("four_nine_fractional61.py")
    captured = {}
    original_inv = scipy.linalg.inv

    def capture_inv(matrix):
        captured["A"] = np.asarray(matrix, dtype=np.int64).copy()
        return original_inv(matrix)

    scipy.linalg.inv = capture_inv
    try:
        spec = importlib.util.spec_from_file_location("fractional61", source)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        module.main()
    finally:
        scipy.linalg.inv = original_inv

    pairs = module.decode()
    mods = list(range(223, 594)) + list(range(201, 223))
    low_slack = [d for d in range(201, 223) if d != 213]
    rhs = np.r_[np.full(1000, 2, dtype=np.int64),
                np.ones(len(mods), dtype=np.int64), 4]
    x = np.linalg.solve(captured["A"].astype(float), rhs.astype(float))
    assert np.max(np.abs(captured["A"] @ x - rhs)) < 1e-6
    assert np.all(np.isfinite(x))
    x = np.maximum(x, 0.0)

    options = {d: {} for d in range(201, 594)}
    for j, (d, a) in enumerate(pairs):
        k = (2000 - a) // d + 1
        end = a + (k - 1) * d
        reflected = 2001 - end
        assert 4 <= k <= 9 and 1 <= reflected <= d
        weight = float(x[j])
        orientations = [(a, weight)] if reflected == a else [
            (a, weight / 2), (reflected, weight / 2)]
        for start, probability in orientations:
            key = (start, k)
            options[d][key] = options[d].get(key, 0.0) + probability

    low_prob = {}
    p213 = sum(options[213].values())
    assert abs(p213 - 1.0) < 1e-5
    options[213] = {key: value / p213 for key, value in options[213].items()}
    for d in range(201, 213):
        low_prob[d] = sum(options[d].values())
    for d in range(214, 223):
        low_prob[d] = sum(options[d].values())
    for d in range(223, 594):
        total = sum(options[d].values())
        assert abs(total - 1.0) < 1e-5
        options[d] = {key: value / total for key, value in options[d].items()}
    assert abs(sum(low_prob.values()) - 3.0) < 1e-5
    assert all(-1e-8 <= p <= 1 + 1e-5 for p in low_prob.values())
    low_prob = {d: min(1.0, max(0.0, p)) for d, p in low_prob.items()}
    low_prob = {d: min(1.0, max(0.0, p)) for d, p in low_prob.items()}
    delta = 3.0 - sum(low_prob.values())
    for d in sorted(low_prob):
        if abs(delta) < 1e-10:
            break
        if delta > 0:
            change = min(delta, 1.0 - low_prob[d])
        else:
            change = -min(-delta, low_prob[d])
        low_prob[d] += change
        delta -= change
    assert abs(sum(low_prob.values()) - 3.0) < 1e-8
    assert all(0.0 <= p <= 1.0 for p in low_prob.values())
    return options, low_prob


def systematic_sample(probabilities, count, rng):
    ds = list(probabilities)
    ps = np.array([probabilities[d] for d in ds], dtype=float)
    assert abs(float(ps.sum()) - count) < 1e-7
    u = float(rng.random())
    cumulative = np.cumsum(ps)
    selected = []
    for j in range(count):
        idx = int(np.searchsorted(cumulative, u + j, side="right"))
        if idx >= len(ds):
            idx = len(ds) - 1
        selected.append(ds[idx])
    assert len(set(selected)) == count
    return selected


def weighted_choice(items, weights, rng):
    w = np.asarray(weights, dtype=float)
    total = float(w.sum())
    assert total > 0
    idx = int(np.searchsorted(np.cumsum(w), float(rng.random()) * total,
                              side="right"))
    return items[min(idx, len(items) - 1)]


def valid_starts(d, k):
    lo = max(1, 2000 - k * d + 1)
    hi = min(d, 2000 - (k - 1) * d)
    assert lo <= hi
    return lo, hi


def draw_assignment(options, low_prob, rng):
    selected_low = [213] + systematic_sample(low_prob, 3, rng)
    rows = []
    for d in selected_low:
        items = list(options[d])
        weights = [options[d][item] for item in items]
        rows.append((d, *weighted_choice(items, weights, rng)))
    for d in range(223, 594):
        items = list(options[d])
        weights = [options[d][item] for item in items]
        rows.append((d, *weighted_choice(items, weights, rng)))
    assert len(rows) == 375
    assert len({d for d, _, _ in rows}) == 375
    return rows


def coverage_of(rows):
    coverage = np.zeros(2000, dtype=np.int16)
    for d, a, k in rows:
        coverage[a - 1:a - 1 + k * d:d] += 1
    return coverage


def defect(coverage):
    return int(np.square(coverage.astype(np.int32) - 1).sum())


def coordinate_descent(rows, coverage, rng, passes):
    rows = list(rows)
    for _ in range(passes):
        changed = False
        for i in rng.permutation(len(rows)):
            d, a, k = rows[i]
            lo, hi = valid_starts(d, k)
            old = np.arange(a, a + k * d, d) - 1
            coverage[old] -= 1
            starts = np.arange(lo, hi + 1, dtype=np.int32)
            scores = np.zeros(len(starts), dtype=np.int32)
            for j in range(k):
                scores += 2 * coverage[starts + j * d - 1] - 1
            best = np.flatnonzero(scores == scores.min())
            new_a = int(starts[int(rng.choice(best))])
            rows[i] = (d, new_a, k)
            coverage[np.arange(new_a, new_a + k * d, d) - 1] += 1
            changed |= new_a != a
        if not changed:
            break
    return rows, coverage


def anneal(rows, coverage, rng, iterations):
    rows = list(rows)
    current = defect(coverage)
    best = current
    best_rows = list(rows)
    best_coverage = coverage.copy()
    for it in range(iterations):
        fraction = it / max(iterations - 1, 1)
        temperature = 3.0 * (0.015 ** fraction)
        i = int(rng.integers(len(rows)))
        d, a, k = rows[i]
        lo, hi = valid_starts(d, k)
        new_a = None
        if rng.random() < 0.35:
            holes = np.flatnonzero(coverage == 0)
            if len(holes):
                x = int(rng.choice(holes)) + 1
                j = int(rng.integers(k))
                candidate = x - j * d
                if lo <= candidate <= hi:
                    new_a = candidate
        if new_a is None:
            new_a = int(rng.integers(lo, hi + 1))
        if new_a == a:
            continue
        old_points = set(range(a, a + k * d, d))
        new_points = set(range(new_a, new_a + k * d, d))
        old_only = old_points - new_points
        new_only = new_points - old_points
        delta = 0
        for x in old_only:
            c = int(coverage[x - 1])
            delta += -2 * c + 3
        for x in new_only:
            c = int(coverage[x - 1])
            delta += 2 * c - 1
        if delta <= 0 or rng.random() < math.exp(-delta / max(temperature, 1e-9)):
            for x in old_only:
                coverage[x - 1] -= 1
            for x in new_only:
                coverage[x - 1] += 1
            rows[i] = (d, new_a, k)
            current += delta
            if current < best:
                best = current
                best_rows = list(rows)
                best_coverage = coverage.copy()
                if best == 0:
                    break
    return best_rows, best_coverage, best


def validate(rows, coverage):
    assert len(rows) == 375
    assert len({d for d, _, _ in rows}) == 375
    assert sum(1 for d, _, k in rows if d <= 222 and k == 9) == 4
    assert sum(1 for d, _, k in rows if 223 <= d <= 500) == 278
    assert sum(1 for d, _, k in rows if 501 <= d <= 593 and k == 4) == 93
    assert sum(1 for d, _, k in rows if 223 <= d <= 500 and k == 2000 // d + 1) == 100
    return bool(np.all(coverage == 1))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--seeds", type=int, default=20)
    parser.add_argument("--iterations", type=int, default=200000)
    parser.add_argument("--coordinate-passes", type=int, default=4)
    parser.add_argument("--seed", type=int, default=330615)
    args = parser.parse_args()
    options, low_prob = fractional_seed()
    best = None
    for trial in range(args.seeds):
        rng = np.random.default_rng(args.seed + trial)
        rows = draw_assignment(options, low_prob, rng)
        coverage = coverage_of(rows)
        rows, coverage = coordinate_descent(
            rows, coverage, rng, args.coordinate_passes)
        rows, coverage, score = anneal(rows, coverage, rng, args.iterations)
        over = int(np.maximum(coverage - 1, 0).sum())
        holes = int((coverage == 0).sum())
        pairs = int((coverage.astype(np.int64) *
                     (coverage.astype(np.int64) - 1) // 2).sum())
        record = (score, over, holes, pairs, trial, rows, coverage)
        if best is None or record[:4] < best[:4]:
            best = record
            print({"trial": trial, "squared_defect": score,
                   "overlap_units": over, "holes": holes,
                   "pair_collisions": pairs, "max_load": int(coverage.max())},
                  flush=True)
        if score == 0 and validate(rows, coverage):
            out = Path("h93_cover_agent33.csv")
            out.write_text("d,a,k\n" + "".join(
                f"{d},{a},{k}\n" for d, a, k in sorted(rows)))
            print("EXACT COVER FOUND:", out, flush=True)
            return
    if best is None:
        raise RuntimeError("no trials executed")
    print({"best_trial": best[4], "squared_defect": best[0],
           "overlap_units": best[1], "holes": best[2],
           "pair_collisions": best[3],
           "coverage_histogram": {
               int(v): int((best[6] == v).sum())
               for v in np.unique(best[6])}}, flush=True)
    if best[0] == 0:
        raise AssertionError("zero defect did not validate")


if __name__ == "__main__":
    main()
