"""Independent mutation controls for Agent36's executable checker."""
from pathlib import Path
import subprocess
import sys
import tempfile

exe, witness = sys.argv[1:]
lines = Path(witness).read_text().splitlines()
a = lines[1].split()
if a[:2] != ["0", "M"]:
    raise ValueError("unexpected certificate root")
cases = {
    "false-terminal": ("0 T", "false or nonterminal T"),
    "missing-move": (" ".join(a[:-2]), "omitted Maker move"),
    "singular-map": (" ".join(a[:3] + ["0"] + a[4:]), "singular affine edge"),
    "duplicate-move": (" ".join(a[:4] + [a[2]] + a[5:]), "illegal or repeated move"),
    "malformed-packing": (" ".join(a[:3] + ["40000000"] + a[4:]), "out-of-range hexadecimal token"),
    "bad-turn": (" ".join([a[0], "B"] + a[2:]), "wrong universal turn"),
}
with tempfile.TemporaryDirectory() as work:
    for name, (root, expected) in cases.items():
        p = Path(work) / (name + ".dag")
        copy = lines.copy()
        copy[1] = root
        p.write_text("\n".join(copy) + "\n")
        result = subprocess.run([exe, str(p)], capture_output=True, text=True, timeout=60)
        if result.returncode == 0 or expected not in result.stderr + result.stdout:
            raise RuntimeError(f"{name}: wrong result {result}")
        print(f"PASS negative control {name}: {expected}")
