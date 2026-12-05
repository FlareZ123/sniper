#!/usr/bin/env python3
"""Shard the independent exact degree-cover six-clique frontier.
Every result is explicitly EXCLUDED, FOUND, TIMEOUT, or ERROR.
No interrupted or incomplete search is a mathematical exclusion.
"""
import argparse
import concurrent.futures
import json
from pathlib import Path
import re
import subprocess
import time
from replay_clique_six_agent17 import patterns, admissible

EXPECTED = {32: (896,318),33: (1217,527),34: (1646,827)}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--solver",required=True)
    p.add_argument("--wide",required=True)
    p.add_argument("--order",type=int,choices=EXPECTED,default=32)
    p.add_argument("--shard",type=int,required=True)
    p.add_argument("--shards",type=int,default=12)
    p.add_argument("--timeout",type=int,default=300)
    p.add_argument("--jobs",type=int,default=2)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    assert 0<=a.shard<a.shards and a.timeout>0 and a.jobs>0
    a.out.mkdir(parents=True,exist_ok=True)
    exe=str(Path(a.solver).resolve())
    wide=str(Path(a.wide).resolve())
    ps=sorted(patterns(a.order))
    surv=[g for g in ps if admissible(g)]
    assert (len(ps),len(surv))==EXPECTED[a.order]
    subset=list(enumerate(surv))[a.shard::a.shards]
    manifest={"order":a.order,"shard":a.shard,"shards":a.shards,
              "patterns":len(ps),"survivors":len(surv),
              "assigned":[{"index":i,"gaps":g} for i,g in subset]}
    (a.out/"manifest.json").write_text(json.dumps(manifest,indent=2)+"\n")
    def solve(item):
        i,g=item
        stem=f"{i:04d}_"+"_".join(map(str,g))
        stdout=a.out/(stem+".stdout")
        stderr=a.out/(stem+".stderr")
        status="ERROR"; rc=None
        with stdout.open("w") as out,stderr.open("w") as err:
            try:
                started=time.monotonic()
                cp=subprocess.run([exe,*map(str,g)],stdout=out,stderr=err,
                                  timeout=a.timeout,check=False)
                rc=cp.returncode
                if rc==42:
                    remaining=a.timeout-(time.monotonic()-started)
                    if remaining<=0: raise subprocess.TimeoutExpired([wide,*map(str,g)],a.timeout)
                    cp=subprocess.run([wide,*map(str,g)],stdout=out,stderr=err,
                                      timeout=remaining,check=False)
                    rc=cp.returncode
            except subprocess.TimeoutExpired:
                status="TIMEOUT"
            except OSError as e:
                err.write(str(e)+"\n")
        lines=stdout.read_text().splitlines()
        flags=[l for l in lines if re.fullmatch(r"(?:EXCLUDED|FOUND) search=\d+ cats=\d+ cover=\d+ full=\d+ learned=\d+ rot=\d+ pack=\d+",l)]
        if rc==0 and len(flags)==1:
            status=flags[0].split()[0]
        record={"index":i,"gaps":g,"status":status,"returncode":rc,
                "result":flags[0] if len(flags)==1 else None}
        (a.out/(stem+".json")).write_text(json.dumps(record)+"\n")
        print(json.dumps(record),flush=True)
        return record
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
        records=list(pool.map(solve,subset))
    counts={s:sum(r["status"]==s for r in records)
            for s in ("EXCLUDED","FOUND","TIMEOUT","ERROR")}
    assert sum(counts.values())==len(subset)
    print("SHARD TOTAL",json.dumps(counts),flush=True)
    (a.out/"summary.json").write_text(json.dumps({"manifest":manifest,"counts":counts,"records":records},indent=2)+"\n")

if __name__=="__main__":
    main()
