#!/usr/bin/env python3
"""Replay the remaining budget-43 classes, and check full coverage by the old manifest."""
import csv, json, os, re, subprocess, tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from replay_ten_agent19 import verify
here=Path(__file__).resolve().parent

def main():
    verify()
    old=list(csv.DictReader((here/"ten_patterns_agent19.csv").open()))
    old43=set()
    for r in old:
        if int(r["budget"])==43:
            a,b=int(r["begin"]),int(r["end"])
            assert not (old43&set(range(a,b)))
            old43.update(range(a,b))
    assert old43==set(range(687))-{0,350,411,497}
    data=json.loads((here/"ten_exact43_agent19.json").read_text())
    root,sub=data["root_1_to_70"],data["root_0_sub_0_to_60"]
    assert len(root)==70 and len(sub)==61
    assert set(data["pattern_counts"])=={"350","411","497"}
    tasks=[]
    for p,total in data["pattern_counts"].items():
        tasks.append((["43",p,str(int(p)+1),"R","2","1"],"PATTERN",int(p),int(p)+1,[total],False,False))
    for a in range(1,71,5):
        b=min(71,a+5)
        tasks.append((["43","0","1","F","2","1",str(a),str(b)],"ROOT_CHILD",a,b,root[a-1:b-1],True,False))
    for a in range(0,61,5):
        b=min(61,a+5)
        tasks.append((["43","0","1","F","2","1","0","1",str(a),str(b)],"SUB_CHILD",a,b,sub[a:b],True,True))
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/"search43")
        subprocess.run(["g++","-std=c++20","-O3","-march=native",
            str(here/"boundary_search_exact43_agent19.cpp"),"-o",exe],check=True)
        def run(task):
            args,tag,a,b,counts,rc,sc=task
            p=subprocess.run([exe]+args,text=True,capture_output=True,check=True)
            assert "patterns 687 long segments 1844 directions 24" in p.stderr
            assert "YES" not in p.stdout and "TIMEOUT" not in p.stdout
            if rc: assert "ROOT_BRANCHES 71 slope 2" in p.stderr
            if sc: assert "SUB_BRANCHES 61 slope 13" in p.stderr
            rows=re.findall(r"^"+tag+r" (\d+) NO nodes=(\d+) leaves=0$",p.stdout,re.M)
            assert [int(i) for i,_ in rows]==list(range(a,b)),(task,p.stdout)
            assert [int(n) for _,n in rows]==counts,(task,rows)
            assert re.search(r"^END .* leaves=0 completion=0 ",p.stdout,re.M)
            return sum(counts)
        with ThreadPoolExecutor(max_workers=min(5,os.cpu_count() or 1)) as pool:
            total=sum(pool.map(run,tasks))
    assert total==270439075
    print("Remaining four classes excluded at budget 43;",total,"recorded nodes, excluding repeated split ancestors")
    print("Full budget-43 proof also requires the 683 budget-43 rows of the earlier manifest (replay_ten_agent19.py).")

if __name__=="__main__":
    main()
