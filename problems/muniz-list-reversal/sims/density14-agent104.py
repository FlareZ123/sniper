#!/usr/bin/env python3
"""Task manifest and exact-result audit for the Muñiz k=14 local-swap check."""
from __future__ import annotations

import argparse
import json
import re
from pathlib import Path


def bound(r: int) -> int:
    return 4 * ((9 * r + 3) // 4) + 2 * r + 26


def analytic(cap: int, a: int, b: int, r: int) -> bool:
    d = b - a
    h = (a - 1) // 2
    return (
        h >= (9 * r + 3) // 4 + 6
        or (d <= a and (d - 1) // 2 > r)
        or (d > a and (d - 1) // 2 > r + min(r, d - a - 1) + 2)
        or max(1, a + b - cap) + 2 * r + 2 <= (b - 1) // 2
    )


def shard_counts(mode: int, n: int, amin: int, amax: int) -> dict[str, int]:
    if mode not in (1, 2):
        raise ValueError(mode)
    r = 12 if mode == 1 else 11
    cap = n - (mode == 2)
    total = analytic_count = finite = 0
    for a in range(amin, min(amax, cap - 1) + 1):
        bs = (cap,) if mode == 1 else range(a + 1, cap + 1)
        for b in bs:
            if a + b <= n:
                continue
            total += 1
            if analytic(cap, a, b, r):
                analytic_count += 1
            else:
                assert a + b <= bound(r), (mode, n, a, b, r, bound(r))
                finite += 1
    assert total == analytic_count + finite
    return {"total": total, "analytic": analytic_count, "finite": finite}


def tasks() -> list[dict[str, int]]:
    out = []
    for n in range(43, 96):
        out.append({"mode": 1, "cap": n, "r": 12, "amin": 1, "amax": n - 1})
    for n in range(43, 131):
        cap = n - 1
        mid = (cap - 1) // 2
        for amin, amax in ((1, mid), (mid + 1, cap - 1)):
            out.append({"mode": 2, "cap": n, "r": 11, "amin": amin, "amax": amax})
    return out


def full_summary() -> dict:
    out = {}
    for mode, r, end in ((1, 12, 158), (2, 11, 148)):
        total = analytic_count = finite = 0
        residual_caps = []
        for n in range(43, end):
            cap = n - (mode == 2)
            c = shard_counts(mode, n, 1, cap - 1)
            total += c["total"]
            analytic_count += c["analytic"]
            finite += c["finite"]
            if c["finite"]:
                residual_caps.append(n)
        out[str(mode)] = {
            "r": r,
            "B_r": bound(r),
            "total": total,
            "analytic": analytic_count,
            "finite": finite,
            "first_residual_cap": min(residual_caps) if residual_caps else None,
            "last_residual_cap": max(residual_caps) if residual_caps else None,
            "residual_caps": len(residual_caps),
        }
    return out


def aggregate(directory: Path) -> dict:
    expected = tasks()
    seen = {}
    for path in directory.glob("result-*.txt"):
        match = re.fullmatch(r"result-(\d+)-(\d+)-(\d+)-(\d+)\.txt", path.name)
        if not match:
            raise SystemExit(f"unexpected artifact filename: {path.name}")
        mode, cap, amin, amax = map(int, match.groups())
        key = (mode, cap, amin, amax)
        if key in seen:
            raise SystemExit(f"duplicate shard: {key}")
        lines = [line.strip() for line in path.read_text().splitlines() if line.strip()]
        if len(lines) != 1 or not lines[0].startswith("PASS "):
            raise SystemExit(f"missing PASS in {path}: {lines[-3:]}")
        fields = {k: int(v) for k, v in re.findall(r"([a-z]+)=(\d+)", lines[0])}
        want = shard_counts(mode, cap, amin, amax)
        for name, value in want.items():
            if fields.get(name) != value:
                raise SystemExit(f"{path.name}: {name}={fields.get(name)} expected {value}")
        if fields.get("mode") != mode or fields.get("n") != cap:
            raise SystemExit(f"{path.name}: mismatched cap/mode: {lines[0]}")
        if fields.get("r") != (12 if mode == 1 else 11):
            raise SystemExit(f"{path.name}: wrong blocker budget")
        seen[key] = fields
    want_keys = {(t["mode"], t["cap"], t["amin"], t["amax"]) for t in expected}
    if set(seen) != want_keys:
        missing = sorted(want_keys - set(seen))
        extra = sorted(set(seen) - want_keys)
        raise SystemExit(f"shard mismatch; missing={missing[:10]}, extra={extra[:10]}")
    summary = full_summary()
    expected_summary = {
        "1": {
            "total": 11385, "analytic": 9581, "finite": 1804,
            "last_residual_cap": 95, "residual_caps": 53,
        },
        "2": {
            "total": 251138, "analytic": 205184, "finite": 45954,
            "last_residual_cap": 130, "residual_caps": 88,
        },
    }
    for mode, vals in expected_summary.items():
        for key, value in vals.items():
            if summary[mode][key] != value:
                raise SystemExit(f"mode {mode} {key}: {summary[mode][key]} != {value}")
    assert summary["1"]["first_residual_cap"] == 43
    assert summary["2"]["first_residual_cap"] == 43
    return {
        "tasks": len(seen),
        "mode1": summary["1"],
        "mode2": summary["2"],
        "verified_shards": len(seen),
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--matrix", action="store_true")
    parser.add_argument("--count-only", action="store_true")
    parser.add_argument("--aggregate", type=Path)
    args = parser.parse_args()
    if args.matrix:
        print(json.dumps({"include": tasks()}, separators=(",", ":")))
    elif args.count_only:
        print(json.dumps({
            "tasks": len(tasks()),
            "mode1": full_summary()["1"],
            "mode2": full_summary()["2"],
        }, indent=2))
    elif args.aggregate:
        print(json.dumps(aggregate(args.aggregate), indent=2))
    else:
        parser.error("choose --matrix, --count-only, or --aggregate DIR")


if __name__ == "__main__":
    main()
