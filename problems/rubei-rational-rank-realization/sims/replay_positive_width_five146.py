#!/usr/bin/env python3
"""Rebuild the seven pinned Lean 4.36.0-rc2 modules; Python standard library only.
No existing local .olean is reused. Requires the supplied Lean runtime, not Mathlib.
"""
import argparse
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

SOURCES = (('PositiveWidthFiveExpr146', 'af04ec61f9ea3f0e61face012293c817b7a420cf', 1), ('PositiveWidthFiveBounds146', '346fbe15043fb9e97884f8a58fafc92aaf8996cf', 5), ('PositiveWidthFiveMono146', '5eafc47038a1d4a2178752ab738572b8ea0f4d63', 4), ('PositiveWidthFiveMatrix146', '6be9cd8162fb4aa655491ea1ff0bb1a9db87ce3a', 8), ('PositiveWidthFiveNoRat146', 'ec93ac609e38767b4bfb708c14ffc926b0dd300d', 4), ('PositiveWidthFiveWitness146', 'ab2319e879c60c3a3847b8ad938ac31a7912925c', 12), ('PositiveWidthFiveUniform146', '2f6652332d440c7429d9db55ab9129c54605c674', 24))
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
REPORT = re.compile(r"^'([^']+)' depends on axioms: \[([^\]]*)\]\s*$", re.MULTILINE)
DIAGNOSTIC = re.compile(r"\b(?:error|warning):", re.IGNORECASE)

def git_blob(data):
    return hashlib.sha1(b"blob " + str(len(data)).encode("ascii") + b"\0" + data).hexdigest()

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", default="lean", help="Lean 4.36.0-rc2 executable")
    parser.add_argument("--source-dir", type=Path, default=Path(__file__).resolve().parent)
    parser.add_argument("--log", type=Path, default=Path("positive-width-five-replay.log"))
    args = parser.parse_args()
    lean = shutil.which(args.lean)
    if lean is None:
        parser.error("Lean executable not found: " + args.lean)
    lean = str(Path(lean).resolve())
    source_dir = args.source_dir.resolve()
    log_path = args.log.resolve()
    log_path.parent.mkdir(parents=True, exist_ok=True)
    with log_path.open("w", encoding="utf-8") as log:
        def record(text):
            log.write(text + ("" if text.endswith("\n") else "\n"))
            log.flush()
        version = subprocess.run([lean, "--version"], text=True, stdout=subprocess.PIPE,
                                 stderr=subprocess.STDOUT, check=False)
        record(version.stdout)
        if version.returncode or "version 4.36.0-rc2," not in version.stdout:
            raise RuntimeError("This pinned replay requires Lean 4.36.0-rc2")
        data = {}
        for module, expected, _ in SOURCES:
            source = source_dir / (module + ".lean")
            content = source.read_bytes()
            actual = git_blob(content)
            if actual != expected:
                raise RuntimeError("Source pin mismatch for %s: %s != %s" %
                                   (source.name, actual, expected))
            data[module] = content
            record("PIN %s %s" % (source.name, actual))
        total = 0
        with tempfile.TemporaryDirectory(prefix="positive_width_five146_") as temporary:
            build = Path(temporary)
            for module, content in data.items():
                (build / (module + ".lean")).write_bytes(content)
            env = os.environ.copy()
            env["LEAN_PATH"] = str(build)
            for module, _, expected_count in SOURCES:
                command = [lean, "--trust=0", "-DwarningAsError=true", "-o",
                           module + ".olean", module + ".lean"]
                record("COMMAND " + repr(command))
                result = subprocess.run(command, cwd=build, env=env, text=True,
                                        stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                        check=False)
                record(result.stdout)
                if result.returncode or DIAGNOSTIC.search(result.stdout):
                    raise RuntimeError("Lean failed or emitted a diagnostic: " + module)
                if not (build / (module + ".olean")).is_file():
                    raise RuntimeError("Missing rebuilt .olean: " + module)
                reports = REPORT.findall(result.stdout)
                if len(reports) != expected_count:
                    raise RuntimeError("Expected %d axiom reports for %s; got %d" %
                                       (expected_count, module, len(reports)))
                for declaration, axioms_text in reports:
                    axioms = {a.strip() for a in axioms_text.split(",") if a.strip()}
                    forbidden = axioms - ALLOWED_AXIOMS
                    if forbidden:
                        raise RuntimeError("Forbidden axioms for %s: %s" %
                                           (declaration, sorted(forbidden)))
                total += len(reports)
                record("PASS %s (%d reports)" % (module, len(reports)))
                print("PASS %s (%d reports)" % (module, len(reports)), flush=True)
        if total != 58:
            raise RuntimeError("Expected 58 total axiom reports, got %d" % total)
        record("PASS: seven pinned modules, 58 permitted-axiom reports, no warnings/errors")
    print("Complete replay log:", log_path)
    return 0

if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (OSError, RuntimeError) as exc:
        print("FAIL:", exc, file=sys.stderr)
        raise SystemExit(1)
