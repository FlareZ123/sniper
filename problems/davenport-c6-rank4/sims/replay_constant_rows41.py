"""Replay the two new terminal certificates on the frozen A77 input data.

Regenerate the two inputs with davenport-agent1-double-inputs.yml at the
revision named in the proof, or extract its artifact. No original blocked DFS.
"""
import argparse
import hashlib
from pathlib import Path
import subprocess
import tempfile
from collections import Counter

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("inputs", type=Path)
args = p.parse_args()
here = Path(__file__).resolve().parent
inputs = args.inputs.resolve()
expected = {
    "direct-domains77.txt": "197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95",
    "combined77.txt": "9862e66051158da8639f1267cfbcc87b12f59d382ae110a07c1923eea8eae157",
}
for name, digest in expected.items():
    assert hashlib.sha256((inputs / name).read_bytes()).hexdigest() == digest, name
direct = str(inputs / "direct-domains77.txt")
combined = str(inputs / "combined77.txt")
with tempfile.TemporaryDirectory() as td:
    for source in ("DoubleRowPure41", "ConstantRowTerminal41"):
        subprocess.run(["g++", "-std=c++17", "-O3", str(here / (source + ".cpp")),
                        "-o", str(Path(td) / source)], check=True)
    r = subprocess.run([str(Path(td) / "DoubleRowPure41"), direct],
                       check=True, capture_output=True, text=True)
    assert not r.stdout.strip()
    assert "tested 885312 pure passes 0" in r.stderr
    print(r.stderr, end="")
    total = Counter()
    for lo, hi in [(0,31), (31,77), (77,122), (122,165), (165,522)]:
        r = subprocess.run([str(Path(td) / "ConstantRowTerminal41"),
                            direct, combined, str(lo), str(hi)],
                           check=True, capture_output=True, text=True)
        assert not r.stdout.strip()
        line = r.stderr.strip().splitlines()[-1]
        assert line.startswith("TOTAL ")
        fields = line.split()[1:]
        counts = {fields[i]: int(fields[i+1]) for i in range(0,len(fields),2)}
        assert counts["orientations"] == (hi-lo) * (3 if hi <= 31 else 1)
        assert counts["fullpass"] == 0
        total.update(counts)
        print(lo, hi, line, flush=True)
    assert total == Counter(orientations=584, localcalls=800606, emits=156721,
        localunique=81069, planar=80, halfsize=777618, profiles=6480,
        active=6408, consistent=2113, joins=40333201, firstpass=7843277, fullpass=0)
    print("PASS", dict(total))
