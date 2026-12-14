"""Batched exact residual certificate for balanced cut-six order-20 cap atoms.

Run order20_cut6_count.py first to regenerate the complete colored-core data.
NumPy supplies inverse proposals only. Every accepted score bound is checked
using bounded exact int64 matrix arithmetic and an exact rational threshold.
"""
import argparse
from fractions import Fraction as F
from itertools import combinations
import json
from pathlib import Path
import time
import numpy as np
from order20_balanced_ports import cross_graphs

A = F(1674427, 8769900)
M = -F(4172173, 26309700)
Q = 1 << 26
EXPECTED = {2: 363413, 4: 1906357, 6: 3864473}
assert 400 * (2*Q)**2 < 2**63


def shore(missing, cross, k=None, q=0):
    pairs = [tuple(e) for e in missing]
    assert len(set(pairs)) == len(pairs)
    assert all(0 <= u < v < 10 for u, v in pairs)
    lap = 10*np.eye(10, dtype=np.int64)-np.ones((10, 10), dtype=np.int64)
    for u, v in pairs:
        lap[u, u] -= 1
        lap[v, v] -= 1
        lap[u, v] += 1
        lap[v, u] += 1
    deg = [8-x for x in cross] + [8]*(10-len(cross))
    if k is not None:
        deg[9] = k-q
    assert list(np.diag(lap)) == deg
    return lap


def cross_laps(a, b, q):
    cols = b+((q,) if q else ())
    labels = list(range(10, 10+len(b)))+([19] if q else [])
    edges = tuple(cross_graphs(a, cols))
    laps = np.zeros((len(edges), 20, 20), dtype=np.int64)
    for z, pairs in enumerate(edges):
        assert len(pairs) == 6 and len(set(pairs)) == 6
        for i, j in pairs:
            u, v = i, labels[j]
            laps[z, u, u] += 1
            laps[z, v, v] += 1
            laps[z, u, v] -= 1
            laps[z, v, u] -= 1
    return laps, edges


def certify(full, k, threshold):
    assert np.all(np.diagonal(full, axis1=1, axis2=2) == np.array([8]*19+[k]))
    ground = full[:, :19, :19]
    rounded = np.rint(Q*np.linalg.inv(ground.astype(float)))
    assert np.all(np.isfinite(rounded)) and np.max(np.abs(rounded)) <= 20*Q
    proposed = rounded.astype(np.int64)
    assert np.max(np.abs(proposed)) <= 20*Q
    # Absolute row sum <=16 gives |ground @ proposed| <=320Q.
    residual = ground @ proposed - Q*np.eye(19, dtype=np.int64)
    err = 19**2*np.max(np.abs(residual), axis=(1, 2))
    p = np.zeros_like(full)
    p[:, :19, :19] = proposed
    diag = np.diagonal(p, axis1=1, axis2=2)
    diffs = np.abs(diag[:, :, None]-np.swapaxes(p, 1, 2))
    maxdiff=int(np.max(diffs))
    assert maxdiff+2*err < 2**63, (maxdiff, err)
    currents = np.where(full < 0, diffs+2*err[:, None, None], 0)
    assert np.max(currents) <= 2*Q
    # At most400 summands, each <=(2Q)^2; asserted to fit int64 above.
    scores = np.sum(currents*currents, axis=(1, 2), dtype=np.int64)
    assert np.min(scores) >= 0
    assert np.max(scores) <= threshold, (k, int(np.max(scores)), threshold)
    return scores


def run(k, limit=None, batch=128):
    here = Path(__file__).resolve().parent
    data = json.loads((here / "order20_cut6_cores.json").read_text())
    info = next(x for x in data["counts"] if x["k"] == k)
    assert info["count"] == EXPECTED[k]
    target = 19*A+(k//2)*M
    threshold = (target.numerator*Q*Q-1)//target.denominator
    count = 0
    worst = -1
    witness = None
    completed = []
    start = time.monotonic()
    for branch in info["branches"]:
        a = tuple(branch["a"])
        b = tuple(branch["b"])
        q = branch["q"]
        left = data["left"][str(a)]
        right = data["right"][str((k, q, b))]
        assert len({tuple(map(tuple, x)) for x in left}) == len(left)
        assert len({tuple(map(tuple, x)) for x in right}) == len(right)
        als = [shore(x, a) for x in left]
        bls = [shore(x, b, k, q) for x in right]
        cx, cx_edges = cross_laps(a, b, q)
        assert len(cx) == branch["crosses"]
        assert len(left)*len(right)*len(cx) == branch["count"]
        subtotal = 0
        for ia, la in enumerate(als):
            for ib, lb in enumerate(bls):
                base = np.zeros((20, 20), dtype=np.int64)
                base[:10, :10] = la
                base[10:, 10:] = lb
                for off in range(0, len(cx), batch):
                    end = min(len(cx), off+batch)
                    if limit is not None:
                        end = min(end, off+limit-count)
                    if end <= off:
                        break
                    scores = certify(base[None, :, :]+cx[off:end], k, threshold)
                    j = int(np.argmax(scores))
                    if int(scores[j]) > worst:
                        worst = int(scores[j])
                        witness = dict(a=a, b=b, q=q, missingA=left[ia], missingB=right[ib],
                                       cross=cx_edges[off+j])
                    count += len(scores)
                    subtotal += len(scores)
                    if limit is not None and count >= limit:
                        result = dict(status="INCOMPLETE_LIMIT", k=k, count=count,
                                      elapsed=time.monotonic()-start)
                        print(json.dumps(result), flush=True)
                        return result
        assert subtotal == branch["count"]
        completed.append(dict(a=a, b=b, q=q, count=subtotal))
        print("BRANCH", k, a, b, q, subtotal, "TOTAL", count,
              "SECONDS", round(time.monotonic()-start, 3), flush=True)
    assert count == EXPECTED[k]
    result = dict(status="PASS", k=k, count=count, minimum_margin=str(target-F(worst, Q*Q)),
                  target=str(target), Q=Q, witness=witness, branches=completed,
                  elapsed=time.monotonic()-start)
    (here / f"order20_balanced_cut6_k{k}.json").write_text(json.dumps(result, indent=2))
    print("PASS", k, count, result["minimum_margin"], "SECONDS", result["elapsed"], flush=True)
    return result


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--k", type=int, choices=(2, 4, 6), required=True)
    ap.add_argument("--limit", type=int)
    ap.add_argument("--batch", type=int, default=128)
    args = ap.parse_args()
    run(args.k, args.limit, args.batch)
