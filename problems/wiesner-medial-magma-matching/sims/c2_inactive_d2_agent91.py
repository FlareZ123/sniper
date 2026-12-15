#!/usr/bin/env python3
"""Exhaust the disjoint inactive-star C=2 D2 pure-receiver branch.

Only complete Lean-checked LRAT exclusions count. A timeout, SAT or
checker failure stays unresolved. The canonical census is pinned.
"""
import argparse, hashlib, itertools as it, json, os, re, subprocess, sys, tempfile
from pathlib import Path
from fixed_u_sat_d3_agent3 import encode

P=Path(__file__).resolve().parent
CENSUS="96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81"
INDICES=(1388,1409,1411,1425,1427,1428,1460,1465,1466,1476,1477,1478)

def sha(b): return hashlib.sha256(b).hexdigest()

def partitions(xs):
    if not xs:
        yield ()
        return
    x,*rest=xs
    for p in partitions(rest):
        yield ((x,),)+p
        for j,g in enumerate(p):
            yield p[:j]+((x,)+g,)+p[j+1:]

def generate():
    data=subprocess.check_output([sys.executable,str(P/"census309_agent9.py")])
    assert sha(data)==CENSUS
    ss=[tuple(map(int,l.split())) for l in data.decode().splitlines()]
    assert len(ss)==1479
    indices=tuple(i for i,s in enumerate(ss) if sum(b&1 for b in s)==1)
    assert indices==INDICES
    result=[]
    for i in indices:
        s=ss[i]
        inc=[tuple(b for b in range(8) if b!=z and s[b]>>z&1) for z in range(8)]
        assert not inc[0] and all(1<=len(x)<=3 for x in inc[1:])
        cases=set()
        for pp in it.product(*(tuple(partitions(x)) for x in inc)):
            excess=sum(min(len(g),len(h)) for p in pp for g,h in it.combinations(p,2))
            if excess!=2: continue
            assert sum(map(len,pp))==9
            rows=[]
            for z,p in enumerate(pp):
                for g in p:
                    row=[1]*8
                    for b in g: row[b]=0
                    row[z]+=len(g)
                    rows.append(tuple(row))
            u=tuple(sorted(rows+[(1,)*8]*2))
            assert len(u)==11 and all(sum(x)==8 for x in u)
            assert sum(x==(1,)*8 for x in u)==2
            assert sum(min(x[z],y[z]) for x,y in it.combinations(u,2) for z in range(8))==311
            assert all(sum(x[z]>0 for x in u)==12-s[z].bit_count() for z in range(8))
            cases.add(u)
        assert len(cases)==(30 if i in (1409,1460,1465,1476) else 25)
        result.extend((i,s,u) for u in sorted(cases))
    assert len(result)==320 and len(set(result))==320
    return result

def solve(j,case,seconds):
    i,s,u=case
    r={"case":j,"support":i,"status":"UNKNOWN"}
    try:
        with tempfile.TemporaryDirectory(prefix=f"medial_c2d2_{j}_") as td:
            cnf=Path(td)/"case.cnf"; lrat=Path(td)/"case.lrat"
            c=encode(s,u,"rank"); c.write(cnf)
            r.update(variables=c.n,clauses=len(c.clauses),cnf_sha256=sha(cnf.read_bytes()))
            del c
            q=subprocess.run([os.environ.get("CADICAL","cadical"),"--lrat","--no-binary","--checkproof=2","-q","-t",str(seconds),str(cnf),str(lrat)],capture_output=True,timeout=seconds+15)
            r["solver_rc"]=q.returncode
            if q.returncode!=20:
                r["status"]="SAT_UNREVIEWED" if q.returncode==10 else "UNKNOWN"
                r["diagnostic"]=q.stderr.decode(errors="replace")[-2000:]
                return r
            q=subprocess.run([os.environ.get("LEAN","lean"),"--run",str(P/"CheckRankLRAT9.lean"),str(cnf),str(lrat)],capture_output=True,text=True,timeout=180)
            a=re.search(r"LRAT check PASS: (\d+) clauses, (\d+) proof actions",q.stdout)
            if q.returncode==0 and a and int(a[1])==r["clauses"]:
                r.update(status="CHECKED_UNSAT",actions=int(a[2]))
            else:
                r.update(status="CHECKER_FAILURE",diagnostic=(q.stdout+q.stderr)[-2000:])
    except subprocess.TimeoutExpired as e:
        r.update(status="TIMEOUT",diagnostic=str(e))
    except Exception as e:
        r.update(status="ERROR",diagnostic=repr(e))
    return r

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--shard",type=int,default=0)
    p.add_argument("--shards",type=int,default=32)
    p.add_argument("--seconds",type=int,default=75)
    p.add_argument("--out",type=Path,default=Path("c2d2.jsonl"))
    p.add_argument("--manifest-only",action="store_true")
    a=p.parse_args(); assert 0<=a.shard<a.shards
    cases=generate()
    raw="".join(" ".join(map(str,(i,*s,*it.chain.from_iterable(u))))+"\n" for i,s,u in cases).encode()
    print("C2 inactive D2",len(cases),"manifest sha256",sha(raw),flush=True)
    if a.manifest_only: return
    results=[]
    with a.out.open("w") as f:
        for j in range(a.shard,len(cases),a.shards):
            r=solve(j,cases[j],a.seconds); results.append(r)
            line=json.dumps(r,sort_keys=True)
            print(line,flush=True); f.write(line+"\n"); f.flush()
    assert [r["case"] for r in results]==list(range(a.shard,len(cases),a.shards))
    checked=sum(r["status"]=="CHECKED_UNSAT" for r in results)
    print("checked",checked,"of",len(results),flush=True)
    if checked!=len(results): sys.exit(1)

if __name__=="__main__": main()
