"""Replay the complete A37 finite frontier (C++17, exact integer arithmetic).

Run from any directory. The default source is next to this file; --source
selects another location. A nonzero census exit or a missing EXCLUDED row
aborts instead of certifying the corresponding case.
"""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile
import time


def run_case(binary, source_hash, g, small):
    args = [str(binary), str(g), "11" if small else "14",
            "--no-small-h-cut" if small else "--small-h-cut",
            "1" if small else "0", "4" if small else "17"]
    if not small:
        args.append("--canonical-gap")
    start = time.monotonic()
    completed = subprocess.run(args, text=True, capture_output=True, check=True)
    rows = [json.loads(line) for line in completed.stdout.splitlines() if line.strip()]
    assert rows and rows[-1]["status"] == "EXCLUDED", completed.stdout
    assert all(row["status"] in ("depth", "EXCLUDED") for row in rows)
    return {"g": g, "small_h": small, "args": args[1:],
            "source_sha256": source_hash, "exit_code": completed.returncode,
            "seconds": time.monotonic()-start, "last": rows[-1], "rows": rows}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=Path(__file__).with_name("bayonet_frontier37.cpp"))
    parser.add_argument("--output", type=Path, default=Path("complete_frontier37_results.json"))
    parser.add_argument("--general", type=int, nargs="*", default=[8, 9, 10, 11, 12, 13, 14, 0])
    parser.add_argument("--skip-small", action="store_true")
    args = parser.parse_args()
    source_hash = hashlib.sha256(args.source.read_bytes()).hexdigest()
    results = []
    with tempfile.TemporaryDirectory(prefix="frontier37-") as temp:
        binary = Path(temp)/"frontier"
        subprocess.run(["g++", "-std=c++17", "-O3", str(args.source), "-o", str(binary)], check=True)
        cross = subprocess.run([str(binary), "--check-sp"], text=True, capture_output=True, check=True)
        crosscheck = json.loads(cross.stdout)
        assert crosscheck["status"] == "PASS"
        print(json.dumps(crosscheck), flush=True)
        cases = ([] if args.skip_small else [(g, True) for g in [8, 9, 10, 11, 0]])
        cases += [(g, False) for g in args.general]
        for g, small in cases:
            result = run_case(binary, source_hash, g, small)
            results.append(result)
            print(json.dumps(result["last"]), flush=True)
            args.output.write_text(json.dumps({"source_sha256": source_hash,
                "incremental_SP_crosscheck": crosscheck, "cases": results}, indent=2)+"\n")


if __name__ == "__main__":
    main()
