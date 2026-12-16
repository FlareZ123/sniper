#!/usr/bin/env python3
"""Regenerate and independently integer-check one literal certificate stage."""
import argparse, concurrent.futures as cf, gzip, hashlib, json, os
from collections import Counter
from pathlib import Path
import replay

def main():
    p=argparse.ArgumentParser();p.add_argument('stage',type=int,choices=(1,2,3));p.add_argument('--jobs',type=int,default=2);p.add_argument('--directory',type=Path,required=True);a=p.parse_args()
    i=a.stage-1
    R=next(R for j,R in replay.stages() if j==i)
    records=[None]*len(R)
    with cf.ProcessPoolExecutor(max_workers=a.jobs) as ex:
        for j,rec in ex.map(replay.job,((i,j,r) for j,r in enumerate(R)),chunksize=1):
            records[j]=rec
            if (j+1)%100==0:print('stage',a.stage,'processed',j+1,'/',len(R),flush=True)
    assert len(records)==len(R)
    assert {j for j,rec in enumerate(records) if rec[0]=='remain'}==replay.RETAIN[i]
    counts=Counter(rec[0] for rec in records);assert counts==replay.EXPECTED[i],counts
    # Reload exactly the serialized literal certificate archive, not numerical solutions.
    a.directory.mkdir(parents=True,exist_ok=True)
    dst=a.directory/('stage%d.json.gz'%a.stage)
    raw=json.dumps(records,separators=(',',':')).encode('utf-8')
    dst.write_bytes(gzip.compress(raw,mtime=0))
    with gzip.open(dst,'rt',encoding='utf-8') as f:actual=json.load(f)
    assert actual==json.loads(raw)
    for r,rec in zip(R,actual):replay.check(i,r,rec)
    print('PASS stage',a.stage,dict(counts),'sha256',hashlib.sha256(dst.read_bytes()).hexdigest(),flush=True)
if __name__=='__main__':main()
