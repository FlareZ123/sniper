#!/usr/bin/env python3
"""Replay the exact A12 nonbasis label census, then test joint 14-singleton domains.

All generated files live outside the tracked checkout. A completed surviving
prefix is a negative result for the relaxation, not a failed replay.
"""
from pathlib import Path
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import argparse, hashlib, os, shutil, subprocess, sys, tempfile

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('labels',nargs='?')
parser.add_argument('--domains-only',action='store_true')
parser.add_argument('--range',nargs=2,type=int,default=[0,1132],metavar=('START','END'))
parser.add_argument('--require-empty',action='store_true')
args=parser.parse_args()
assert not (args.require_empty and args.domains_only)

here = Path(__file__).resolve().parent
out = Path(os.environ.get("SNIPER_REPLAY_OUT", tempfile.mkdtemp(prefix="joint14-"))).resolve()
out.mkdir(parents=True, exist_ok=True)
work = out / "crossframe"
work.mkdir(exist_ok=True)
sources = ("CrossFrame12.hpp","TernaryCross12.cpp","PlaneCross12.cpp",
           "QuaternaryCross12.cpp","PlaneFour12.cpp","replay_rank4.py")
for name in sources:
    shutil.copy2(here/name, work/name)
def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
labels = work/"rank4_all_nobasis.tsv"
if args.labels:
    shutil.copy2(Path(args.labels).resolve(), labels)
else:
    with (out/"census.log").open("wb") as log:
        subprocess.run([sys.executable,str(work/"replay_rank4.py"),"4"],cwd=work,
                       stdout=log,stderr=subprocess.STDOUT,check=True)
    print("Census:",(out/"census.log").read_text().splitlines()[-1],flush=True)
rows = labels.read_text().splitlines()
assert len(rows)==1132
assert digest(labels)=="0f9f8c7a334ab896e05860a85c4bb07d22dae319ecc6539a09ed265d599bdb0c"
keys=[tuple(map(int,row.split())) for row in rows]
assert all(len(k)==12 for k in keys)
strata=[sum(len(set(k[j:j+4]))==2 for j in (0,4,8)) for k in keys]
assert Counter(strata)=={0:710,1:256,2:144,3:22}
exe=out/"joint14"
subprocess.run(["g++","-std=c++17","-O3","-Wall","-Wextra",str(here/"Joint14.cpp"),"-o",str(exe)],check=True)
only=args.domains_only
start,end=args.range
assert 0<=start<end<=len(rows) and end-start>=4
bounds=[start+(end-start)*i//4 for i in range(5)]
def run(shard):
    a,b=bounds[shard:shard+2]
    inp=out/f"labels-{shard}.tsv"
    inp.write_text("\n".join(rows[a:b])+"\n")
    dst=out/f"joint-{shard}.txt"
    with dst.open("wb") as stdout,(out/f"joint-{shard}.log").open("wb") as stderr:
        p=subprocess.run([str(exe),str(inp)]+(["--domains-only"] if only else []),
                         stdout=stdout,stderr=stderr)
    assert p.returncode in (0,1),p.returncode
    result=dst.read_text().splitlines()
    assert len(result)==b-a
    print("shard",shard,(out/f"joint-{shard}.log").read_text().splitlines()[-1],flush=True)
    return result
with ThreadPoolExecutor(4) as pool:
    batches=list(pool.map(run,range(4)))
totals={s:Counter() for s in range(4)}
hist={s:Counter() for s in range(4)}
canonical=[]
survivors=[]
for j,batch in enumerate(batches):
    for i,line in enumerate(batch):
        x=line.split()
        assert x[:2]==["case",str(i)]
        ix=bounds[j]+i
        d=dict(zip(x[2:18:2],map(int,x[3:18:2])))
        assert list(d)==["dim","centers","sums","types","splits","nodes","prunes","survives"]
        assert len(x[18:])==d["sums"]
        pairs=[tuple(map(int,t.split(":"))) for t in x[18:]]
        assert sum(t.bit_count() for a,t in pairs)==d["types"]
        assert pairs==sorted(set(pairs))
        assert all(1<=a<625 and 1<=t<4096 for a,t in pairs)
        s=strata[ix]
        totals[s].update(d)
        hist[s][d["sums"]]+=1
        canonical.append(" ".join(["case",str(ix)]+x[2:]))
        if d["survives"]: survivors.append(ix)
result=out/"joint-all.txt"
result.write_text("\n".join(canonical)+"\n")
for s in range(4):
    print("double rows",s,"cases",sum(hist[s].values()),"totals",dict(totals[s]),"domain-size histogram",dict(sorted(hist[s].items())),flush=True)
print("joint domain/prefix output SHA256",digest(result),flush=True)
print("surviving indices",survivors,flush=True)
assert len(canonical)==end-start
print(f"ALL {end-start} JOINT DOMAIN TESTS COMPLETED (range {start}:{end})"+(" (domains only)" if only else ""),flush=True)
if args.require_empty: assert not survivors, survivors
