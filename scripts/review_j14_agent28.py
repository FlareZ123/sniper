#!/usr/bin/env python3
"""Independent end-to-end replay of the pinned J14 certificate chain."""
from pathlib import Path
import subprocess
import sys

REV = "bab2f6c3f308289b34ce71b6cdfedc1dedc1f905"
STATEMENT_REV = "4443cfdefb6de0b2066e4b19f34ec5fbe41cbace"
root = Path(sys.argv[1]).resolve()
statement = Path(sys.argv[2]).resolve()
sims = root / "problems/affine-partition-singletons/sims"
assert subprocess.check_output(["git", "-C", str(statement), "rev-parse", "HEAD"], text=True).strip() == STATEMENT_REV
note = statement / "problems/affine-partition-singletons/im-results/seventeen-204-j14-complete-agent104.md"
assert subprocess.check_output(["git", "-C", str(statement), "hash-object", str(note)], text=True).strip() == "14a8fdd6bc88d3c7c8cc0b4e95d6317e16a72592"

def run(args, cwd=None, capture=False):
    p = subprocess.run(args, cwd=cwd, text=True, capture_output=capture, check=True)
    if capture:
        return p.stdout, p.stderr
    return "", ""

assert subprocess.check_output(["git", "-C", str(root), "rev-parse", "HEAD"], text=True).strip() == REV
pins = {
    "lacunary_pencil_agent30.cpp": "3bfe85a88144048157a89be030747107e3ab6df3",
    "verify_e3_j12_agent145.py": "5f0f128b4cb0e7cb63a488e4611a42dafb6b2d00",
    "verify_e3_weighted_six_agent30.py": "284f5bd0c9bd5a659f92f6bf75c60aa7432ca777",
    "Dual204Excess57.py": "0728ab12ca9e75c7f5e48c5a479b49c885ed212b",
    "dual204_global10_cert57.json": "be7c3ef176199ac2e590fa2d2e6a306c34acba24",
    "dual204_j14_cuts104.json.gz.b64": "7097c2412629412368bec2cf4a67d22d250926e4",
    "PairedSplitJ14Agent104.cpp": "ec2738a40d066b995ee195d8251bfe385f40f3c0",
    "PairedQuadJ14Agent104.cpp": "d10f11d324d968013a8aae129071ffdaaeafac7f",
    "J14Scalar104.lean": "5260c2b4df616790417d122005e451a0f1aad063",
    "J14Cut104.lean": "0e3278357478c936d252b3e40844ecfdd41f7a08",
    "J14High104.lean": "18645b2684f20255f32a470ec61a94d9254dd287",
    "J14Residues104.lean": "f109d3335b3fbde1d12d80711157796804bba61b",
    "J14Pencils104.lean": "493ceffc9101a9a2726e0b8bcdab43d05c33d102",
    "MarkedJ14Agent70.lean": "8db7561d34479b1d7a97356485a3191ffbb99a55",
}
for name, sha in pins.items():
    actual = subprocess.check_output(["git", "-C", str(root), "hash-object", str(sims / name)], text=True).strip()
    assert actual == sha, (name, actual, sha)

# The upstream e=3 integer separator and the independent A30 catalog.
exe = Path("/tmp/j14-lacunary")
run(["g++", "-O3", "-std=c++17", str(sims / "lacunary_pencil_agent30.cpp"), "-o", str(exe)])
out = Path("/tmp/j14-lacunary.out")
out.write_text(run([str(exe)], capture=True)[0])
run([sys.executable, str(sims / "verify_j14_upstream_agent104.py"), str(out)], cwd=sims)

# High-excess and low-residue exact replays (no floating-point LP).
run([sys.executable, str(sims / "verify_j14_high_agent104.py")], cwd=sims)
# Inspect the exact 15 terminal histograms independently of the prose case split.
audit = "import base64,gzip,json,collections,pathlib; p=pathlib.Path('dual204_j14_cuts104.json.gz.b64'); c=json.loads(gzip.decompress(base64.b64decode(p.read_text()))); k=[h for h in c['remaining'] if sum(h[-2:])==37]; print('K37 residual (H8,H9):', sorted((h[7],h[8]) for h in k)); print('K37 H8 distribution:', sorted(collections.Counter(h[7] for h in k).items())); assert len(k)==12"
run([sys.executable, "-c", audit], cwd=sims)
run([sys.executable, str(sims / "verify_j14_residues_agent104.py")], cwd=sims)

# Cost-seven paired-class join: both split cases and the quartic census.
for m in (2, 3):
    split = Path("/tmp/j14-split-" + str(m))
    run(["g++", "-O3", "-std=c++17", str(sims / "PairedSplitJ14Agent104.cpp"), "-o", str(split)])
    stdout, stderr = run([str(split), str(m)], capture=True)
    assert stdout == ""
    assert stderr.count("paired 0 after cap12 0 unique signatures 0") == 2, (m, stderr)
quad = Path("/tmp/j14-quad")
run(["g++", "-O3", "-std=c++17", str(sims / "PairedQuadJ14Agent104.cpp"), "-o", str(quad)])
stdout, _ = run([str(quad)], capture=True)
assert stdout.strip() == "TOTAL paired=712656 cap=0 noncone=0", stdout

# Marked J14 aggregate and its frozen A119 input.
run(["node", str(sims / "verify_marked_j14_agent70.js")], cwd=sims)

# The bridge theorem is authored on the CI branch; all inherited modules are pinned.
modules = ["J14Scalar104.lean", "J14Cut104.lean", "J14High104.lean",
           "J14Residues104.lean", "J14Pencils104.lean", "MarkedJ14Agent70.lean"]
for name in modules:
    out, _ = run(["lean", "--trust=0", str(sims / name)], capture=True)
    assert "sorryAx" not in out and "ofReduceBool" not in out and "native_decide" not in out
bridge = Path("problems/affine-partition-singletons/sims/J14BridgeAgent28.lean")
out, _ = run(["lean", "--trust=0", str(bridge)], capture=True)
assert "sorryAx" not in out and "ofReduceBool" not in out and "native_decide" not in out
print("PASS: pinned J14 upstream, high-excess, low-residue, cost-seven, marked terminal, and Lean bridge")
