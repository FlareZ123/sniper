#!/usr/bin/env python3
"""Require every fixed case exactly once and UNSAT; preserve failure diagnostics."""
import argparse
import json
import os
from pathlib import Path

from four_ratio_common35 import CAP, HERE, PINS, SHARDS, coverage, inputs, parse_case, sha


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--artifacts", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    args.out.mkdir(parents=True,exist_ok=True)
    report = dict(schema="agent35-four-ratio-aggregate-v1",status="INCOMPLETE",
                  head=os.environ.get("GITHUB_SHA"), run=os.environ.get("GITHUB_RUN_ID"),
                  pins=PINS,node_cap=CAP,errors=[],orders=[],shards=[],cases=[])
    found, seen_shards = {}, set()
    try:
        manifest = inputs()
        cases = manifest["cases"]
        found[0] = parse_case((HERE/"four_ratio35_54_pilot.log").read_text(),cases[0])
        assert found[0]["result"] == "UNSAT"
        for path in sorted(args.artifacts.rglob("receipt.json")):
            try:
                receipt = json.loads(path.read_text())
                shard = receipt["shard"]
                assert 0 <= shard < SHARDS and shard not in seen_shards
                seen_shards.add(shard)
                assert receipt["pins"] == PINS and receipt["node_cap"] == CAP and receipt["shards"] == SHARDS
                if report["head"] is not None:
                    assert receipt["head"] == report["head"]
                expected_ids = [i for i in range(1,len(cases)) if i%SHARDS == shard]
                assert receipt["expected_ids"] == expected_ids
                actual_ids = [r["id"] for r in receipt["results"]]
                assert len(actual_ids) == len(set(actual_ids)) and all(i in expected_ids for i in actual_ids)
                assert receipt.get("compile_exit") == 0 and receipt.get("compile_flags") == ["-O3","-std=c++17"]
                for stored in receipt["results"]:
                    index = stored["id"]
                    assert index not in found
                    assert stored["result"] in ("SAT","UNSAT","UNKNOWN"), (index,stored["result"])
                    stdout_path = path.parent/f"case-{index:04d}.stdout"
                    row = parse_case(stdout_path.read_text(),cases[index])
                    for key,value in row.items():
                        assert stored[key] == value, (index,key)
                    assert stored["exit_code"] == {"UNSAT":0,"SAT":1,"UNKNOWN":3}[row["result"]]
                    row["stdout_sha256"] = sha(stdout_path)
                    found[index] = row
                assert actual_ids == expected_ids and receipt["finished"] and receipt["error"] is None
                report["shards"].append(dict(shard=shard,cases=len(actual_ids),receipt_sha256=sha(path)))
            except Exception as error:
                report["errors"].append(f"{path}: {type(error).__name__}: {error}")
        missing_shards = sorted(set(range(SHARDS))-seen_shards)
        missing_cases = sorted(set(range(len(cases)))-set(found))
        if missing_shards: report["errors"].append(dict(missing_shards=missing_shards))
        if missing_cases: report["errors"].append(dict(missing_cases=missing_cases))
        bad = {i:r["result"] for i,r in found.items() if r["result"] != "UNSAT"}
        if bad: report["errors"].append(dict(non_unsat=bad))
        report["orders"] = coverage(manifest)
        if not report["errors"] and len(found) == len(cases) and len(seen_shards) == SHARDS:
            report["status"] = "PASS"
    except Exception as error:
        report["errors"].append(f"{type(error).__name__}: {error}")
    report["cases"] = [found[i] for i in sorted(found)]
    report["total"] = dict(observed=len(found),unsat=sum(r["result"]=="UNSAT" for r in found.values()),
                           nodes=sum(r["nodes"] for r in found.values()),expected=1229)
    (args.out/"aggregate.json").write_text(json.dumps(report,sort_keys=True,indent=2)+"\n")
    (args.out/"combined-cases.log").write_text("".join(r["line"]+"\n" for r in report["cases"]))
    print(json.dumps(dict(status=report["status"],**report["total"],errors=report["errors"]),sort_keys=True))
    return 0 if report["status"] == "PASS" else 1


if __name__ == "__main__":
    raise SystemExit(main())
