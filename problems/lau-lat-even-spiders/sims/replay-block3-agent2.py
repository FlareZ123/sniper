#!/usr/bin/env python3
"""Replay the exact thirteen independent length groups of OddSpiderBlock3.
Usage: python replay-block3-agent2.py OddSpiderBlock3.lean.xz [lean executable]
No native_decide. Each subprocess uses strict Lean and prints axiom reports.
"""
import lzma, pathlib, re, subprocess, sys, tempfile
p=pathlib.Path(sys.argv[1])
s=lzma.open(p,"rt").read() if p.suffix==".xz" else p.read_text()
lean=sys.argv[2] if len(sys.argv)>2 else "lean"
header=s[:s.index("-- ",s.index("def generalRows"))]
pat=r"(?ms)^-- [^\n]*\ntheorem pos_(\d+)_(\d+) .*?(?=^-- [^\n]*\ntheorem pos_|^theorem positive_)"
d={}
for m in re.finditer(pat,s):
    d.setdefault(m[1],[]).append(m[0])
assert sum(map(len,d.values()))==138 and len(d)==13
with tempfile.TemporaryDirectory() as tmp:
    for a,parts in sorted(d.items(),key=lambda x:int(x[0])):
        assert len(parts)==len(re.findall(r"^theorem pos_"+a+r"_\d+",s,re.M))
        g=re.search(r"(?ms)^theorem positive_"+a+r" .*?(?=^theorem positive_|^#print axioms)",s).group()
        f=pathlib.Path(tmp)/("Block3_"+a+".lean")
        f.write_text(header+"".join(parts)+g+"#print axioms rowCheck_sound\n#print axioms positive_"+a+"\nend OddSpiderBlock3\n")
        subprocess.run([lean,"-j","1","-DwarningAsError=true",str(f)],check=True)
