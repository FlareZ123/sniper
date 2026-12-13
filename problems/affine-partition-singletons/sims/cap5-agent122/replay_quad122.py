#!/usr/bin/env python3
"""Replay the complete four-five-secant exclusion; optional worker count."""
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

with TemporaryDirectory(prefix="cap5quad122-") as tmp:
    wd=Path(tmp)
    for name,src in (("coupled",SRC.parent/"coupled_crossing122.cpp"),
                     ("geom",SRC/"four5.cpp"),("canon",SRC/"quad_canon122.cpp"),
                     ("exact",SRC/"exact_quad122.cpp")):
        subprocess.run(["g++","-O3","-std=c++17",str(src),"-o",str(wd/name)],check=True)
    _,logs=call([wd/"coupled",8,10,5],wd)
    print(logs,flush=True)
    ranges=[(0,1),(1,6),(6,11),(11,16),(16,21)]
    def geom(r):
        out,log=call([wd/"geom",*r],wd)
        s=final_stats(log)
        assert s["tested"]==(r[1]-r[0])*105**3
        assert s["arc"]==len(out.splitlines())
        return out,s
    with ThreadPoolExecutor(max_workers=JOBS) as pool:
        a=list(pool.map(geom,ranges))
    stat=Counter()
    for _,s in a:stat.update(s)
    assert (stat["tested"],stat["stars"],stat["arc"])==(24310125,24310125,366046)
    print("geometry",stat,flush=True)
    canon,log=call([wd/"canon"],wd,"".join(out for out,_ in a))
    assert final_stats(log)=={"rows":366046,"symmetry_classes":76534}
    rows=canon.splitlines()
    assert len(rows)==len(set(rows))==76534
    print(log,flush=True)
    for b,size,expected in [(8,4000,1204),(7,100,0)]:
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
    print("PASS: all four-five-secant poor sections excluded")
