#!/usr/bin/env python3
"""Rebuild the exact 11-edge candidate layer and replay one minimal bicycle."""
import json
import os
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
OUT = Path(os.environ["SNIPER_REPLAY_OUT"]).resolve()
KNOWN = {
    ("theta", 1, 3, 3),
    ("theta", 2, 2, 4),
    ("theta", 2, 2, 5),
    ("figure8", 4, 4),
}
EXPECTED = {
    ("theta", 1, 3, 5), ("barbell", 1, 4, 4), ("theta", 3, 3, 3),
    ("theta", 1, 3, 6), ("theta", 2, 2, 6), ("figure8", 4, 6),
    ("theta", 3, 3, 4), ("barbell", 2, 4, 4), ("theta", 2, 4, 4),
    ("barbell", 1, 4, 6), ("barbell", 3, 4, 4), ("figure8", 4, 7),
    ("theta", 1, 3, 7), ("theta", 1, 5, 5), ("theta", 2, 2, 7),
    ("theta", 2, 4, 5), ("theta", 3, 3, 5), ("theta", 3, 4, 4),
}

def run(cmd, **kwargs):
    return subprocess.run(cmd, check=True, **kwargs)

def connected_active_ten(line):
    adj = [set() for _ in range(10)]
    for token in line.split():
        if len(token) != 2 or not token.isdigit():
            raise ValueError("bad edge token: " + token)
        u, v = int(token[0]), int(token[1])
        adj[u].add(v)
        adj[v].add(u)
    active = {i for i, ns in enumerate(adj) if ns}
    if len(active) != 10:
        return False
    seen = {0}
    stack = [0]
    while stack:
        u = stack.pop()
        for v in adj[u] - seen:
            seen.add(v)
            stack.append(v)
    return seen == active

def main():
    if len(sys.argv) < 2:
        raise SystemExit("usage: p5_bicycle11_replay110.py CASE_INDEX [SOLVER_SECONDS] [SEED]")
    index = int(sys.argv[1])
    limit = int(sys.argv[2]) if len(sys.argv) > 2 else 250
    seed = int(sys.argv[3]) if len(sys.argv) > 3 else 0
    if not 0 <= index < 18 or not 1 <= limit <= 600:
        raise SystemExit("invalid index or solver limit")
    OUT.mkdir(parents=True, exist_ok=True)
    exe = OUT / "p5_frontier110"
    all_layer = OUT / "layer11_all.txt"
    connected_layer = OUT / "layer11_connected.txt"
    cases_path = OUT / "bicycle11_all_cases.json"
    new_cases_path = OUT / "bicycle11_new_cases.json"
    census_log = OUT / "census.stderr"
    bicycle_log = OUT / "bicycle11.stdout"

    run(["g++", "-O3", "-std=c++17", "-o", str(exe),
         str(HERE / "p5_frontier110.cpp")], cwd=HERE, timeout=60)
    with all_layer.open("w", encoding="utf-8") as stream, census_log.open("w", encoding="utf-8") as err:
        proc = subprocess.run([str(exe), "11", "1"], cwd=HERE, stdout=stream, stderr=err, timeout=120)
        if proc.returncode != 0:
            raise RuntimeError("p5_frontier110 failed: " + str(proc.returncode))
    rows = all_layer.read_text(encoding="utf-8").splitlines()
    kept = [line for line in rows if connected_active_ten(line)]
    connected_layer.write_text("\n".join(kept) + "\n", encoding="utf-8")
    if len(rows) != 228 or len(kept) != 182:
        raise RuntimeError(f"candidate census changed: all={len(rows)} connected_active10={len(kept)}")

    with bicycle_log.open("w", encoding="utf-8") as stream:
        run([sys.executable, str(HERE / "bicycle11_110.py"), str(connected_layer), str(cases_path)],
            cwd=HERE, stdout=stream, stderr=subprocess.STDOUT, timeout=120)
    cases = json.loads(cases_path.read_text(encoding="utf-8"))
    signatures = {tuple(x["signature"]) for x in cases}
    new_cases = [x for x in cases if tuple(x["signature"]) not in KNOWN]
    new_signatures = {tuple(x["signature"]) for x in new_cases}
    if len(cases) != 22 or new_signatures != EXPECTED or len(new_cases) != 18:
        raise RuntimeError(f"minimal-core census changed: all={len(cases)} new={len(new_cases)}")
    new_cases_path.write_text(json.dumps(new_cases, indent=2) + "\n", encoding="utf-8")
    inventory = {
        "all_candidate_graphs": len(rows),
        "connected_active_ten_candidate_graphs": len(kept),
        "distinct_minimal_bicyclic_cores": len(cases),
        "previously_excluded_cores": sorted([list(x) for x in signatures if x in KNOWN]),
        "new_core_count": len(new_cases),
        "new_core_signatures": [list(x) for x in sorted(new_signatures)],
        "case_index": index,
        "case": new_cases[index],
        "solver_limit_seconds": limit,
        "seed": seed,
    }
    (OUT / "inventory.json").write_text(json.dumps(inventory, indent=2) + "\n", encoding="utf-8")
    print("CORE_INVENTORY " + json.dumps(inventory, sort_keys=True), flush=True)

    scan_out = OUT / "scan"
    run([sys.executable, str(HERE / "scan_bicycle110.py"), str(new_cases_path),
         "--out", str(scan_out), "--limit", str(limit), "--seed", str(seed),
         "--jobs", "1", "--indices", str(index)], cwd=HERE,
        timeout=limit + 20 + 600 + 60)
    result_path = scan_out / f"{index}-{seed}.json"
    result = json.loads(result_path.read_text(encoding="utf-8"))
    if result.get("status") not in ("PASS", "SAT_CHECKED"):
        raise RuntimeError("core replay not conclusively checked: " + json.dumps(result))
    print("VERIFIED_CORE " + json.dumps(result, sort_keys=True), flush=True)

if __name__ == "__main__":
    main()
