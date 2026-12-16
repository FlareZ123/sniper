#!/usr/bin/env python3
"""Replay the all-order golden-ratio cover >= 8 theorem."""
from pathlib import Path
import tempfile,subprocess,importlib.util
P=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("cover7_exact",P/"cover-seven-quartic-agent3.py")
E=importlib.util.module_from_spec(spec);spec.loader.exec_module(E)
E.shapes()
tab=E.Tables()
expected={32767:(13,0),65535:(295,0),131071:(809,1),262143:(1529,26),524287:(6235,311),1048063:(1449,0),1048575:(13809,2927),2097151:(10437,2908)}
assert 5040*128*(1+max(sum(abs(x) for x in w) for w in E.WEIGHTS))*10**6<2**63
with tempfile.TemporaryDirectory() as d:
    p=Path(d);exe=p/"refine"
    subprocess.run(["g++","-O3","-std=c++17",str(P/"golden-ratio-subset-chain-agent3.cpp"),"-o",str(exe)],check=True)
    with (p/"chain-refine-weights.txt").open("w") as f:
        print(len(E.WEIGHTS),file=f)
        for w in E.WEIGHTS:
            print((w[0]+w[2])*10**6,file=f);v=E.costs(7,105,3,1,w)
            for s in range(1,8):print(*(v[s,t]*10**6//E.C.S for t in range(s,106)),file=f)
    for m,(n,b) in expected.items():
        nodes,bad=E.degree_leaves(m,tab)
        assert (nodes,len(bad))==(n,b)
        f=p/"degrees.txt";f.write_text("".join(" ".join(map(str,row))+"\n" for row in bad))
        subprocess.run([str(exe),str(m),str(f)],cwd=p,check=True)
print("PASS: no seven-cover golden-ratio graph at any order")
