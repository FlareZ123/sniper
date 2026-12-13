#!/usr/bin/env python3
"""Replay every declaration in the pinned Schneider124F14.lean.gz certificate.
Splitting independent lemmas avoids excessive memory in a single Lean process.
Lean 4.36.0-rc2, on PATH or supplied as the first argument.
"""
import gzip
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

src = gzip.open(Path(__file__).with_name("Schneider124F14.lean.gz"), "rt").read()
i = src.index("theorem combinatorics")
j = src.index("/-! Second,")
k = src.index("theorem areaSigns")
l = src.index("theorem err0")
m = src.index("/-- Coefficients of the symmetric")
n = src.index("theorem b0")
p = src.index("/-- Exact rational conservative")
q = src.index("#print axioms combinatorics")
defs = src[:i] + src[j:k] + src[m:n] + "\nend Schneider124F14\n"
parts = [("Fan", src[i:j]), ("MF", src[k:l])]
parts += [(f"Err{a}", line+"\n") for a, line in enumerate(
    x for x in src[l:m].splitlines() if x.startswith("theorem err"))]
parts += [("B", src[n:p]), ("End", src[p:q])]
names = lambda s: re.findall(r"^theorem (\w+)", s, re.M)
expected = names(src)
actual = [x for _, body in parts for x in names(body)]
assert len(expected)==40 and sorted(actual)==sorted(expected)
lean = sys.argv[1] if len(sys.argv)>1 else "lean"
with tempfile.TemporaryDirectory() as td:
    root=Path(td)
    (root/"Schneider124F14Defs.lean").write_text(defs)
    flags=["--error=hasSorry", "-DwarningAsError=true"]
    env={**os.environ,"LEAN_PATH":td+os.pathsep+os.environ.get("LEAN_PATH","")}
    subprocess.run([lean,*flags,"-o","Schneider124F14Defs.olean","Schneider124F14Defs.lean"],cwd=td,env=env,check=True)
    for label, body in parts:
        name="Schneider124F14"+label+".lean"
        (root/name).write_text("import Schneider124F14Defs\nnamespace Schneider124F14\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n"+body+"\n"+"\n".join("#print axioms "+x for x in names(body))+"\nend Schneider124F14\n")
        subprocess.run([lean,*flags,name],cwd=td,env=env,check=True)
print("PASS: all 40 named declarations")
