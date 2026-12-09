"""Independent exact-clock/rank check for Agent61's image-gap theorem.

This checks every state in finite surrogate circuits with deliberately
workspace-mixing reversible prefixes. It is not a QBF proof or a substitute
for the analytic review. No author's diagnostic is imported.
"""
from collections import Counter
import hashlib
import json
from pathlib import Path
import random


def compose(f, g):
    return [f[g[x]] for x in range(len(f))]


def inverse(f):
    inv = [0] * len(f)
    for x, y in enumerate(f):
        inv[y] = x
    return inv


def power(f, n):
    ans = list(range(len(f)))
    while n:
        if n & 1:
            ans = compose(f, ans)
        f = compose(f, f)
        n >>= 1
    return ans


def run_case(seed, truth):
    D, workspace = 8, 2
    size = D * workspace
    rng = random.Random(seed)
    first = list(range(size))
    second = list(range(size))
    rng.shuffle(first)
    rng.shuffle(second)
    target = [D * (x // D) + ((x % D + truth) % D)
              for x in range(size)]
    third = compose(target, inverse(compose(second, first)))
    E = [first, second, third]
    assert compose(third, compose(second, first)) == target
    H = [x - 1 if x % D == 1 else x for x in range(size)]
    B = D * (len(E) + 1)
    u, v = 37, 41
    assert u > B and v > B
    L = u * v
    C = 1 << (L - 1).bit_length()
    beta = C * pow(v, -1, u) % u
    alpha = (C - beta * v) // u
    assert alpha > 0 and beta > 0 and alpha * u + beta * v == C
    successor = []
    phases = []
    for c in range(C):
        origin, cycle = (0, u) if c < alpha * u else (alpha * u, v)
        block, phase = divmod(c - origin, cycle)
        successor.append(origin + block * cycle + (phase + 1) % cycle)
        phases.append(phase)
    assert sorted(successor) == list(range(C))
    assert power(successor, L) == list(range(C))
    P = []
    for c, phase in enumerate(phases):
        gate = (E + [H])[phase % (len(E) + 1)] if phase < B else list(range(size))
        P.extend(successor[c] * size + gate[x] for x in range(size))
    p_fibers = Counter(P)
    assert max(p_fibers.values()) == 2
    assert len(p_fibers) * D >= len(P) * (D - 1)
    F = power(P, L)
    assert all(F[x] // size == x // size for x in range(len(F)))
    assert compose(F, F) == F
    f_fibers = Counter(F)
    profile = dict(sorted(Counter(f_fibers.values()).items()))
    expected = ({D: len(F) // D} if truth else
                {1: len(F) * (D - 2) // D, 2: len(F) // D})
    assert profile == expected, (profile, expected)
    return {"seed": seed, "truth": bool(truth), "D": D,
            "workspace_states": workspace, "data_word_length": B,
            "u": u, "v": v, "clock_encodings": C,
            "alpha": alpha, "beta": beta, "schedule_period": L,
            "states": len(F), "substep_rank": len(p_fibers),
            "full_step_rank": len(f_fibers), "full_step_fiber_profile": profile,
            "full_step_idempotent": True, "status": "PASS"}


if __name__ == "__main__":
    cases = [run_case(seed, truth) for seed in (46, 61, 46061) for truth in (0, 1)]
    out = {"status": "PASS", "scope": "Exact all-encoding clock and rotated-word rank; surrogate reversible words with workspace-mixing prefixes; no QBF or Lean claim",
           "reviewed_proof_blob": "398256215b44f4e409355a1180697092c5c013a0",
           "cases": cases, "states_checked": sum(c["states"] for c in cases)}
    Path("review-image-rank-agent46.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({"status": out["status"], "cases": len(cases),
                      "states_checked": out["states_checked"]}))
