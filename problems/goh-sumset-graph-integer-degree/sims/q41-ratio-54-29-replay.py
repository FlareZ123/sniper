#!/usr/bin/env python3
"""Exact finite census for the first unresolved prime order, q=41.

Target: the ordinary minimum-degree ratio 54/29. The non-self-inclusive
branch reuses the source-pinned A90 finite profile generator with only its
rational target changed. The self-inclusive clique branch is reduced using
Cauchy-Davenport and the B+B / B+C overlap-or-disjoint bound. Both branches
are checked by the exact source-pinned C++ set census. This is exhaustive,
not sampling.
"""
from __future__ import annotations

import argparse
import concurrent.futures
import json
import pathlib
import subprocess
import time

ROOT = pathlib.Path(__file__).resolve().parents[3]
PROBLEM = ROOT / "problems" / "goh-sumset-graph-integer-degree"
GENERATOR = PROBLEM / "sims" / "residual-prime-affine-finite90.cpp"
CENSUS = PROBLEM / "sims" / "residual-prime-affine-census90.cpp"
EXPECTED = {
    GENERATOR: "e52f32116652013969e6bba5a00e0d86dfe54e75",
    CENSUS: "581f5790a5133d734fd51b4c54df0434b76f665a",
}
Q, NUM, DEN = 41, 54, 29
ROW_TIMEOUT = 1800


def run(args: list[str], timeout: int | None = None) -> subprocess.CompletedProcess[str]:
    return subprocess.run(args, check=False, capture_output=True, text=True, timeout=timeout)


