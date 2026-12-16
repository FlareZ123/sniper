#!/usr/bin/env python3
"""Complete finite replay. Requires only Python3 and a C++17 compiler.

The seven fallback identities are asserted, not discovered silently. The
five small cases receive full Bell-partition minimax replay. The two order11
cases receive a hybrid proof: every hard singleton partition is solved by
exact minimax, followed by every color-class merge needed for its entire
coarsening cone. All other cases use fixed-set certificates.
"""
from pathlib import Path
from collections import Counter
import hashlib
import json
import platform
import subprocess
import tempfile
from generate_cases import all_cases

BASE = Path(__file__).resolve().parent
SMALL_FALLBACKS = {2286, 37882254, 68191118, 100696974, 167805838}
HYBRID_FALLBACKS = {28154095279807502, 28254150301064206}


def execute(executable, rows):
    data = "".join(" ".join(map(str, row)) + "\n" for row in rows)
    result = subprocess.run([str(executable)], input=data, text=True,
                            capture_output=True, check=True)
    parsed = [line.split() for line in result.stdout.splitlines()]
    assert len(parsed) == len(rows)
    assert all(record[:6] == list(map(str, row))
               for record, row in zip(parsed, rows))
    return parsed, result.stdout, result.stderr


def main():
    rows, strong_cores, counts = all_cases()
    summary = {"verdict": "PASS", "families": counts,
               "total_cases": len(rows), "nonbipartite_extensions": 332,
               "python": platform.python_version()}
    sources = ("graphs.py", "generate_cases.py", "fixed_checker.cpp",
               "hybrid_checker.cpp", "exact_game.cpp", "replay.py")
    summary["source_sha256"] = {
        name: hashlib.sha256((BASE / name).read_bytes()).hexdigest()
        for name in sources
    }
    with tempfile.TemporaryDirectory() as temporary:
        temporary = Path(temporary)
        executables = {}
        for name in ("fixed_checker", "hybrid_checker", "exact_game"):
            executable = temporary / name
            subprocess.run(["g++", "-std=c++17", "-O3",
                            str(BASE / (name + ".cpp")), "-o", str(executable)],
                           check=True)
            executables[name] = executable

        # This base is used inside the fixed-set block-bound table.
        k33, _, _ = execute(executables["exact_game"], [("K", 6, 0, 12, 6, 4060)])
        assert k33[0][6:8] == ["1", "203"]
        summary["k33"] = {"initial_partitions": 203,
                           "recursive_calls": int(k33[0][8])}

        fixed, fixed_text, _ = execute(executables["fixed_checker"], rows)
        fallback_rows = [row for row, answer in zip(rows, fixed)
                         if answer[7] != "1"]
        assert len(fallback_rows) == 7
        assert {row[-1] for row in fallback_rows} == SMALL_FALLBACKS | HYBRID_FALLBACKS
        assert all(answer[7] == "1" for row, answer in zip(rows, fixed)
                   if row[0] in ("H", "C4", "U6"))
        summary["fixed_set_passes"] = len(rows) - len(fallback_rows)

        small_rows = [row for row in fallback_rows if row[-1] in SMALL_FALLBACKS]
        small, small_text, small_stderr = execute(executables["exact_game"], small_rows)
        assert not small_stderr
        assert all(answer[6] == "1" for answer in small)
        assert all(int(answer[7]) == {6: 203, 8: 4140}[row[4]]
                   for row, answer in zip(small_rows, small))
        summary["small_minimax"] = [
            {"order": row[4], "bits": str(row[5]), "target": row[3],
             "initial_partitions": int(answer[7]), "recursive_calls": int(answer[8])}
            for row, answer in zip(small_rows, small)
        ]

        large_rows = [row for row in fallback_rows if row[-1] in HYBRID_FALLBACKS]
        hybrid, hybrid_text, hybrid_trace = execute(executables["hybrid_checker"], large_rows)
        assert all(answer[7] == "1" for answer in hybrid)
        assert "GAME_LOSS" not in hybrid_trace
        summary["hybrid_minimax"] = [
            {"order": row[4], "bits": str(row[5]), "target": row[3],
             "coarsening_nodes": int(answer[8]), "hard_partitions": int(answer[9]),
             "recursive_calls": int(answer[10])}
            for row, answer in zip(large_rows, hybrid)
        ]

        pure, pure_text, _ = execute(executables["fixed_checker"], strong_cores)
        assert all(answer[7] == "1" for answer in pure)
        summary["strong_pure_cores"] = [
            {"order": row[1], "target": row[3]} for row in strong_cores
        ]
        # Compact complete records permit later comparison without rerunning.
        records = {"fixed_output_sha256": hashlib.sha256(fixed_text.encode()).hexdigest(),
                   "small_output": small_text, "hybrid_output": hybrid_text,
                   "pure_output": pure_text,
                   "hybrid_trace_sha256": hashlib.sha256(hybrid_trace.encode()).hexdigest()}
        summary["records"] = records

    (BASE / "replay-summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
