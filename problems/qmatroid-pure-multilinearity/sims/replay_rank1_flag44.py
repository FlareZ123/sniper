#!/usr/bin/env python3
"""Replay the exact rank-one flag classification and packing census."""
import argparse, concurrent.futures, pathlib, subprocess
p=argparse.ArgumentParser()
p.add_argument("reps",type=pathlib.Path)
p.add_argument("rorbits",type=pathlib.Path)
p.add_argument("pack",type=pathlib.Path)
p.add_argument("scratch",type=pathlib.Path)
p.add_argument("--workers",type=int,default=4)
a=p.parse_args()
reps,rorbits,pack=[str(x.resolve()) for x in (a.reps,a.rorbits,a.pack)]
root=a.scratch.resolve()
root.mkdir(parents=True,exist_ok=True)
with (root/"rank1.log").open("w") as f:
    subprocess.run([reps],cwd=root,stdout=f,check=True)
rows=[list(map(int,l.split())) for l in (root/"rank1reps.txt").read_text().splitlines()]
assert len(rows)==65 and [r[0] for r in rows]==list(range(65))
assert all(len(r)==35 for r in rows)
path=root/"rorbits-1.txt"
with path.open("w") as f:
    subprocess.run([rorbits,"-1",str(root/"rank1reps.txt"),str(root/"rank1stab.txt")],stdout=f,check=True)
cases=[list(map(int,l.split())) for l in path.read_text().splitlines()]
assert len(cases)==273848 and sum(r[3] for r in cases)==435488
assert all(len(r)==13 and r[0]==-1 for r in cases)
assert sorted({r[1] for r in cases})==list(range(65))
def run(i):
    j=min(i+250,len(cases))
    out=root/f"rank1-pack-{i}-{j}.txt"
    with out.open("w") as f:
        subprocess.run([pack,str(path),str(i),str(j)],stdout=f,check=True)
    rr=[list(map(int,l.split())) for l in out.read_text().splitlines()]
    assert all(len(r)==12 for r in rr)
    assert [r[0] for r in rr]==list(range(i,j))
    assert all(r[1:5]==cases[r[0]][:4] for r in rr)
    return rr
with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as ex:
    result=[r for rr in ex.map(run,range(0,len(cases),250)) for r in rr]
assert [r[0] for r in result]==list(range(len(cases)))
totals=[sum(r[j] for r in result) for j in (5,7,8,9,10,11)]
assert totals==[1548506,9710614810,863328,0,0,0],totals
print("exact coverage",len(result),"raw",sum(r[4] for r in result),"candidates, RREF nodes, packing nodes, leaves, Fano leaves, survivors",totals)
