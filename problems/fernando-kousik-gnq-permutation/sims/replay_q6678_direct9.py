#!/usr/bin/env python3
"""Replay every Q6678Direct9 theorem in a fresh Lean process.
Avoids the large memory footprint of evaluating all 768 inputs in one module.
Use LEAN=/path/to/lean and optional JOBS=2 for bounded parallelism.
"""
from pathlib import Path
import concurrent.futures
import os
import re
import subprocess
import tempfile

src=Path(__file__).with_name("Q6678Direct9.lean").read_text()
a=src.index("theorem moduli")
b=src.index("-- Check the finite")
c=src.index("def table66")
common=src[:a]+src[b:c]
decls=[]
for m in re.finditer(r"^theorem (\w+)\b[\s\S]*?(?=^theorem |^def table|^#print axioms|^-- Check|\Z)",src[a:],re.M):
    name=m.group(1)
    body=m.group().strip()
    if name.startswith("permutation"):
        line=re.search(r"^def table"+name[-2:]+r" .*$",src,re.M).group()
        body=line+"\n"+body
    decls.append((name,body))
expected={"moduli",*(f"permutation{q}" for q in (66,67,68)),
          *(f"chunk{q}_{i}" for q in (66,67,68) for i in range(16)),
          "collision67_5","collision67_7","collision67_8","collision68_6","collision68_8"}
assert len(decls)==57 and {n for n,_ in decls}==expected

with tempfile.TemporaryDirectory() as d:
    def check(item):
        name,body=item
        p=Path(d)/(name+".lean")
        p.write_text(common+body+"\n#print axioms "+name+"\nend Q6678Direct9\n")
        res=subprocess.run([os.environ.get("LEAN","lean"),str(p)],capture_output=True,text=True)
        text=res.stdout+res.stderr
        assert res.returncode==0 and "sorryAx" not in text and "native_decide" not in text, (name,text)
        assert f"'Q6678Direct9.{name}'" in text, (name,text)
        print(text.strip(),flush=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=int(os.environ.get("JOBS","1"))) as ex:
        list(ex.map(check,decls))
print("All 57 independent kernel declarations PASS")
