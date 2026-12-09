#!/usr/bin/env python3
"""Replay the unified cover >= 8 theorem for five quartic factors."""
from pathlib import Path
import tempfile,subprocess,importlib.util,re
P=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("cover7_exact",P/"cover-seven-quartic-agent3.py")
E=importlib.util.module_from_spec(spec);spec.loader.exec_module(E)
E.shapes()
cases=[(3,1,15,114),(4,1,19,212),(5,1,18,165),(6,1,18,32),(4,2,34,371)]
extra={(4,1):[(2,1,1,0),(2,1,2,1)],(5,1):[(1,1,0,0)],(6,1):[(1,1,0,0)]}
with tempfile.TemporaryDirectory() as d:
    p=Path(d);exe=p/"box";census=p/"census"
    subprocess.run(["g++","-O3","-std=c++17",str(P/"quartic-box-chain-agent3.cpp"),"-o",str(exe)],check=True)
    subprocess.run(["g++","-O2","-std=c++17",str(P/"cover-seven-clique-types-agent3.cpp"),"-o",str(census)],check=True)
    data=subprocess.check_output([str(census)],text=True)
    alltypes=[(int(l.split()[0]),tuple(map(int,l.split()[1:]))) for l in data.splitlines()]
    assert len(alltypes)==1044
    for a,b,cap,nodes in cases:
        mins=[E.stop_minima(7,cap,a,b,w) for w in E.SHAPES[a,b]]
        ms=[m for m,v in alltypes if all(E.mix(7,v,x)<=0 for x in mins)]
        weights=list(dict.fromkeys(E.SHAPES[a,b]+E.WEIGHTS+extra.get((a,b),[])))
        assert 5040*128*(1+max(sum(abs(x) for x in w) for w in weights))*10**6<2**63
        f=p/"weights.txt"
        with f.open("w") as out:
            print(len(weights),file=out)
            for w in weights:
                print((w[0]+w[2])*10**6,file=out);v=E.costs(7,7*cap,a,b,w)
                for s in range(1,8):print(*(v[s,t]*10**6//E.C.S for t in range(s,s*cap+1)),file=out)
        res=subprocess.run([str(exe),str(cap),str(f),*map(str,ms)],cwd=p,check=True,text=True,capture_output=True)
        print(a,b,res.stderr)
        rows=re.findall(r"^(\d+) nodes=(\d+) residual=(\d+) stack=(\d+)",res.stderr,re.M)
        assert [int(row[0]) for row in rows]==ms
        assert sum(int(row[1]) for row in rows)==nodes and all(row[2:]==("0","0") for row in rows)
print("PASS: all five quartics require vertex cover >=8")