def self_inclusive_profiles() -> list[tuple[int, int, int, int, int]]:
    """All t=c profiles that could violate b(c-1)/s <= 54/29.

    Here C+C is disjoint from S, hence |C+C| >= 2c-1 and s <= q-(2c-1).
    Cauchy-Davenport gives s >= 2b+c-1. If B+B and B+C intersect, the
    overlap lemma gives s >= b+2c; if disjoint, s >= 3b+c-2. Therefore
    s >= max(2b+c-1, min(b+2c,3b+c-2)). A strict violation requires
    54s < 29b(c-1).
    """
    rows = []
    for c in range(2, Q + 1):
        for b in range(1, Q - c + 1):
            lo = max(2*b + c - 1, min(b + 2*c, 3*b + c - 2))
            hi = min(Q - (2*c - 1), (DEN*b*(c - 1) - 1) // NUM)
            rows.extend((Q, b, c, s, c) for s in range(lo, hi + 1))
    return rows


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    out = pathlib.Path(args.out)
    logs = out / "census"
    logs.mkdir(parents=True, exist_ok=True)

    source_hashes = {}
    for path, expected in EXPECTED.items():
        got = subprocess.check_output(["git", "hash-object", str(path)], cwd=ROOT, text=True).strip()
        source_hashes[str(path.relative_to(ROOT))] = got
        if got != expected:
            raise SystemExit(f"source blob mismatch: {path.relative_to(ROOT)} {got} != {expected}")

    patched = out / "residual-prime-affine-finite54-29.cpp"
    src = GENERATOR.read_text(encoding="utf-8")
    needle = "int num=4*q-17,den=68;"
    if src.count(needle) != 1:
        raise SystemExit("expected exactly one pinned target declaration")
    patched.write_text(src.replace(needle, "int num=54,den=29;"), encoding="utf-8")

    gen_bin, census_bin = out / "profile-generator", out / "exact-census"
    for source, binary in ((patched, gen_bin), (CENSUS, census_bin)):
        p = run(["g++", "-O3", "-std=c++17", str(source), "-o", str(binary)], 120)
        if p.returncode:
            raise SystemExit(f"compile failed: {source.name}\n{p.stdout}\n{p.stderr}")

    gen = run([str(gen_bin), str(Q), str(Q)], 120)
    if gen.returncode:
        raise SystemExit(f"profile generator failed\n{gen.stdout}\n{gen.stderr}")
    (out / "generator.stdout").write_text(gen.stdout, encoding="utf-8")
    nonclique, raw_rows = [], []
    for line in gen.stdout.splitlines():
        if line.startswith("ROW "):
            f = line.split()
            if len(f) != 9:
                raise SystemExit(f"malformed generator row: {line}")
            row = tuple(map(int, f[1:]))
            if row[0] != Q:
                raise SystemExit(f"wrong quotient in row: {line}")
            raw_rows.append(row)
            nonclique.append(row[:5])
    if len(nonclique) != 60:
        raise SystemExit(f"expected 60 nonclique profiles, got {len(nonclique)}")

    clique = self_inclusive_profiles()
    if len(clique) != 58:
        raise SystemExit(f"expected 58 self-inclusive profiles, got {len(clique)}")
    if any(2*c > Q for _, _, c, _, _ in clique):
        raise SystemExit("self-inclusive profile violates census c<=q/2")

    # The exact census must find these two known configurations.
    sanity = [
        ("ordinary-clique-equality", (Q, 9, 7, 29, 6)),
        ("self-inclusive-clique", (Q, 4, 3, 13, 3)),
    ]
    sanity_results = []
    for name, row in sanity:
        p = run([str(census_bin), *(str(x) for x in row)], ROW_TIMEOUT)
        if p.returncode != 1 or "WITNESS" not in p.stdout:
            raise SystemExit(f"known-witness self-test failed ({name}): exit={p.returncode}\n{p.stdout}\n{p.stderr}")
        sanity_results.append({"name": name, "profile": row, "stdout": p.stdout, "stderr": p.stderr})
        print(f"SELF-TEST PASS {name}: {row}", flush=True)

    jobs = [("nonclique", r) for r in nonclique] + [("self-inclusive", r) for r in clique]
    if len(jobs) != 118:
        raise SystemExit(f"expected 118 candidate profiles, got {len(jobs)}")
    (out / "candidate-profiles.json").write_text(json.dumps({
        "target": "54/29", "q": Q,
        "nonclique_generator_rows": raw_rows,
        "self_inclusive_profiles": clique,
    }, indent=2) + "\n", encoding="utf-8")

    def check_one(item):
        kind, row = item
        q, b, c, s, t = row
        name = f"{kind}-b{b}-c{c}-s{s}-t{t}"
        started = time.monotonic()
        try:
            p = run([str(census_bin), str(q), str(b), str(c), str(s), str(t)], ROW_TIMEOUT)
            elapsed = time.monotonic() - started
            status = "excluded" if p.returncode == 0 else (
                "witness" if p.returncode == 1 and "WITNESS" in p.stdout else "error"
            )
            output = p.stdout + (("\nSTDERR:\n" + p.stderr) if p.stderr else "")
            (logs / f"{name}.log").write_text(output, encoding="utf-8")
            return {"name": name, "kind": kind, "profile": row, "status": status,
                    "returncode": p.returncode, "seconds": round(elapsed, 3),
                    "output": p.stdout[-4000:]}
        except subprocess.TimeoutExpired as exc:
            elapsed = time.monotonic() - started
            stdout = exc.stdout.decode(errors="replace") if isinstance(exc.stdout, bytes) else (exc.stdout or "")
            stderr = exc.stderr.decode(errors="replace") if isinstance(exc.stderr, bytes) else (exc.stderr or "")
            (logs / f"{name}.timeout.log").write_text(stdout + "\nSTDERR:\n" + stderr, encoding="utf-8")
            return {"name": name, "kind": kind, "profile": row, "status": "timeout",
                    "seconds": round(elapsed, 3), "output": (stdout + stderr)[-4000:]}

    results = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        futures = [pool.submit(check_one, job) for job in jobs]
        for future in concurrent.futures.as_completed(futures):
            r = future.result()
            results.append(r)
            print(f"{r['status'].upper()} {r['name']} seconds={r['seconds']}", flush=True)

    results.sort(key=lambda r: (r["kind"], *r["profile"]))
    failures = [r for r in results if r["status"] != "excluded"]
    summary = {
        "target": "54/29", "q": Q, "source_hashes": source_hashes,
        "generator_summary": gen.stdout.splitlines()[-1] if gen.stdout.splitlines() else "",
        "nonclique_profile_count": len(nonclique),
        "self_inclusive_profile_count": len(clique),
        "candidate_profile_count": len(jobs),
        "completed_exclusions": sum(r["status"] == "excluded" for r in results),
        "witnesses_or_incomplete": failures,
        "sanity_checks": sanity_results, "results": results,
    }
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    if failures:
        print(f"INCOMPLETE: {len(failures)} profiles produced witnesses, errors or timeouts.", flush=True)
        return 1
    print("PASS: all 118 strict-counterexample profiles excluded; M(C_41)=54/29.", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
