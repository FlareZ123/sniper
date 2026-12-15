#!/usr/bin/env python3
"""Exact uniform structural ten-site census. No floating-point solver.
Each orbit is assigned deterministically to one shard; retain the exact
unclosed placements and all residual support branches, not just totals.
"""
from collections import Counter
from pathlib import Path
import argparse, json, gzip, hashlib
import uniform_connector101 as core

def shard(a):
    rows=[];stats=Counter()
    for ix,q in enumerate(core.orbits(a.n)):
        if ix%a.shards!=a.shard:continue
        out,st,rr=core.solve(q,return_residual=True);es=core.setup(q)[0]
        w=''.join('0123456789abcdefghijklmnopqrstuvwxyz'[i] for i in q)
        missing=[[''.join('0123456789abcdefghijklmnopqrstuvwxyz'[v] for v in e),[[list(es[i]) for i in C] for f,C in rr if es[f]==e]] for e,v in sorted(out.items()) if not v]
        assert len(out)==a.n and all(C for e,C in missing)
        rows.append([w,missing]);stats.update(st)
        if len(rows)%100==0:print('shard',a.shard,'orders',len(rows),'closed',sum(a.n-len(z) for w,z in rows),flush=True)
    Path(a.out).mkdir(parents=True,exist_ok=True)
    data={'n':a.n,'shard':a.shard,'shards':a.shards,'rows':rows,'stats':dict(stats)}
    with gzip.open(Path(a.out)/('structural-%d-%d.json.gz'%(a.n,a.shard)),'wt') as f:json.dump(data,f,separators=(',',':'),sort_keys=True)
    print('SHARD',a.shard,'orders',len(rows),'complete',sum(not z for w,z in rows),'placements',sum(a.n-len(z) for w,z in rows),'residual',sum(len(z) for w,z in rows),flush=True)

def summarize(a):
    rows=[];stats=Counter()
    for j in range(a.shards):
        with gzip.open(Path(a.out)/('structural-%d-%d.json.gz'%(a.n,j)),'rt') as f:d=json.load(f)
        assert d['n']==a.n and d['shard']==j and d['shards']==a.shards
        rows.extend(d['rows']);stats.update(d['stats'])
    alphabet='0123456789abcdefghijklmnopqrstuvwxyz'
    expected={''.join(alphabet[i] for i in q) for q in core.orbits(a.n)}
    assert len(rows)==len(expected) and {w for w,_ in rows}==expected
    total=len(rows)*a.n;residual=sum(len(z) for w,z in rows)
    print('EXACT STRUCTURAL CENSUS n',a.n,'orders',len(rows),'complete',sum(not z for w,z in rows),'placements',total-residual,'of',total,'residual',residual)
    print('BRANCH STATS',dict(stats))
    frontier=[[w,z] for w,z in sorted(rows) if z]
    with gzip.open(Path(a.out)/('frontier-%d.json.gz'%a.n),'wt') as f:json.dump(frontier,f,separators=(',',':'))
    print('PASS orbit coverage and all exact structural branches')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('mode',choices=('shard','summarize'));p.add_argument('--n',type=int,default=10);p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=4);p.add_argument('--out',default='ten-site');a=p.parse_args()
    if a.mode=='shard':shard(a)
    else:summarize(a)
