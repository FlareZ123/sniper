#!/usr/bin/env python3
"""Replay pinned Agent13 terminal sources with Node; Python stdlib only.

Reports are written to --out or SNIPER_REPLAY_OUT (default ./replay-out).
Supply --expected-report to compare the complete witness report with its
pinned stored Git blob. No network access or packages are used.
"""
from __future__ import annotations
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

DOUBLE = "1aa1e4cb254f362c66a40849cd3197e945382648"
C4 = "006002a773602217d2fc0e49a8a00140a07f8530"
REPORT = "5277123f80f3a03182d4c729775ac4a6846a8e6a"
SEVEN = "c30d5d8692e2c816aac525ef3438ca04d5985378"


def read_pinned(path: Path, expected: str) -> bytes:
    data = path.read_bytes()
    actual = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    if actual != expected:
        raise RuntimeError(f"{path}: blob {actual}, expected {expected}")
    return data


def run_json(node: str, source: Path, flags: list[str], timeout: int) -> dict:
    p = subprocess.run([node, str(source), *flags], check=False, text=True,
                       encoding="utf-8", stdout=subprocess.PIPE,
                       stderr=subprocess.PIPE, timeout=timeout)
    if p.returncode:
        raise RuntimeError(f"{source.name} exited {p.returncode}\n"
                           f"{p.stderr[-12000:]}\n{p.stdout[-12000:]}")
    try:
        result = json.loads(p.stdout)
    except json.JSONDecodeError as error:
        raise RuntimeError(f"{source.name}: invalid JSON\n{p.stdout[-2000:]}") from error
    if not isinstance(result, dict):
        raise RuntimeError(f"{source.name}: expected JSON object")
    return result


def require(actual, expected, label: str) -> None:
    if actual != expected:
        raise RuntimeError(f"{label}: mismatch; actual={actual!r}, expected={expected!r}")


def write_json(path: Path, value: dict) -> str:
    data = (json.dumps(value, ensure_ascii=False, sort_keys=True, indent=2) + "\n").encode()
    path.write_bytes(data)
    return hashlib.sha256(data).hexdigest()


def main() -> int:
    here = Path(__file__).resolve().parent
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--double-source", type=Path,
                        default=here / "small_double_terminal_agent13.js")
    parser.add_argument("--c4-source", type=Path,
                        default=here / "sole_c4_terminal_agent13.js")
    parser.add_argument("--seven-source", type=Path,
                        default=here / "seven_rank3_terminal_agent13.js")
    parser.add_argument("--expected-report", type=Path)
    parser.add_argument("--node", default="node")
    parser.add_argument("--out", type=Path,
                        default=Path(os.environ.get("SNIPER_REPLAY_OUT", "replay-out")))
    parser.add_argument("--timeout", type=int, default=1200)
    parser.add_argument("--rebuild-initial", action="store_true")
    args = parser.parse_args()
    if args.timeout <= 0:
        parser.error("--timeout must be positive")
    first, second = args.double_source.resolve(), args.c4_source.resolve()
    read_pinned(first, DOUBLE)
    read_pinned(second, C4)
    third = args.seven_source.resolve()
    read_pinned(third, SEVEN)
    output = args.out.resolve()
    output.mkdir(parents=True, exist_ok=True)
    flags = ["--emit-witnesses"]
    if args.rebuild_initial:
        flags.append("--rebuild-initial")
    result = run_json(args.node, first, flags, args.timeout)
    summary = result["summary"]
    require(summary["initial"],
            {"rank4": 357, "rank3": 134, "qSystemsRank4": 781, "qSystemsRank3": 63326},
            "initial cover")
    require(summary["commonW"],
            {"cases": 490, "systems": 1790, "checkedContradictions": 1786,
             "checkedAnnihilatorObstructions": 4}, "common-W certificate")
    require(len(result["commonW"]["witnesses"]), 1786, "common-W witnesses")
    require(len(result["singleImages"]["witnesses"]), 517, "single-fiber witnesses")
    require(summary["witnessNonzeros"], 21810, "witness nonzero coefficients")
    require(summary["rank4AB"]["countSurvivors"], 0, "rank4 A/B survivors")
    require(summary["rank3AB"]["remaining"], 7, "reported separate frontier")
    for record in result["punctures"]:
        require(record["fixed"][0] ^ record["fixed"][1], 1, "equal-pair alignment")
    if args.expected_report is not None:
        expected = json.loads(read_pinned(args.expected_report.resolve(), REPORT))
        require(result, expected, "complete stored witness report")
    digest_first = write_json(output / "small-double-terminal.json", result)

    other = run_json(args.node, second, [], args.timeout)
    require(other["domainSizes"], [7, 1, 7, 1], "C4 domains")
    require(other["edges"], 26, "C4 edges")
    require(other["rectangles"], 4, "C4 rectangles")
    require(other["matchingProducts"], 9162, "C4 matching products")
    require(other["topContradictions"], 9162, "C4 contradictions")
    require(other["survivors"], 0, "C4 survivors")
    digest_second = write_json(output / "sole-c4-terminal.json", other)
    last = run_json(args.node, third, ["--emit-details"], args.timeout)
    require(last["summary"], {
        "rawPunctures": 28, "smallSupportGraphTests": 147,
        "smallMaximalRectangles": 12, "rankFourGeometryChecks": 64,
        "largeInsidePlanes": 4, "remainingConstantProfiles": 2,
        "properZeroLength": 20}, "seven-case certificate")
    digest_third = write_json(output / "seven-rank3-terminal.json", last)
    replay = {
        "status": "PASS",
        "scope": "Complete 491-case constant-two-double terminal, conditional on the explicit analytic and initial-cover premises.",
        "sources": {"small_double": DOUBLE, "sole_c4": C4, "seven_rank3": SEVEN},
        "full_expected_report_compared": args.expected_report is not None,
        "reports": {"small-double-terminal.json": digest_first,
                    "sole-c4-terminal.json": digest_second,
                    "seven-rank3-terminal.json": digest_third},
        "small_double_summary": summary,
        "sole_c4": other,
        "seven_rank3": last["summary"],
    }
    write_json(output / "replay-summary.json", replay)
    print(json.dumps(replay, indent=2))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (OSError, RuntimeError, subprocess.TimeoutExpired) as error:
        print(f"Replay failed: {error}", file=sys.stderr)
        raise SystemExit(1)
