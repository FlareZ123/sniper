#!/usr/bin/env python3
"""Exact staged residual census; every excluded task has a complete divisor scan."""
import argparse, collections, hashlib, json, os, pathlib, subprocess
from pillai_odd_near_driver_agent51 import intervals, tasks, primes_to

STAGES=[
    ("180000","200000","2000","50000","8","15000","0"),
    ("1500000","1000000","12000","250000","18","30000","0"),
    ("15000000","1000000","50000","1000000","60","50000","777"),
    ("30000000","2000000","100000","1000000","100","100000","919"),
]

def key(t):return (*t[:4],t[-1])
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def pair_check(t,fields,trial):
    # A reported status-2 task is complete. Any pair requires explicit composite
    # evidence or remains unresolved for primality (never guessed from isprime).
    pp=t[:4];A,B,a,q=t[4:]
    pieces=" ".join(fields).split(";")
    if not fields:raise ValueError("missing pair")
    result=[]
    for piece in pieces:
        x,y=map(int,piece.split())
        assert q<x<y and x%2==y%2==1
        assert B*(2*q-1)*(2*x-1)*(2*y-1)+1==122*A*q*x*y
        div=None
        for z in (x,y):
            for p in trial:
                if p*p>z:break
                if z%p==0:
                    div=(z,p,z//p)
                    assert 1<p<z and p*(z//p)==z
                    break
            if div:break
        result.append({"prefix":pp,"q":q,"x":x,"y":y,"factor":div})
    return result

def main():
    p=argparse.ArgumentParser()
    p.add_argument("prefixes");p.add_argument("checker")
    p.add_argument("rmin",type=int);p.add_argument("rmax",type=int);p.add_argument("den",type=int)
    p.add_argument("--shards",type=int,default=1);p.add_argument("--shard",type=int,default=0)
    p.add_argument("--threads",type=int,default=4);p.add_argument("--stage-count",type=int,default=4)
    p.add_argument("--exclude-prefix",action="append",default=[])
    p.add_argument("--workdir",required=True)
    a=p.parse_args()
    assert 0<=a.shard<a.shards and 1<=a.stage_count<=len(STAGES)
    work=pathlib.Path(a.workdir);work.mkdir(parents=True,exist_ok=True)
    checker=str(pathlib.Path(a.checker).resolve())
    rows=list(intervals(a.prefixes,a.rmin,a.rmax,a.den))
    excluded={tuple(map(int,s.split(","))) for s in a.exclude_prefix}
    assert excluded<=set(r[0] for r in rows)
    rows=[r for r in rows if r[0] not in excluded]
    bypref={r[0]:[] for r in rows}
    for t in tasks(rows):bypref[t[:4]].append(t)
    loads=[0]*a.shards;assign=[[] for _ in loads]
    for pp in sorted(bypref,key=lambda k:(-len(bypref[k]),k)):
        i=min(range(a.shards),key=lambda j:(loads[j],j))
        assign[i].append(pp);loads[i]+=len(bypref[pp])
    selected=set(assign[a.shard])
    selected_rows=[r for r in rows if r[0] in selected]
    all_tasks=[t for r in selected_rows for t in bypref[r[0]]]
    assert len({key(t) for t in all_tasks})==len(all_tasks)==loads[a.shard]
    pending=all_tasks;done={};pairs=[];receipts=[];trial=primes_to(1000000)
    for i,stage in enumerate(STAGES[:a.stage_count],1):
        if not pending:break
        pin=work/f"stage{i}.in";pout=work/f"stage{i}.out";perr=work/f"stage{i}.err"
        with pin.open("w") as f:
            for t in pending:print(*t,file=f)
        with pin.open() as fi,pout.open("w") as fo,perr.open("w") as fe:
            subprocess.run([checker,*stage],stdin=fi,stdout=fo,stderr=fe,check=True,
                           env={**os.environ,"OMP_NUM_THREADS":str(a.threads)})
        lines=[l.split() for l in pout.open()]
        assert len(lines)==len(pending)
        stats=collections.Counter();nxt=[]
        for t,line in zip(pending,lines):
            assert tuple(map(int,line[:5]))==key(t)
            st=int(line[5]);assert st in (0,1,2),line
            stats[st]+=1
            if st==0:nxt.append(t);continue
            if st==2:
                evidence=pair_check(t,line[8:],trial);pairs.extend(evidence)
                if not all(e["factor"] for e in evidence):
                    done[key(t)]="pair_unresolved";continue
            assert key(t) not in done
            done[key(t)]="no_pair" if st==1 else "composite_pairs"
        receipts.append({"stage":i,"args":stage,"input":len(pending),"statuses":dict(stats),
                         "in_sha256":digest(pin),"out_sha256":digest(pout)})
        print("STAGE",json.dumps(receipts[-1],sort_keys=True),flush=True)
        pending=nxt
    unresolved={key(t) for t in pending}
    assert not unresolved.intersection(done) and len(done)+len(unresolved)==len(all_tasks)
    records=[]
    for pp,A,B,a0,lo,hi in selected_rows:
        counter=collections.Counter(done.get(key(t),"factor_unresolved") for t in bypref[pp])
        records.append({"prefix":pp,"raw":max(0,hi-lo+1),"compatible":len(bypref[pp]),
                        "statuses":dict(counter)})
    summary={"R":[a.rmin,a.rmax],"den":a.den,"shard":a.shard,"shards":a.shards,
             "global_prefixes":len(rows),"global_compatible":sum(loads),"excluded":sorted(excluded),
             "records":records,"receipts":receipts,"pairs":pairs,
             "unresolved":len(unresolved)+sum(v=="pair_unresolved" for v in done.values())}
    (work/"summary.json").write_text(json.dumps(summary,indent=2,sort_keys=True)+"\n")
    print("SUMMARY",json.dumps(summary,sort_keys=True),flush=True)
if __name__=="__main__":main()
