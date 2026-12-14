#!/usr/bin/env python3
"""Rebuild the complete literal mixed-profile theorem from source in isolation.

Usage: python check_mixed_star_agent9.py --lean /path/to/lean
Only Python's standard library and Lean 4.36.0-rc2 with Std are needed.
No preexisting project .olean is used. Each imported project module is built
from its adjacent .lean source into a fresh temporary directory.
"""

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
from datetime import datetime, timezone


MODULES = [
    "MixedInterface9",
    "MixedOverlap9",
    "SparseBoundary9",
    "MixedRootGate9",
    "MixedDomination9",
    "MixedNeighborhood9",
    "MixedPortCount9",
    "K4Tip9",
    "MixedStar9",
]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", required=True, help="Lean 4.36.0-rc2 executable")
    parser.add_argument("--output", type=Path, help="Optional JSON replay record")
    parser.add_argument("--timeout", type=int, default=300,
                        help="Per-module wall-clock allowance in seconds (default: 300)")
    args = parser.parse_args()
    base = Path(__file__).resolve().parent
    lean = str(Path(args.lean).resolve())
    version = subprocess.run([lean, "--version"], check=True, text=True,
                             capture_output=True).stdout.strip()
    report = {
        "checked_at_utc": datetime.now(timezone.utc).isoformat(),
        "toolchain": version,
        "isolated_source_rebuild": True,
        "project_imports": "fresh temporary directory only",
        "flags": ["-j1", "--error=hasSorry", "-DwarningAsError=true"],
        "theorem": "MixedStar9.literal_mixed_saturation_forces_induced_K14",
        "scope": "Actual simple Fin n graph, n>=6, adjacent counted cubic a,b; "
                 "every other counted degree is four. Literal recomputed-degree "
                 "increasing-or-decreasing Hamilton saturation implies an "
                 "explicit induced K1,4. No assumed port or path-interface axioms.",
        "modules": [],
        "passed": False,
    }
    with tempfile.TemporaryDirectory(prefix="agent9-lean-rebuild-", dir=base) as tmp:
        env = dict(os.environ)
        env["LEAN_PATH"] = tmp
        for module in MODULES:
            source = base / (module + ".lean")
            before = source.read_bytes()
            digest = hashlib.sha256(before).hexdigest()
            blob = hashlib.sha1(b"blob " + str(len(before)).encode() + b"\0" + before).hexdigest()
            command = [lean, "-j1", "--error=hasSorry", "-DwarningAsError=true",
                       "-o", str(Path(tmp) / (module + ".olean")), str(source)]
            proc = subprocess.run(command, cwd=base, env=env, text=True,
                                  capture_output=True, timeout=args.timeout)
            output = proc.stdout + proc.stderr
            same = source.read_bytes() == before
            ok = proc.returncode == 0 and same and "sorryAx" not in output
            report["modules"].append({
                "file": module + ".lean", "sha256": digest, "git_blob": blob,
                "bytes": len(before), "exit_code": proc.returncode,
                "unchanged_during_build": same, "passed": ok,
                "axiom_reports": output.splitlines(),
            })
            print(f"{module}: {'PASS' if ok else 'FAIL'} ({len(before)} bytes)", flush=True)
            if not ok:
                print(output, flush=True)
                break
        report["passed"] = (len(report["modules"]) == len(MODULES)
                            and all(r["passed"] for r in report["modules"]))
    if args.output:
        args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({"passed": report["passed"], "modules": len(report["modules"]),
                      "theorem": report["theorem"]}), flush=True)
    raise SystemExit(0 if report["passed"] else 1)


if __name__ == "__main__":
    main()
