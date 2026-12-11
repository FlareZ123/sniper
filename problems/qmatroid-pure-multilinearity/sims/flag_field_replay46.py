#!/usr/bin/env python3
"""Replay every field-subpencil case, with exact shard coverage and zero-leaf checks."""
import argparse, concurrent.futures, pathlib, subprocess
p=argparse.ArgumentParser()
p.add_argument("orbits_exe")
p.add_argument("packing_exe")
p.add_argument("output_dir")
p.add_argument("--workers",type=int,default=4)
a=p.parse_args()
out=pathlib.Path(a.output_dir);out.mkdir(parents=True,exist_ok=True)
raw=subprocess.check_output([a.orbits_exe],text=True)
orbits=[list(map(int,l.split())) for l in raw.splitlines()]
assert len(orbits)==154 and sum(r[1] for r in orbits)==104520
assert [r[0] for r in orbits]==list(range(154))
(out/"orbits.txt").write_text(raw)
def task(r):
    i=r[0];u,v=r[3:5];w=next(z for z in r[5:] if z!=u^v)
    path=out/f"{i:03}.txt"
    with path.open("w") as f, path.with_suffix(".err").open("w") as e:
        subprocess.run([a.packing_exe,"0","511",str(u),str(v),str(w)],stdout=f,stderr=e,check=True)
    lines=[l.split() for l in path.read_text().splitlines() if l.startswith("Fano")]
    assert len(lines)==511 and all(len(l)==21 for l in lines)
    assert [int(l[6]) for l in lines]==list(range(511))
    assert all(int(l[1])==0 and int(l[5])==0 for l in lines),(i,"survivor")
    print(i,"PASS",flush=True)
    return lines
with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as pool:
    rows=[l for run in pool.map(task,orbits) for l in run]
assert len(rows)==78694
print("cases",len(rows),"packing leaves",sum(int(l[5]) for l in rows),
      "nodes",sum(int(l[3]) for l in rows),"candidate spaces",sum(int(l[12]) for l in rows),
      "max candidates",max(int(l[12]) for l in rows))
