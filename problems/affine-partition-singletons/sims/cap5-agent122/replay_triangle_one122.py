#!/usr/bin/env python3
"""Replay the three-five-secant triangle with exactly one selected vertex."""
from pathlib import Path
from tempfile import TemporaryDirectory
from concurrent.futures import ThreadPoolExecutor
from collections import Counter
import subprocess, sys, re

SRC=Path(__file__).resolve().parent
JOBS=int(sys.argv[1]) if len(sys.argv)>1 else 1
assert JOBS>=1

def call(args,cwd,data=None):
    p=subprocess.run([str(x) for x in args],cwd=cwd,input=data,text=True,
                     stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=True)
    return p.stdout,p.stderr

def final_stats(log):
    return {k:int(v) for k,v in re.findall(r"(\w+)=(\d+)",log.strip().splitlines()[-1])}

with TemporaryDirectory(prefix="cap5tri122-") as tmp:
    wd=Path(tmp)
    for name,src in (("coupled",SRC.parent/"coupled_crossing122.cpp"),
                     ("geom",SRC/"triangle_one122.cpp"),("exact",SRC/"exact_quad122.cpp")):
        subprocess.run(["g++","-O3","-std=c++17",str(src),"-o",str(wd/name)],check=True)
    _,logs=call([wd/"coupled",8,10,5],wd)
    print(logs,flush=True)
    ranges=[(0,1),(1,16),(16,34),(34,57),(57,116)]
    def geom(r):
        out,log=call([wd/"geom",*r],wd)
        s=final_stats(log)
        assert s["tested"]==4368*sum(116-a for a in range(*r))
        assert s["arc"]==len(out.splitlines())
        return out,s
    with ThreadPoolExecutor(max_workers=JOBS) as pool:
        a=list(pool.map(geom,ranges))
    stat=Counter()
    for _,s in a:stat.update(s)
    assert (stat["tested"],stat["stars"],stat["arc"])==(29641248,29641248,16945)
    print("geometry",stat,flush=True)
    rows="".join(out for out,_ in a).splitlines()
    assert len(rows)==len(set(rows))==16945
    for b,size,expected in [(8,4000,396),(7,100,12),(6,12,0)]:
        def exact(chunk):
            out,log=call([wd/"exact",b,100000],wd,"\n".join(chunk)+"\n")
            s=final_stats(log)
            assert s["rows"]==len(chunk) and s["cut"]==0 and s["pass"]==len(out.splitlines())
            return out,s
        chunks=[rows[i:i+size] for i in range(0,len(rows),size)]
        with ThreadPoolExecutor(max_workers=JOBS) as pool:
            a=list(pool.map(exact,chunks))
        stat=Counter()
        for _,s in a:stat.update(s)
        rows="".join(out for out,_ in a).splitlines()
        assert len(rows)==expected
        print("exact threshold",b,stat,flush=True)
    print("PASS: all one-selected-vertex three-five-secant poor sections excluded")
