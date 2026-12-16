#!/usr/bin/env python3
"""Exact m34 leaf-free checker, independent degree-key sharding and resumable receipts."""
import argparse, concurrent.futures, gzip, hashlib, itertools, json, os, pathlib, subprocess, tempfile
ROOT=pathlib.Path(__file__).resolve().parent
def sha(x): return hashlib.sha256(x).hexdigest()
def keys(pmin=8,pmax=14,qmin=8,qmax=17):
    D={n:sorted([tuple(reversed(x)) for x in itertools.combinations_with_replacement(range(2,7),n) if sum(x)==34],reverse=True) for n in range(8,18)}
    return [(p,q,i,j) for p in range(pmin,pmax+1) for q in range(max(p,qmin),min(qmax,17,28-p)+1) for i,a in enumerate(D[p]) for j,b in enumerate(D[q]) if p!=q or a>=b],D
def prepare(d):
    data=json.load(gzip.open(ROOT/"rank7-m34-square-certificate.json.gz","rt"))
    for n,s in data["files"].items(): (d/n).write_text(s)
    for entry in json.load(gzip.open(ROOT/"rank7-m34-variant-patches.json.gz","rt")):
        subprocess.run(["patch","--batch","--fuzz=0","-o",str(d/entry["file"]),str(d/entry["base"])],input=entry["diff"],text=True,check=True,stdout=subprocess.DEVNULL)
        assert sha((d/entry["file"]).read_bytes())==entry["sha256"]
    for s,e in [("rank7_m34_mixed.cpp","check"),("rank7_m34_mixed_shard.cpp","shard"),("support34v2.cpp","support")]:
        subprocess.run(["g++","-O3","-std=c++17",str(d/s),"-o",str(d/e)],check=True)
def masks(co,d):
    groups=[len(list(v)) for _,v in itertools.groupby(co)]
    q=len(co)
    def rec(k,left,shift,b):
        if k==len(groups):
            if not left: yield b
            return
        n=groups[k]; shift-=n
        for x in range(max(0,left-sum(groups[k+1:])),min(n,left)+1):
            yield from rec(k+1,left-x,shift,b|(((1<<x)-1)<<shift))
    return list(rec(0,d,q,0))
def run_key(d,k,D,timeout):
    def one(mask=None):
        cmd=[str(d/("check" if mask is None else "shard")),*map(str,k)]
        if mask is not None: cmd.append(str(mask))
        lines=subprocess.check_output(cmd,text=True,timeout=timeout).splitlines()
        final=[x.split() for x in lines if x.startswith(("COUNT ","SKIP "))]
        bad=[x for x in lines if x.startswith("BAD ")]
        assert len(final)==1 and len(lines)==len(bad)+1 and tuple(map(int,final[0][1:5]))==tuple(k)
        if final[0][0]=="SKIP":
            assert not bad
            return None,[]
        counts=list(map(int,final[0][5:13]))
        assert len(bad)==counts[-1]
        return counts,bad
    try:
        counts,bad=one()
        return {"key":k,"counts":counts,"bad":bad}
    except subprocess.TimeoutExpired:
        p,q,i,j=k
        ms=masks(D[q][j],D[p][i][0])
        counts=[0]*8; bad=[]; shards=[]
        for m in ms:
            c,b=one(m)
            assert c is not None
            counts=[x+y for x,y in zip(counts,c)]
            bad.extend(b);shards.append([m,c])
        counts[0]-=len(ms)-1
        assert len(bad)==counts[-1] and len(bad)==len(set(bad))
        return {"key":k,"counts":counts,"bad":bad,"shards":shards}
def main():
    a=argparse.ArgumentParser()
    a.add_argument("--pmin",type=int,default=9);a.add_argument("--pmax",type=int,default=14)
    a.add_argument("--qmin",type=int,default=8);a.add_argument("--qmax",type=int,default=17)
    a.add_argument("--shard",type=int,default=0);a.add_argument("--shards",type=int,default=1)
    a.add_argument("--workers",type=int,default=2);a.add_argument("--timeout",type=int,default=150)
    a.add_argument("--out",required=True); a=a.parse_args()
    out=pathlib.Path(a.out);out.mkdir(parents=True,exist_ok=True)
    allkeys,D=keys(a.pmin,a.pmax,a.qmin,a.qmax)
    selected=allkeys[a.shard::a.shards]
    receipts=out/"keys.jsonl"
    done={}
    if receipts.exists():
        for l in receipts.read_text().splitlines():
            r=json.loads(l);done[tuple(r["key"])]=r
    assert set(done)<=set(selected)
    with tempfile.TemporaryDirectory() as d:
        d=pathlib.Path(d);prepare(d)
        todo=[k for k in selected if k not in done]
        # Large dimensions are cheap and can be eliminated early.
        todo.sort(key=lambda k:(-(k[0]+k[1]),k))
        with receipts.open("a") as f, concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as pool:
            jobs={pool.submit(run_key,d,k,D,a.timeout):k for k in todo}
            for fut in concurrent.futures.as_completed(jobs):
                r=fut.result();done[tuple(r["key"])]=r
                f.write(json.dumps(r,separators=(",",":"))+"\n");f.flush()
                if len(done)%100==0: print("PROGRESS",len(done),"/",len(selected),flush=True)
        assert set(done)==set(selected)
        bad=sorted(x for r in done.values() for x in r["bad"])
        assert len(bad)==len(set(bad))
        (out/"bad.txt").write_text("".join(x+"\n" for x in bad))
        with (out/"support.txt").open("w") as f:
            subprocess.run([str(d/"support"),str(out.resolve()/"bad.txt")],stdout=f,check=True,timeout=900)
    support=(out/"support.txt").read_text().splitlines()
    ss=[l.split() for l in support if l.startswith("SUPPORT ")]
    fails=[l for l in support if l.startswith("FAIL ")]
    assert len(ss)==len(bad)
    totals=[sum(r["counts"][i] for r in done.values() if r["counts"] is not None) for i in range(8)]
    summary={"shard":a.shard,"shards":a.shards,"keys":len(done),"skips":sum(r["counts"] is None for r in done.values()),"totals":totals,"bad":len(bad),"support_records":len(ss),"unresolved":len(fails)}
    (out/"summary.json").write_text(json.dumps(summary,sort_keys=True)+"\n")
    print("RESULT",json.dumps(summary,sort_keys=True),flush=True)
if __name__=="__main__": main()
