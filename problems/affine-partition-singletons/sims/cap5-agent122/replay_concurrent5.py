#!/usr/bin/env python3
"""Replay the complete concurrent-five-secant exclusion. Standard C++17, Python 3.
Optional positional argument: number of parallel processes (default 1, suggested 4).
"""
from pathlib import Path
from tempfile import TemporaryDirectory
from concurrent.futures import ThreadPoolExecutor
import subprocess, sys, re
from collections import Counter

SRC=Path(__file__).resolve().parent
JOBS=int(sys.argv[1]) if len(sys.argv)>1 else 1
assert JOBS>=1

def call(args,cwd,data=None):
    p=subprocess.run([str(x) for x in args],cwd=cwd,input=data,text=True,
                     stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=True)
    return p.stdout,p.stderr

def final_stats(log):
    return {k:int(v) for k,v in re.findall(r"(\w+)=(\d+)",log.strip().splitlines()[-1])}

with TemporaryDirectory(prefix="cap5concurrent122-") as tmp:
    wd=Path(tmp)
    for name,src in (("coupled",SRC.parent/"coupled_crossing122.cpp"),
                     ("geom",SRC/"concurrent5.cpp"),
                     ("exact",SRC/"exact_concurrent5.cpp")):
        subprocess.run(["g++","-O3","-std=c++17",str(src),"-o",str(wd/name)],check=True)
    _,logs=call([wd/"coupled",8,10,5],wd)
    print(logs,flush=True)
    ranges=[(0,1),(1,6)]+[(a,a+3) for a in range(6,33,3)]
    def geom(r):
        out,log=call([wd/"geom",*r],wd)
        s=final_stats(log)
        assert s["tested"]==(r[1]-r[0])*2380**2
        assert s["arc"]==len(out.splitlines())
        return out,s
    with ThreadPoolExecutor(max_workers=JOBS) as pool:
        a=list(pool.map(geom,ranges))
    stat=Counter()
    for _,s in a:stat.update(s)
    assert (stat["tested"],stat["R"],stat["stars"],stat["arc"],stat["good"])==(186925200,61059906,36126784,199518,30717)
    rows="".join(out for out,_ in a).splitlines()
    assert len(rows)==len(set(rows))==199518
    print("geometry",stat,flush=True)
    for b,size,expected in [(8,4000,735),(7,100,2),(6,2,0)]:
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
        if b==7:assert rows==["7 15 1031 15","7 15 1038 15"]
        print("exact threshold",b,stat,flush=True)
    print("PASS: all concurrent-five-secant poor sections excluded")
