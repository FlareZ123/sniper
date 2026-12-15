#!/usr/bin/env python3
"""Aggregate the 256+710 row-level Lean proofs into two universal finite-row theorems."""
from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
from pathlib import Path

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
SOURCE_REVISION = "07eaea87b75391ff2e2364a2cd676a671c8ea539"


def run(cmd, root, env, label):
    print("+", " ".join(map(str, cmd)), flush=True)
    p = subprocess.run(cmd, cwd=root, env=env, text=True,
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if p.stdout:
        print(p.stdout, end="", flush=True)
    if p.returncode:
        raise RuntimeError(f"{label} failed with exit {p.returncode}")
    if "sorryAx" in p.stdout:
        raise RuntimeError(f"sorryAx found in {label}")
    for ax in re.findall(r"depends on axioms: \[([^\]]*)\]", p.stdout):
        used = {x.strip() for x in ax.split(",") if x.strip()}
        if not used <= ALLOWED:
            raise RuntimeError(f"unaccepted axioms in {label}: {sorted(used)}")
    return p.stdout


def copy_lane_artifacts(artifact_root: Path, lane: str, dest: Path, count: int):
    dest.mkdir(parents=True, exist_ok=True)
    intervals = []
    artifact_dirs = [p for p in artifact_root.iterdir() if p.is_dir() and f"-{lane}-" in p.name]
    if len(artifact_dirs) != 8:
        raise RuntimeError(f"expected 8 {lane} artifacts, found {len(artifact_dirs)}")
    for artifact in artifact_dirs:
        summaries = list(artifact.rglob("summary.txt"))
        if len(summaries) != 1:
            raise RuntimeError(f"{artifact.name}: expected one summary, found {len(summaries)}")
        summary = summaries[0].read_text()
        m = re.search(r"source=([0-9a-f]{40}) rows=\[(\d+),(\d+)\) of (\d+)", summary)
        if not m:
            raise RuntimeError(f"unparseable replay summary in {artifact.name}")
        source, start, end, expected = m.group(1), int(m.group(2)), int(m.group(3)), int(m.group(4))
        if source != SOURCE_REVISION or expected != count or not (0 <= start < end <= count):
            raise RuntimeError(f"wrong source or interval in {artifact.name}: {summary}")
        intervals.append((start, end))
        generated_dirs = set()
        for f in artifact.rglob("DavenportJoined2_*_Terminal.lean"):
            generated_dirs.add(f.parent)
        if len(generated_dirs) != 1:
            raise RuntimeError(f"{artifact.name}: expected one generated-module directory, got {len(generated_dirs)}")
        generated = next(iter(generated_dirs))
        for f in generated.iterdir():
            if f.is_file():
                target = dest / f.name
                if target.exists():
                    raise RuntimeError(f"duplicate generated module in {lane} lane: {f.name}")
                shutil.copy2(f, target)
        shutil.copy2(summaries[0], dest / f"ReplaySummary_{start}_{end}.txt")

    intervals.sort()
    cursor = 0
    for start, end in intervals:
        if start != cursor:
            raise RuntimeError(f"{lane} row coverage gap/overlap at {cursor}: got [{start},{end})")
        cursor = end
    if cursor != count:
        raise RuntimeError(f"{lane} row coverage ends at {cursor}, expected {count}")

    for row in range(count):
        modules = [f"DavenportJoined2_{row}_Terminal", f"Case{row}"]
        modules += [f"DavenportJoined2_{row}_Fiber{i}" for i in range(12)]
        modules += [f"FinalAudit{row}"]
        for mod in modules:
            for ext in (".lean", ".olean"):
                if not (dest / (mod + ext)).is_file():
                    raise RuntimeError(f"missing {lane} row {row} artifact: {mod}{ext}")
    return intervals


def make_lean_file(lane: str, count: int, output: Path):
    imports = "\n".join(f"import DavenportJoined2_{i}_Terminal" for i in range(count))
    rows = ",\n".join(
        f"  ⟨DavenportJoined2_{i}_Terminal.ys, DavenportJoined2_{i}_Terminal.no_atom⟩"
        for i in range(count)
    )
    module = f"""import QuotientBridge2
{imports}

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19
open DavenportCoefficient117 DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117
open DavenportPunctureBridge132 DavenportPunctureCodes132 DavenportPuncturePair132 DavenportQuotientBridge2

namespace DavenportTerminalRows{lane.title()}

def RowNoAtom (ys : Fin 12 → V) : Prop :=
  ∀ (xs : List CRTVec) (ys' : B → V),
    Canonical 4 xs →
    atomCRT xs →
    xs.length = 38 →
    (∀ b ∈ keys 4, (decodeBin b, ys' b) ∈ fiber xs b) →
    (fun i => ys' (key i)) = ys →
    False

abbrev RowInput := Σ ys : Fin 12 → V, RowNoAtom ys

def allRows : List RowInput :=
[
{rows}
]

theorem allRows_length : allRows.length = {count} := by rfl

def rowAt (i : Fin {count}) : RowInput :=
  allRows.get (Fin.cast allRows_length.symm i)

theorem allRows_no_atom
    (i : Fin {count})
    (xs : List CRTVec) (ys' : B → V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length = 38)
    (hchoose : ∀ b ∈ keys 4, (decodeBin b, ys' b) ∈ fiber xs b)
    (hrow : (fun j => ys' (key j)) = (rowAt i).1) : False :=
  (rowAt i).2 xs ys' hc ha hl hchoose hrow

#print axioms allRows_no_atom

end DavenportTerminalRows{lane.title()}
"""
    output.write_text(module)


def build_modules(root: Path, env: dict[str, str], generated: Path, modules: list[str]):
    seen = set()
    def build(mod: str):
        if mod in seen:
            return
        seen.add(mod)
        candidates = [root/(mod+".lean"), root/"quotient96-lean"/(mod+".lean"), generated/(mod+".lean")]
        source = next((p for p in candidates if p.is_file()), None)
        if source is None:
            return
        for line in source.read_text().splitlines():
            m = re.match(r"^import (.+)$", line)
            if m:
                for dep in m.group(1).split():
                    build(dep)
        target = source.with_suffix(".olean")
        if target.is_file():
            return
        cmd = ["lean", "--trust=0", "--error=hasSorry"]
        if mod in ("CodeTerminal2", "QuotientBridge2", "UniversalBridge2", "DenseBridge2") or mod.startswith(("DavenportJoined2_", "Case")):
            cmd.append("-DwarningAsError=true")
        cmd += ["-o", str(target), str(source)]
        run(cmd, root, env, f"Lean module {mod}")
    for mod in modules:
        build(mod)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--artifacts", type=Path, required=True)
    ap.add_argument("--source-revision", required=True)
    args = ap.parse_args()
    if args.source_revision != SOURCE_REVISION:
        raise ValueError(f"unexpected source revision {args.source_revision}")
    root = Path(__file__).resolve().parent
    artifacts = args.artifacts.resolve()

    for lane, count in (("one", 256), ("zero", 710)):
        generated = root / f"join2-generated-{lane}"
        if generated.exists():
            shutil.rmtree(generated)
        intervals = copy_lane_artifacts(artifacts, lane, generated, count)
        print(f"{lane}: verified complete row partition {intervals}", flush=True)

        env = os.environ.copy()
        env["LEAN_PATH"] = ":".join([str(root), str(root/"quotient96-lean"), str(generated)])
        build_modules(root, env, generated,
                      [f"DavenportJoined2_{i}_Terminal" for i in range(count)])
        output = root / f"All{lane.title()}Rows71.lean"
        make_lean_file(lane, count, output)
        run(["lean", "--trust=0", "--error=hasSorry", "-DwarningAsError=true",
             "-o", str(output.with_suffix(".olean")), str(output)],
            root, env, f"aggregate {lane} row theorem")
        print(f"AGGREGATE {lane}: {count} terminal rows kernel checked", flush=True)


if __name__ == "__main__":
    main()
