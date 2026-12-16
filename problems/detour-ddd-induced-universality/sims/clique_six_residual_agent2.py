#!/usr/bin/env python3
"""Replay only the unresolved cases of the completed n=34 census."""
import argparse, concurrent.futures, json, re, subprocess, time
from pathlib import Path
from replay_clique_six_agent17 import patterns, admissible

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--solver", required=True)
    p.add_argument("--cases",type=Path,required=True)
    p.add_argument("--indices",default="")
    p.add_argument("--shard",type=int,required=True)
    p.add_argument("--shards",type=int,default=12)
    p.add_argument("--timeout",type=int,default=600)
    p.add_argument("--jobs",type=int,default=2)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    assert 0<=a.shard<a.shards and a.timeout>0 and a.jobs>0
    census=json.loads(a.cases.read_text())
    ps=sorted(patterns(34))
    surv=[g for g in ps if admissible(g)]
    assert len(ps)==1646 and len(surv)==827
    cases=census["residual"]
    assert len(cases)==95 and len({r["index"] for r in cases})==95
    for r in cases:
        assert 0<=r["index"]<827 and tuple(r["gaps"])==tuple(surv[r["index"]])
    if a.indices:
        ids={int(i) for i in a.indices.split(",")}
        assert ids and ids<={r["index"] for r in cases}
        cases=[r for r in cases if r["index"] in ids]
    subset=cases[a.shard::a.shards]
    a.out.mkdir(parents=True,exist_ok=True)
    exe=str(Path(a.solver).resolve())
    (a.out/"manifest.json").write_text(json.dumps(subset,indent=2)+"\n")
    def solve(r):
        i,g=r["index"],r["gaps"]
        stem=f"{i:04d}_"+"_".join(map(str,g))
        stdout=a.out/(stem+".stdout"); stderr=a.out/(stem+".stderr")
        rc=None; status="ERROR"; t=time.monotonic()
        with stdout.open("w") as out,stderr.open("w") as err:
            try:
                cp=subprocess.run([exe,*map(str,g)],stdout=out,stderr=err,timeout=a.timeout,check=False)
                rc=cp.returncode
            except subprocess.TimeoutExpired:
                status="TIMEOUT"
            except OSError as e:
                err.write(str(e)+"\n")
        flags=[l for l in stdout.read_text().splitlines() if re.fullmatch(r"(?:EXCLUDED|FOUND) search=\d+ cats=\d+ cover=\d+ full=\d+ learned=\d+ rot=\d+ pack=\d+",l)]
        if rc==0 and len(flags)==1: status=flags[0].split()[0]
        record={"index":i,"gaps":g,"status":status,"returncode":rc,"result":flags[0] if len(flags)==1 else None,"seconds":round(time.monotonic()-t,3)}
        cut=[l for l in stderr.read_text().splitlines() if re.fullmatch(r"CUT prune=\d+ forced=\d+",l)]
        if len(cut)==1: record["cut"]=cut[0]
        (a.out/(stem+".json")).write_text(json.dumps(record)+"\n")
        print(json.dumps(record),flush=True)
        return record
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
        records=list(pool.map(solve,subset))
    counts={s:sum(r["status"]==s for r in records) for s in ("EXCLUDED","FOUND","TIMEOUT","ERROR")}
    assert sum(counts.values())==len(subset)
    print("SHARD TOTAL",json.dumps(counts),flush=True)
    (a.out/"summary.json").write_text(json.dumps({"counts":counts,"records":records},indent=2)+"\n")
if __name__=="__main__": main()
