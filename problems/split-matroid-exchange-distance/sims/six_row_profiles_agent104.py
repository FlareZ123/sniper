#!/usr/bin/env python3
"""Exhaustive anchored support enumeration for the six-row B=8 residual case.

Uses only the Python standard library. The output is support-level evidence,
not a matroid realization or a proof of the original exchange statement.
"""
import argparse
import itertools
import json
from collections import Counter
from pathlib import Path

N = 6
ANCHOR = (0b000111, 0b011000)  # P={0,1,2}, Q={3,4}; row 5 is unused.
SUBSETS = {r: [sum(1 << i for i in c)
               for c in itertools.combinations(range(N), r)]
           for r in (2, 3, 4)}
CAP = {2: 3, 3: 6, 4: 9}


def masks(k):
    return [sum(1 << i for i in c)
            for c in itertools.combinations(range(N), k)]


def pop(x):
    return x.bit_count()


def incidence(mask):
    return tuple((mask >> i) & 1 for i in range(N))


def partitions(total=8, maximum=3):
    out = []
    def rec(rem, mx, current):
        if rem == 0:
            out.append(tuple(current))
            return
        for r in range(min(mx, rem), 0, -1):
            rec(rem-r, r, current + [r])
    rec(total, maximum, [])
    return out


BALANCED = {
    r: [(p, q) for p in masks(r) for q in masks(r) if not (p & q)]
    for r in (1, 2, 3)
}
SOURCE_HEAVY = [(p, q) for p in masks(3) for q in masks(2) if not (p & q)]
TARGET_HEAVY = [(p, q) for p in masks(2) for q in masks(3) if not (p & q)]
ALL_SUBSETS = [s for r in (2, 3, 4) for s in SUBSETS[r]]


def cut_contribution(label, subset):
    p, q = label
    return min(pop(p & subset), pop(q & subset))


def deletion_drops(labels):
    out = []
    for i in range(N):
        bit = 1 << i
        drop = 0
        for p, q in labels:
            before = min(pop(p), pop(q))
            after = min(pop(p & ~bit), pop(q & ~bit))
            drop += before - after
        out.append(drop)
    return tuple(out)


def purity(labels):
    pure_p = pure_q = 0
    for i in range(N):
        pure_p += all(pop(p) == 1 for p, q in labels if (p >> i) & 1)
        pure_q += all(pop(q) == 1 for p, q in labels if (q >> i) & 1)
    return pure_p, pure_q


def check_leaf(part, labels):
    assert tuple(sorted(part, reverse=True)) == part
    assert sum(part) == 8 and all(1 <= r <= 3 for r in part)
    assert len(part) >= 4 and sum(r*r for r in part) <= 21
    assert len(labels) == 4 + len(part) and labels[0] == ANCHOR
    assert (pop(labels[1][0]), pop(labels[1][1])) == (3, 2)
    assert all(not (p & q) for p, q in labels)
    assert all((pop(labels[z][0]), pop(labels[z][1])) == (2, 3)
               for z in (2, 3))
    assert tuple(pop(p) for p, q in labels[4:]) == part
    assert tuple(pop(q) for p, q in labels[4:]) == part
    src_deg = tuple(sum((p >> i) & 1 for p, q in labels) for i in range(N))
    tgt_deg = tuple(sum((q >> i) & 1 for p, q in labels) for i in range(N))
    assert src_deg == (3,)*N and tgt_deg == (3,)*N
    assert sum(min(pop(p), pop(q)) for p, q in labels) == 16
    assert sum(pop(p) for p, q in labels if pop(p) == pop(q)) == 8
    assert deletion_drops(labels) == (4,)*N
    for r in (2, 3, 4):
        for subset in SUBSETS[r]:
            c = sum(cut_contribution(L, subset) for L in labels)
            assert c <= CAP[r]
    src_rows = [tuple(z for z, (p, q) in enumerate(labels) if (p >> i) & 1)
                for i in range(N)]
    tgt_rows = [tuple(z for z, (p, q) in enumerate(labels) if (q >> i) & 1)
                for i in range(N)]
    common = any(x == y for x in src_rows for y in tgt_rows)
    ps, pt = purity(labels)
    return common, ps, pt


