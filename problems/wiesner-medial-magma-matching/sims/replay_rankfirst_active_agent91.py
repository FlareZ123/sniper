#!/usr/bin/env python3
"""Exact rank-layer replay; skip inherited whole-support exclusions."""
import argparse, hashlib, json, math, pathlib, re, subprocess, tempfile
from rankfirst_layers_agent91 import encode, decode_model

def main():
    p=argparse.ArgumentParser()
    p.add_argument('census'); p.add_argument('ledger')
    p.add_argument('--excess',type=int,required=True)
    p.add_argument('--shard',type=int,required=True)
    p.add_argument('--shards',type=int,required=True)
    p.add_argument('--timeout',type=int,default=90)
    p.add_argument('--check-timeout',type=int,default=180)
    p.add_argument('--minimum-index',type=int,default=0)
    p.add_argument('--maximum-index',type=int,default=1479)
    p.add_argument('--inactive-star-only',action='store_true')
    p.add_argument('--active-star-only',action='store_true')
    p.add_argument('--exclude-indices',type=int,nargs='*',default=[])
    p.add_argument('--no-cuts',action='store_true')
    p.add_argument('--indices',type=int,nargs='+')
    a=p.parse_args()
    assert 0<=a.shard<a.shards and a.timeout>0 and 2<=a.excess<=8
    data=pathlib.Path(a.census).read_bytes()
    assert hashlib.sha256(data).hexdigest()=='96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81'
    supports=[tuple(map(int,l.split())) for l in data.decode().splitlines()]
    assert len(supports)==1479
    # Inherited exact whole-support LRAT ledger: 0..639 except four.
    closed=set(range(640))-{322,327,354,356}
    if a.excess==2:closed.update((322,327,354,356))
    if a.excess==8:closed.update((1460,1465,1476,1478))
    def incoming(s):return [sum((m>>z)&1 for m in s)-1 for z in range(8)]
    eligible=[i for i,s in enumerate(supports)
              if i not in closed and a.minimum_index<=i<a.maximum_index and
              sum(math.comb(v,2) for v in incoming(s))>=a.excess
              and (not a.inactive_star_only or incoming(s)[0]==0)
              and (not a.active_star_only or incoming(s)[0]>0)
              and i not in a.exclude_indices
              and (a.indices is None or i in a.indices)]
    if not a.inactive_star_only and a.indices is None and a.minimum_index==0 and a.maximum_index==1479:
        if a.excess==7:assert len(eligible)==727
        if a.excess==8:assert len(eligible)==279
    eligible.sort(key=lambda i:(incoming(supports[i])[0]!=0,i))
    ids=eligible[a.shard::a.shards]
    checker=pathlib.Path(__file__).with_name('CheckRankLRAT9.lean').resolve()
    complete=True
    with open(a.ledger,'w',buffering=1) as out, tempfile.TemporaryDirectory() as d:
        def line(s):
            print(s,flush=True); print(s,file=out,flush=True)
        line(f'ASSIGN C={a.excess} {a.shard}/{a.shards} {ids}')
        for i in ids:
            cnf=pathlib.Path(d)/'case.cnf'; lrat=pathlib.Path(d)/'case.lrat'
            if lrat.exists(): lrat.unlink()
            c=encode(supports[i],a.excess,cuts=not a.no_cuts); c.write(cnf)
            digest=hashlib.sha256(cnf.read_bytes()).hexdigest()
            try:
                cp=subprocess.run(['cadical','-q','--lrat','--no-binary','--checkproof=2',str(cnf),str(lrat)],
                                  capture_output=True,text=True,timeout=a.timeout)
            except subprocess.TimeoutExpired:
                line(f'{i} TIMEOUT {c.n} {len(c.clauses)} {digest}'); complete=False; continue
            if cp.returncode==10:
                witness=decode_model(c,cp.stdout)
                dest=pathlib.Path(a.ledger).with_suffix(f'.{i}.witness.json')
                dest.write_text(json.dumps(witness,indent=2)+'\n')
                line(f'{i} SAT_VERIFIED_TABLE {dest} {digest}')
                return 2
            if cp.returncode!=20:
                line(f'{i} NON_UNSAT({cp.returncode}) {c.n} {len(c.clauses)} {digest}')
                print(cp.stdout[-4000:],cp.stderr[-2000:],flush=True); complete=False; continue
            try:
                ck=subprocess.run(['lean','--run',str(checker),str(cnf),str(lrat)],
                                  capture_output=True,text=True,timeout=a.check_timeout)
            except subprocess.TimeoutExpired:
                line(f'{i} CHECK_TIMEOUT {digest}'); complete=False; continue
            match=re.search(r'LRAT check PASS: (\d+) clauses, (\d+) proof actions',ck.stdout)
            if ck.returncode or not match or int(match[1])!=len(c.clauses):
                line(f'{i} CHECK_FAILED {digest} {ck.returncode}'); print(ck.stdout,ck.stderr,flush=True)
                complete=False;continue
            hh=hashlib.sha256()
            with lrat.open('rb') as f:
                for chunk in iter(lambda:f.read(1048576),b''):hh.update(chunk)
            line(f'{i} UNSAT_LRAT {c.n} {len(c.clauses)} {match[2]} {digest} {hh.hexdigest()}')
        line(f'FINISHED C={a.excess} {a.shard}/{a.shards} {len(ids)} complete={int(complete)}')
    return 0 if complete else 1

if __name__=='__main__': raise SystemExit(main())
