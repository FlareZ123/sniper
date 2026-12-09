#!/usr/bin/env python3
"""Replay the exact square m34 certificate, retaining no dependency outside archive."""
import argparse, concurrent.futures, gzip, hashlib, itertools, json, pathlib, subprocess, tempfile
p=argparse.ArgumentParser()
p.add_argument("archive")
p.add_argument("--workers",type=int,default=4)
a=p.parse_args()
data=json.load(gzip.open(a.archive,"rt"))
def sha(b): return hashlib.sha256(b).hexdigest()
def need(x,msg):
    if not x: raise RuntimeError(msg)
seq=sorted([tuple(reversed(x)) for x in itertools.combinations_with_replacement(range(2,7),8) if sum(x)==34],reverse=True)
keys={(i,j) for i,x in enumerate(seq) for j,y in enumerate(seq) if x>=y}
expected={(i,j):(l,b) for i,j,l,b in data["keys"]}
need(len(keys)==len(expected)==len(data["keys"])==496 and keys==set(expected),"degree key coverage")
shards={m:(l,b) for m,l,b in data["shards"]}
need(len(shards)==len(data["shards"])==28 and set(shards)=={sum(1<<j for j in c) for c in itertools.combinations(range(8),6)},"first row shard coverage")
with tempfile.TemporaryDirectory() as d:
    d=pathlib.Path(d)
    for name in ("rank7_m34.cpp","support34.cpp"):
        (d/name).write_text(data["files"][name])
    s=(d/"rank7_m34.cpp").read_text()
    s=s.replace("int p,q; vector<int>rd,goal;","int p,q; U prefix=0; vector<int>rd,goal;").replace("if(k==ng){if(need)return;","if(k==ng){if(need)return;if(i==0&&prefix&&mask!=prefix)return;").replace("Search s; s.p=p;s.q=q;","Search s; s.p=p;s.q=q;s.prefix=argc>5?strtoull(argv[5],nullptr,10):0;")
    need(sha(s.encode())==data["shard_sha256"],"shard source hash")
    (d/"rank7_m34_shard.cpp").write_text(s)
    for src,exe in (("rank7_m34.cpp","check"),("rank7_m34_shard.cpp","shard"),("support34.cpp","support")):
        subprocess.run(["g++","-O3","-std=c++17",str(d/src),"-o",str(d/exe)],check=True)
    jobs=[(i,j,None) for i,j in sorted(keys) if (i,j)!=(21,21)]+[(21,21,m) for m in sorted(shards)]
    def run(job):
        i,j,m=job
        cmd=[str(d/("check" if m is None else "shard")),"8","8",str(i),str(j)]
        if m is not None: cmd.append(str(m))
        lines=subprocess.check_output(cmd,text=True).splitlines()
        count=[x.split() for x in lines if x.startswith("COUNT ")]
        bad=[x for x in lines if x.startswith("BAD ")]
        need(len(count)==1 and len(lines)==len(bad)+1 and tuple(map(int,count[0][1:5]))==(8,8,i,j),f"bad output {job}")
        v=list(map(int,count[0][5:13]))
        need(tuple(v[-2:])==(expected[i,j] if m is None else shards[m]) and len(bad)==v[-1],f"count mismatch {job}")
        return job,v,bad
    totals=[0]*8
    split=[0,0]
    bad=[]
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as pool:
        for job,v,b in pool.map(run,jobs):
            totals=[x+y for x,y in zip(totals,v)]
            if job[2] is not None: split=[x+y for x,y in zip(split,v[-2:])]
            bad.extend(b)
    totals[0]-=27
    need(tuple(split)==expected[21,21] and totals==data["totals"],"aggregate counts")
    need(len(bad)==len(set(bad))==9729,"BAD representative coverage")
    raw=("".join(x+"\n" for x in sorted(bad))).encode()
    need(sha(raw)==data["bad_sha256"],"BAD hash")
    (d/"bad.txt").write_bytes(raw)
    out=subprocess.check_output([str(d/"support"),str(d/"bad.txt")])
    need(sha(out)==data["support_sha256"],"support log hash")
    sums=[0]*10
    classes=0
    for line in out.decode().splitlines():
        if line.startswith("FAIL "): raise RuntimeError(line)
        if line.startswith("SUPPORT "):
            fields=line.split()
            sums=[x+y for x,y in zip(sums,map(int,fields[5:15]))]
            classes+=1
    need([classes]+sums==data["support_counts"],"support totals")
    print("PASS",len(keys),"keys,",len(bad),"BAD patterns solved; totals",totals,"support",[classes]+sums)
