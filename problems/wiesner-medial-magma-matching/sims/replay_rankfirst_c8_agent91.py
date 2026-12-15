#!/usr/bin/env python3
"""Exact C8 sharding: UNSAT only after Lean checks the textual LRAT."""
import argparse, hashlib, math, pathlib, re, subprocess, tempfile
from rankfirst_c8_agent91 import encode

def main():
    p=argparse.ArgumentParser()
    p.add_argument('census'); p.add_argument('ledger')
    p.add_argument('--shard',type=int,required=True)
    p.add_argument('--shards',type=int,required=True)
    p.add_argument('--timeout',type=int,default=60)
    p.add_argument('--minimum-index',type=int,default=300)
    a=p.parse_args()
    assert 0<=a.shard<a.shards and a.timeout>0
    data=pathlib.Path(a.census).read_bytes()
    assert hashlib.sha256(data).hexdigest()=='96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81'
    supports=[tuple(map(int,l.split())) for l in data.decode().splitlines()]
    assert len(supports)==1479
    eligible=[i for i,s in enumerate(supports) if i>=a.minimum_index and
              sum(math.comb(sum((m>>z)&1 for m in s)-1,2) for z in range(8))>=8]
    if a.minimum_index==300: assert len(eligible)==452
    ids=eligible[a.shard::a.shards]
    checker=pathlib.Path(__file__).with_name('CheckRankLRAT9.lean').resolve()
    complete=True
    with open(a.ledger,'w',buffering=1) as out, tempfile.TemporaryDirectory() as d:
        def line(s):
            print(s,flush=True); print(s,file=out,flush=True)
        line(f'ASSIGN {a.shard}/{a.shards} {ids}')
        for i in ids:
            cnf=pathlib.Path(d)/'case.cnf'; lrat=pathlib.Path(d)/'case.lrat'
            if lrat.exists(): lrat.unlink()
            c=encode(supports[i]); c.write(cnf)
            digest=hashlib.sha256(cnf.read_bytes()).hexdigest()
            try:
                cp=subprocess.run(['cadical','-q','--lrat','--no-binary','--checkproof=2',str(cnf),str(lrat)],
                                  capture_output=True,text=True,timeout=a.timeout)
            except subprocess.TimeoutExpired:
                line(f'{i} TIMEOUT {c.n} {len(c.clauses)} {digest}'); complete=False; continue
            if cp.returncode!=20:
                line(f'{i} NON_UNSAT({cp.returncode}) {c.n} {len(c.clauses)} {digest}')
                print(cp.stdout[-4000:],cp.stderr[-2000:],flush=True); complete=False; continue
            try:
                ck=subprocess.run(['lean','--run',str(checker),str(cnf),str(lrat)],
                                  capture_output=True,text=True,timeout=120)
            except subprocess.TimeoutExpired:
                line(f'{i} CHECK_TIMEOUT {digest}'); complete=False; continue
            match=re.search(r'LRAT check PASS: (\d+) clauses, (\d+) proof actions',ck.stdout)
            if ck.returncode or not match or int(match[1])!=len(c.clauses):
                line(f'{i} CHECK_FAILED {digest} {ck.returncode}'); print(ck.stdout,ck.stderr,flush=True)
                complete=False;continue
            line(f'{i} UNSAT_LRAT {c.n} {len(c.clauses)} {match[2]} {digest} {hashlib.sha256(lrat.read_bytes()).hexdigest()}')
        line(f'FINISHED {a.shard}/{a.shards} {len(ids)} complete={int(complete)}')
    return 0 if complete else 1

if __name__=='__main__': raise SystemExit(main())
