#!/usr/bin/env python3
"""Replay the k=4 and k=5 exact near-invariant flag census (Agent44)."""
import argparse, concurrent.futures, pathlib, subprocess
p=argparse.ArgumentParser()
p.add_argument("reps_exe");p.add_argument("rorbits_exe");p.add_argument("pack_exe");p.add_argument("output_dir")
p.add_argument("--workers",type=int,default=4);p.add_argument("--chunk",type=int,default=250)
a=p.parse_args()
reps,rorbits,pack=[str(pathlib.Path(x).resolve()) for x in (a.reps_exe,a.rorbits_exe,a.pack_exe)]
out=pathlib.Path(a.output_dir).resolve();out.mkdir(parents=True,exist_ok=True)
expected={4:(8,390,35821,156276,3473769,1764815019,15116),5:(3,123,3420,85776,268662,162054485,863571)}
for k,(nrep,ncode,ncase,nraw,ncand,nsub,npack) in expected.items():
    with (out/f"reps{k}.log").open("w") as f:
        subprocess.run([reps,str(k)],cwd=out,stdout=f,check=True)
    repfile=out/f"reps{k}.txt"
    rep=[list(map(int,l.split())) for l in repfile.read_text().splitlines()]
    assert len(rep)==nrep and sum(r[1] for r in rep)==ncode
    assert [r[0] for r in rep]==list(range(nrep))
    rfile=out/f"rorbits{k}.txt"
    with rfile.open("w") as f:
        subprocess.run([rorbits,str(k),str(repfile)],stdout=f,check=True)
    cases=[list(map(int,l.split())) for l in rfile.read_text().splitlines()]
    assert len(cases)==ncase and sum(r[3] for r in cases)==nraw
    assert all(len(r)==13 and r[0]==k for r in cases)
    def task(start):
        end=min(start+a.chunk,ncase)
        path=out/f"pack{k}-{start}-{end}.txt"
        with path.open("w") as f:
            subprocess.run([pack,str(rfile),str(start),str(end)],stdout=f,check=True)
        rows=[list(map(int,l.split())) for l in path.read_text().splitlines()]
        assert [r[0] for r in rows]==list(range(start,end))
        assert all(len(r)==12 and r[1]==k and r[9:12]==[0,0,0] for r in rows)
        for r in rows:
            assert r[1:5]==cases[r[0]][:4]
        return rows
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as pool:
        rows=[r for rr in pool.map(task,range(0,ncase,a.chunk)) for r in rr]
    assert len(rows)==ncase
    assert sum(r[5] for r in rows)==ncand and sum(r[7] for r in rows)==nsub and sum(r[8] for r in rows)==npack
    print(k,"PASS",ncase,"cases",ncand,"candidate 4-spaces",nsub,"RREF nodes",npack,"packing nodes; zero disjoint leaves",flush=True)
