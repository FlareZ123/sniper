#!/usr/bin/env python3
"""Verify exact Agent 42 n=21 first-tail-run signed-transfer logs."""
import hashlib
import math
import re
import sys

CAP = 1_000_000_000

def fields(line):
    return {k: v for k, v in re.findall(r"(\w+)=([^\s]+)", line)}

def verify(path, A, D, expected_t, expected_L, max_h):
    raw = open(path, "rb").read()
    text = raw.decode()
    meta_match = re.search(r"n=(\d+) t=(\d+) L=(\d+) full=(\d+) total=(\d+)", text)
    assert meta_match, f"{path}: missing census metadata"
    n, t, L, full, total = map(int, meta_match.groups())
    assert (n, t, L) == (21, expected_t, expected_L)
    def census(p):
        return sum(math.comb(L, k) * math.perm(p, k) * 2 ** (p-k)
                   for k in range(min(L, p) + 1))
    assert full == census(t)
    assert total == sum(census(p) for p in range(t + 1))
    rows = []
    for line in text.splitlines():
        if line.startswith("h="):
            d = fields(line)
            rows.append({k: int(v) for k, v in d.items()})
    assert rows and len(rows) == rows[-1]["h"] + 1
    assert rows[-1]["h"] <= max_h
    scale = 1
    for h, row in enumerate(rows):
        assert row["h"] == h
        assert row["phase"] == (-h) % t
        assert row["scale"] == scale
        assert row["init"] == CAP // max(1, A, abs(A-D*t))
        assert row["min"] <= row["empty"] <= row["max"]
        m = max(abs(row["min"]), abs(row["max"]))
        assert row["div"] == max(1, (n*m + CAP - 1) // CAP)
        if 23 <= h < rows[-1]["h"]:
            assert row["empty"] > 0, (path, h, row["empty"])
        scale *= row["div"]
    assert rows[-1]["min"] > 0, (path, rows[-1])
    earlier = [r["empty"] for r in rows if 23 <= r["h"] < rows[-1]["h"]]
    digest = hashlib.sha256(raw).hexdigest()
    result = {
        "n": n, "t": t, "L": L, "H": rows[-1]["h"],
        "terminal_min": rows[-1]["min"],
        "min_earlier_empty": min(earlier) if earlier else None,
        "full_states": full, "total_states": total, "sha256": digest,
    }
    print("PASS", result, flush=True)
    return result

def main():
    if len(sys.argv) != 6:
        raise SystemExit("usage: verify_n21_run24.py A D H T10_LOG T11_LOG")
    A, D, H = map(int, sys.argv[1:4])
    assert A > 0 and D > 0 and H > 0
    low = verify(sys.argv[4], A, D, 10, 8, H)
    high = verify(sys.argv[5], A, D, 11, 7, H)
    summary = f"""# Agent 42: exact n=21 adjacent 10→11 transfer

Common hazard separator: {A}/{D} = {A/D:.12g}.

- Meter 10 (positive sign, L=8): terminal horizon {low['H']}, all-state minimum {low['terminal_min']}, full states {low['full_states']}, total states {low['total_states']}, log SHA-256 `{low['sha256']}`.
- Meter 11 (negative sign, L=7): terminal horizon {high['H']}, all-state minimum {high['terminal_min']}, full states {high['full_states']}, total states {high['total_states']}, log SHA-256 `{high['sha256']}`.

The exact first-tail-run quotient is valid because n−L≥t+2 on both sides. The signed certificates give E[R|success, t=10] < {A}/{D} < E[R|success, t=11] at every length m≥23: positivity at the terminal all-state horizon propagates, and all intervening empty-state entries are checked. The source's exact short-containment theorem covers m≤23 (strict from m≥12). The literal small-queue quotient checker is run separately in this workflow. This is a fixed-street companion, not a solution of full Conjecture 1.
"""
    open("artifacts/summary.md", "w").write(summary)
    print(summary, flush=True)

if __name__ == "__main__":
    main()
