#!/usr/bin/env python3
"""Replay all disjoint nine-grid exclusion shards and independently check witnesses."""
import csv
import concurrent.futures
import json
import math
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

here = Path(__file__).resolve().parent

def verify(w):
    n, oriented = w["n"], w["oriented"]
    arcs = [(tuple(a), tuple(b)) for a, b in w["segments"]]
    lights = {a for a, b in arcs}
    assert len(lights) == len(arcs) == len({b for a, b in arcs})
    assert lights == {b for a, b in arcs}
    mids, dirs = set(), set()
    for a, b in arcs:
        assert all(0 <= z < n for z in a + b)
        dx, dy = b[0]-a[0], b[1]-a[1]
        g = math.gcd(dx, dy)
        assert g
        d = (dx//g,dy//g)
        if not oriented and d < (0,0):
            d = (-d[0],-d[1])
        assert d not in dirs
        dirs.add(d)
        mids.update((a[0]+k*dx//g, a[1]+k*dy//g) for k in range(1,g))
    assert not (mids & lights)
    assert len(mids | lights) == n*n
    assert len(lights) == (25 if oriented else 36)
    print("Witness", "D" if oriented else "U", len(lights), len(mids))

def main():
    for w in json.loads((here/"witness9_agent19.json").read_text()):
        verify(w)
    rows = list(csv.DictReader((here/"nine_shards_agent19.csv").open()))
    for kind, stop, budget in [("D",100195,24),("U",423,35)]:
        sub = [r for r in rows if r["convention"] == kind]
        at = 0
        for r in sub:
            assert int(r["budget"]) == budget
            assert int(r["begin"]) == at < int(r["end"])
            at = int(r["end"])
        assert at == stop
    if "--witnesses-only" in sys.argv:
        return
    with tempfile.TemporaryDirectory() as tmp:
        exe = str(Path(tmp)/"search")
        subprocess.run(["g++","-std=c++20","-O3","-march=native",
                        str(here/"boundary_search_agent19.cpp"),"-o",exe],check=True)
        def run(r):
            args=[exe,"9",r["budget"],r["begin"],r["end"],"0",
                  r["convention"],r["mode"]]
            p=subprocess.run(args,check=True,text=True,capture_output=True)
            out=re.fullmatch(r"NO range (\d+) (\d+) nodes=(\d+) leaves=0 short=\d+ cap=\d+ lamps=\d+ orient=\d+ sec=[^\n]+\n?",p.stdout)
            assert out, (args,p.stdout,p.stderr)
            assert out.groups() == (r["begin"],r["end"],r["nodes"]), (r,out.groups())
            count = 100195 if r["convention"] == "D" else 423
            assert p.stderr.startswith(f"patterns {count} long segments 1200 directions 24 ")
            return r["convention"],int(r["nodes"])
        totals={"D":0,"U":0}
        with concurrent.futures.ThreadPoolExecutor(max_workers=min(4,os.cpu_count() or 1)) as pool:
            for k,nodes in pool.map(run,rows):
                totals[k]+=nodes
                print(k,nodes,flush=True)
        print("All shards exhausted",totals)
if __name__=="__main__":
    main()
