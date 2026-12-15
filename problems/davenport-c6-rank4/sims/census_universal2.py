#!/usr/bin/env python3
"""Reproduce the exact endpoint-domain census using universal center constraints."""
import argparse
from pathlib import Path
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
import time
from universal2 import universal

def cases(lane,path):
    for i,line in enumerate(path.read_text().splitlines()):
        a=list(map(int,line.split()));ys=a[:12];pos=12
        for g in range(12):
            n=a[pos];d=sorted(a[pos+1:pos+n+1]);pos+=n+1
            yield lane,i,g,ys,d
        assert pos==len(a)

def check(task):
    lane,i,g,ys,expected=task
    d=universal(ys,g);assert d[-1]==expected,(lane,i,g,d[-1],expected)
    k=len(d[3]['free']);j=len(d[5]['free']);r=sum(bool(es) for es in d[-2])
    return lane,i,g,k,j,len(d[4]),r,len(expected),len(d[0])

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--jobs',type=int,default=3);p.add_argument('--one',type=Path,required=True);p.add_argument('--zero',type=Path,required=True);a=p.parse_args()
    start=time.monotonic(); hist=Counter(); exceptions=[];n=0;counts=Counter()
    with ProcessPoolExecutor(max_workers=a.jobs) as ex:
        for lane,i,g,k,j,w,r,d,base in ex.map(check,[*cases('one',a.one),*cases('zero',a.zero)],chunksize=12):
            hist[(lane,k,j,w,r,d)]+=1;counts[lane]+=1;n+=1
            if r:exceptions.append((lane,i,g,k,j,w,r,d))
            if n%600==0:print(n,'fibers',round(time.monotonic()-start,1),'sec',flush=True)
    print('PASS',n,'fibers',dict(counts), 'time',round(time.monotonic()-start,1))
    print('histogram',sorted(hist.items()));print('exceptions',exceptions)
