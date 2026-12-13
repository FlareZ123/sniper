#!/usr/bin/env python3
"""Replay the exact septic-boundary and finite-sign certificate on 0.808 <= q <= 0.82."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

src = Path(__file__).resolve().parent
problem = src.parent
out = Path(os.environ["SNIPER_REPLAY_OUT"]).resolve()
out.mkdir(parents=True, exist_ok=True)
work = Path(tempfile.mkdtemp(prefix="rr-q82-", dir=out))

def run(name, command, *, cwd=None, env=None, timeout=300):
    log = out / name
    with log.open("wb") as stream:
        subprocess.run(command, cwd=cwd, env=env, stdout=stream,
                       stderr=subprocess.STDOUT, check=True, timeout=timeout)
    return log

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

# The proposal stage is floating point; every accepted boundary predicate is
# independently checked by the generated exact 56-bit integer interval code.
run("apt-update.log", ["sudo", "apt-get", "update", "-qq"], timeout=180)
run("apt-install.log", ["sudo", "apt-get", "install", "-y", "libboost-dev", "libgmp-dev"], timeout=180)
deps = work / "python-deps"
run("pip-install.log", [sys.executable, "-m", "pip", "install",
    "--disable-pip-version-check", "--no-warn-script-location", "--only-binary=:all:",
    "--target", str(deps), "numpy==2.2.6", "scipy==1.15.3"], timeout=240)

wide = work / "wide"
run("wide-build.log", [sys.executable, str(src / "rr_boundary_wide_build136.py"),
    str(src), str(wide)], timeout=240)

# Add a new exact group without changing the already established group-5 case.
boundary = wide / "rr_boundary136.cpp"
text = boundary.read_text()
old = ("if(group==5){Qlo=790;Qhi=805;J=38;R=I::rat(1,2);Umax=I::rat(7);"
       "masslo=I::rat(456,1000);masshi=I::rat(460,1000);}else if(group==4)")
new = ("if(group==6){Qlo=808;Qhi=820;J=42;R=I::rat(1,2);Umax=I::rat(8);"
       "masslo=I::rat(458,1000);masshi=I::rat(462,1000);}else if(group==5){"
       "Qlo=790;Qhi=805;J=38;R=I::rat(1,2);Umax=I::rat(7);"
       "masslo=I::rat(456,1000);masshi=I::rat(460,1000);}else if(group==4)")
if text.count(old) != 1:
    raise RuntimeError("group-5 boundary configuration did not match exactly once")
boundary.write_text(text.replace(old, new))
driver = wide / "driver.py"
dtext = driver.read_text()
if dtext.count("5:.5}") != 1:
    raise RuntimeError("group-5 proposal radius map did not match exactly once")
driver.write_text(dtext.replace("5:.5}", "5:.5,6:.5}"))
run("group6-compile.log", ["g++", "-O3", "-std=c++17",
    str(boundary), "-o", str(wide / "check")], timeout=240)

env = dict(os.environ)
env.update({
    "PYTHONPATH": str(deps) + os.pathsep + env.get("PYTHONPATH", ""),
    "RR_BOUNDARY_BITS": "56",
    "RR_BOUNDARY_EXE": str(wide / "check"),
    "OPENBLAS_NUM_THREADS": "1",
})
geometry = []
for lo, hi in ((808, 814), (814, 820)):
    name = f"geometry-{lo}-{hi}.log"
    run(name, [sys.executable, str(wide / "quarter_driver.py"),
        "6", str(lo), str(hi), "250"], cwd=wide, env=env, timeout=390)
    source_log = Path(f"/tmp/rr_boundary_quarter_6_{lo}_{hi}.json")
    if not source_log.is_file():
        raise RuntimeError(f"missing exact slab record {source_log}")
    saved = out / f"geometry-{lo}-{hi}.json"
    shutil.copy2(source_log, saved)
    records = json.loads(saved.read_text())
    if not records or any(r.get("group") != 6 or "PASS" not in r.get("result", "")
                          for r in records):
        raise RuntimeError(f"invalid or failed exact records for {lo}..{hi}")
    log_text = (out / name).read_text()
    if f"ALL PASS QUARTER 6 {lo} {hi}" not in log_text:
        raise RuntimeError(f"missing complete quarter-pass marker for {lo}..{hi}")
    geometry.append({
        "q_milli_interval": [lo, hi],
        "slabs": len(records),
        "record_sha256": digest(saved),
        "log_sha256": digest(out / name),
    })

# Exact finite septic signs through n=171 on a rational r-interval containing
# r(q) for the whole new band. GMP arithmetic checks every Bernstein slab.
finite = work / "rr_symmetric_finite"
run("finite-compile.log", ["g++", "-O3", "-std=c++17",
    str(src / "rr_symmetric_finite136.cpp"), "-lgmpxx", "-lgmp", "-o", str(finite)],
    timeout=240)
finite_log = run("finite-degree-171.log",
    [str(finite), "171", "7", "480000", "1460000"], timeout=390)
finite_text = finite_log.read_text()
finite_lines = [line for line in finite_text.splitlines() if line.startswith("ALL PASS")]
if len(finite_lines) != 1 or "n=4..171" not in finite_lines[0]:
    raise RuntimeError("exact finite septic run did not complete through degree 171")

# Replay the scalar proof and explicitly ask Lean for its axiom dependencies.
lean_source = problem / "formal" / "RRBoundaryWide136.lean"
audit = work / "RRBoundaryWide136.audit.lean"
axioms = [
    "g6_cBound", "g6_decay", "g6_ratio0", "g6_ratio1", "g6_tail0",
    "g6_tail1", "g6_outerRatio", "g6_outerSmall", "g6_outerPower",
    "g6_massNorm", "g6_sin1", "g6_sin2", "g6_cutoffGrowth",
    "g6_massRatio", "g6_massCutoff", "g6_massPower",
]
audit.write_text(lean_source.read_text() + "\n" + "".join(
    f"#print axioms RRBoundaryWide136.{name}\n" for name in axioms))
lean_log = run("lean-group6.log", ["lean", str(audit)], timeout=300)
lean_text = lean_log.read_text()
if lean_text.count("does not depend on any axioms") != len(axioms):
    raise RuntimeError("Lean did not certify every group-6 theorem as axiom-free")
if "depends on axioms" in lean_text or "sorryAx" in lean_text or "error:" in lean_text:
    raise RuntimeError("Lean reported an axiom dependency or error")

summary = {
    "q_interval": ["808/1000", "820/1000"],
    "boundary_bits": 56,
    "geometry": geometry,
    "finite_degree": finite_lines[0],
    "finite_log_sha256": digest(finite_log),
    "lean_axiom_free_theorems": axioms,
    "lean_log_sha256": digest(lean_log),
    "scalar_cutoff": "first omitted j=42; degree-172 mass lower bound > 2",
}
(out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
print(json.dumps(summary, sort_keys=True), flush=True)