def generate():
    # Precompute the 120 unbalanced frames satisfying deletion and cut bounds.
    frames = []
    ap, aq = incidence(ANCHOR[0]), incidence(ANCHOR[1])
    for second in SOURCE_HEAVY:
        sp, sq = incidence(second[0]), incidence(second[1])
        for t1_index, t1 in enumerate(TARGET_HEAVY):
            p1, q1 = incidence(t1[0]), incidence(t1[1])
            for t2 in TARGET_HEAVY[t1_index:]:
                p2, q2 = incidence(t2[0]), incidence(t2[1])
                if any(ap[i] + sp[i] + q1[i] + q2[i] != 2 for i in range(N)):
                    continue
                sr = tuple(3-ap[i]-sp[i]-p1[i]-p2[i] for i in range(N))
                tr = tuple(3-aq[i]-sq[i]-q1[i]-q2[i] for i in range(N))
                if min(sr) < 0 or min(tr) < 0:
                    continue
                base = (ANCHOR, second, t1, t2)
                cv = tuple(sum(cut_contribution(L, s) for L in base)
                           for s in ALL_SUBSETS)
                if any(v > CAP[pop(s)] for v, s in zip(cv, ALL_SUBSETS)):
                    continue
                frames.append((base, sr, tr, cv))
    assert len(frames) == 120

    profiles = {}
    counts = Counter()
    for part in partitions():
        if len(part) < 4 or sum(r*r for r in part) > 21:
            continue
        for base, sr0, tr0, cv0 in frames:
            chosen = []
            def rec(pos, last, sr, tr, cv):
                if pos == len(part):
                    if any(sr) or any(tr):
                        return
                    labels = base + tuple(chosen)
                    common, ps, pt = check_leaf(part, labels)
                    key = (part, labels)
                    assert key not in profiles
                    profiles[key] = (common, ps, pt)
                    counts[(part, common, ps, pt)] += 1
                    return
                r = part[pos]
                start = last if pos and part[pos-1] == r else 0
                for j in range(start, len(BALANCED[r])):
                    p, q = BALANCED[r][j]
                    vp, vq = incidence(p), incidence(q)
                    if any(vp[i] > sr[i] or vq[i] > tr[i] for i in range(N)):
                        continue
                    nxt = []
                    ok = True
                    for old, subset in zip(cv, ALL_SUBSETS):
                        value = old + cut_contribution((p, q), subset)
                        if value > CAP[pop(subset)]:
                            ok = False
                            break
                        nxt.append(value)
                    if not ok:
                        continue
                    chosen.append((p, q))
                    rec(pos+1, j,
                        tuple(sr[i]-vp[i] for i in range(N)),
                        tuple(tr[i]-vq[i] for i in range(N)),
                        tuple(nxt))
                    chosen.pop()
            rec(0, 0, sr0, tr0, cv0)
    return profiles, counts


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path,
                        help="write all cut-feasible profiles as JSONL")
    args = parser.parse_args()
    profiles, counts = generate()
    for part in sorted({k[0] for k in profiles}, reverse=True):
        row = Counter()
        for (p, common, ps, pt), n in counts.items():
            if p == part:
                row[("common" if common else "no_common", ps, pt)] += n
        print("+".join(map(str, part)), dict(row))
    no_common = [(k, v) for k, v in profiles.items() if not v[0]]
    ps_hist = Counter(v[1] for _, v in no_common)
    pt_hist = Counter(v[2] for _, v in no_common)
    print("frames=120 profiles=", len(profiles),
          "no_common=", len(no_common),
          "pure_source_hist=", dict(ps_hist),
          "pure_target_hist=", dict(pt_hist))
    assert len(profiles) == 36996 and len(no_common) == 36432
    assert ps_hist == {0: 32436, 1: 3996}
    assert pt_hist == {0: 36432}
    if args.output:
        with args.output.open("w") as f:
            for (part, labels), (common, ps, pt) in sorted(profiles.items()):
                f.write(json.dumps({
                    "partition": part, "labels": labels,
                    "common": common, "pure_source": ps, "pure_target": pt
                }) + "\n")


if __name__ == "__main__":
    main()
