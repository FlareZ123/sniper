#!/usr/bin/env python3
"""Run one fixed shard, saving every result before attempting the next case."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile
import time

from four_ratio_common35 import CAP, HERE, PINS, SHARDS, inputs, parse_case


def save(path, value):
    temp = path.with_suffix(".tmp")
    temp.write_text(json.dumps(value, sort_keys=True, indent=2)+"\n")
    temp.replace(path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--shard", type=int, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    assert 0 <= args.shard < SHARDS
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=True)
    start = time.monotonic()
    deadline = start+18*60  # reserve two minutes for upload within the 20m job
    record = dict(schema="agent35-four-ratio-shard-v1", shard=args.shard,
                  shards=SHARDS, node_cap=CAP, pins=PINS,
                  head=os.environ.get("GITHUB_SHA"), run=os.environ.get("GITHUB_RUN_ID"),
                  expected_ids=[], results=[], finished=False, error=None)
    receipt = out/"receipt.json"
    save(receipt, record)
    try:
        manifest = inputs()
        cases = [c for c in manifest["cases"] if c["id"] != 0 and c["id"]%SHARDS == args.shard]
        record["expected_ids"] = [c["id"] for c in cases]
        save(receipt, record)
        with tempfile.TemporaryDirectory(prefix="four-ratio35-") as temp:
            binary = Path(temp)/"four_ratio_edge35"
            command = ["g++", "-O3", "-std=c++17", str(HERE/"four_ratio_edge35.cpp"), "-o", str(binary)]
            compiled = subprocess.run(command, capture_output=True, text=True, timeout=120)
            (out/"compile.stdout").write_text(compiled.stdout)
            (out/"compile.stderr").write_text(compiled.stderr)
            record["compile_flags"] = ["-O3", "-std=c++17"]
            record["compile_exit"] = compiled.returncode
            save(receipt, record)
            assert compiled.returncode == 0, "compilation failed"
            for case in cases:
                remaining = deadline-time.monotonic()
                if remaining <= 1:
                    record["error"] = "shard deadline before next case"
                    break
                index = case["id"]
                command = [str(binary), "one", str(case["order"]), *map(str,case["targets"]), str(CAP)]
                before = time.monotonic()
                try:
                    result = subprocess.run(command, capture_output=True, text=True, timeout=remaining)
                except subprocess.TimeoutExpired as error:
                    stdout = error.stdout or ""
                    stderr = error.stderr or ""
                    if isinstance(stdout, bytes): stdout = stdout.decode(errors="replace")
                    if isinstance(stderr, bytes): stderr = stderr.decode(errors="replace")
                    (out/f"case-{index:04d}.stdout").write_text(stdout)
                    (out/f"case-{index:04d}.stderr").write_text(stderr)
                    record["results"].append(dict(id=index,result="TIMEOUT",elapsed=time.monotonic()-before))
                    record["error"] = "shard deadline during case"
                    save(receipt,record)
                    break
                (out/f"case-{index:04d}.stdout").write_text(result.stdout)
                (out/f"case-{index:04d}.stderr").write_text(result.stderr)
                row = parse_case(result.stdout,case)
                assert result.returncode == {"UNSAT":0,"SAT":1,"UNKNOWN":3}[row["result"]]
                row.update(exit_code=result.returncode, elapsed=time.monotonic()-before)
                record["results"].append(row)
                save(receipt,record)
                print(json.dumps({key:row[key] for key in ("id","result","nodes","elapsed")}),flush=True)
                if row["result"] == "SAT":
                    record["error"] = "counterexample reported; literal witness retained"
                    break
            record["finished"] = len(record["results"]) == len(cases) and record["error"] is None
    except Exception as error:
        record["error"] = f"{type(error).__name__}: {error}"
    record["elapsed"] = time.monotonic()-start
    save(receipt,record)
    success = record["finished"] and all(row["result"] == "UNSAT" for row in record["results"])
    print(json.dumps(dict(shard=args.shard,success=success,finished=record["finished"],error=record["error"])))
    return 0 if success else 1


if __name__ == "__main__":
    raise SystemExit(main())
