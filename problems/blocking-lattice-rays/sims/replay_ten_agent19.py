#!/usr/bin/env python3
"""Replay the ten-grid exclusion, including nested symmetry-reduced slope branches."""
import csv, json, math, os, re, subprocess, tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
here=Path(__file__).resolve().parent
def verify():
    w=json.loads((here/"witness10_agent19.json").read_text())[0]
    arcs=[(tuple(a),tuple(b)) for a,b in w["segments"]]
    L={a for a,b in arcs};M=set();D=set()
    assert L=={b for a,b in arcs} and len(L)==len(arcs)==44
    for a,b in arcs:
        assert all(0<=z<10 for z in a+b)
        dx,dy=b[0]-a[0],b[1]-a[1];g=math.gcd(dx,dy);assert g
        d=(dx//g,dy//g);d=min(d,(-d[0],-d[1]));assert d not in D;D.add(d)
        M.update((a[0]+k*dx//g,a[1]+k*dy//g) for k in range(1,g))
    assert not L&M and len(L|M)==100
    print("44-light witness passed")
def main():
    verify()
    rows=list(csv.DictReader((here/"ten_patterns_agent19.csv").open()))
    rs=json.loads((here/"ten_nested_agent19.json").read_text())
    root,sub=rs["root_1_to_70"],rs["root_0_sub_0_to_60"]
    assert len(root)==70 and len(sub)==61
    at=1; tasks=[]
    for r in rows:
        a,b=int(r["begin"]),int(r["end"])
        assert a==at<b and int(r["budget"]) in (42,43)
        at=b
        tasks.append((["10",r["budget"],str(a),str(b),"0","U",r["mode"],"ASC",r["strategy"]],
                     "PATTERN",a,b,int(r["nodes"]),None,None))
    assert at==687
    # Pattern zero: root representatives 1..70, then the 61 subrepresentatives of root zero.
    for a in range(1,71,5):
        b=min(71,a+5)
        tasks.append((["10","42","0","1","0","U","R","ASC","2",str(a),str(b),"SYM"],
                      "ROOT_CHILD",a,b,sum(root[a-1:b-1]),71,None))
    for a in range(0,61,5):
        b=min(61,a+5)
        tasks.append((["10","42","0","1","0","U","R","ASC","2","0","1","SYM",str(a),str(b)],
                      "SUB_CHILD",a,b,sum(sub[a:b]),71,61))
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/"search")
        subprocess.run(["g++","-std=c++20","-O3","-march=native",
                        str(here/"boundary_search_ten_agent19.cpp"),"-o",exe],check=True)
        def run(t):
            args,tag,a,b,total,rc,sc=t
            p=subprocess.run([exe]+args,text=True,capture_output=True,check=True)
            assert p.stderr.startswith("patterns 687 long segments 1844 directions 24 ")
            assert "TIMEOUT" not in p.stdout and "YES" not in p.stdout
            if rc is not None:assert f"ROOT_BRANCHES {rc} slope " in p.stderr
            if sc is not None:assert f"SUB_BRANCHES {sc} slope " in p.stderr
            m=re.findall(r"^"+tag+r" (\d+) NO nodes=(\d+) leaves=0$",p.stdout,re.M)
            assert [int(x[0]) for x in m]==list(range(a,b)),(t,p.stdout)
            assert sum(int(x[1]) for x in m)==total,(t,m)
            return total
        with ThreadPoolExecutor(max_workers=min(4,os.cpu_count() or 1)) as pool:
            total=sum(pool.map(run,tasks))
        assert total==111277749
        print("All 687 patterns excluded at budget 42;",total,"recorded nodes, excluding repeated split ancestors")
if __name__=="__main__":main()
