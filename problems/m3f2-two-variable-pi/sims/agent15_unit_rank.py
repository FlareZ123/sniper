#!/usr/bin/env python3
"""Certify that the integer coefficient rows generate the whole lattice.
No rational or modular rank inference. The final residual column, if any,
is certified by gcd 1 (Bezout). Python 3 standard library only.
"""
import sys,time,math
from collections import Counter

def read(path):
    with open(path) as f:
        n,m=map(int,next(f).split())
        rows=[{int(j):int(c) for j,c in (x.split(':') for x in l.split())} for l in f]
    assert len(rows)==m and all(0<=j<n for r in rows for j in r)
    return n,rows

def rank(n,rows):
    freq=Counter(j for row in rows for j in row)
    pivs={};maxabs=1;start=time.monotonic()
    pending=list(enumerate(rows)); rounds=0
    while pending and len(pivs)<n:
        nxt=[];before=len(pivs);rounds+=1
        for rid,row0 in pending:
            row=row0.copy()
            while True:
                js=[j for j in row if j in pivs]
                if not js: break
                j=min(js,key=lambda j:pivs[j][0]);k=-row[j]
                for a,c in pivs[j][1].items():
                    v=row.get(a,0)+k*c
                    if v:row[a]=v;maxabs=max(maxabs,abs(v))
                    else:row.pop(a,None)
            if not row:continue
            units=[j for j,c in row.items() if abs(c)==1]
            if units:
                j=min(units,key=lambda j:(freq[j],j));s=row[j]
                if s==-1:row={a:-c for a,c in row.items()}
                assert row[j]==1 and not (set(row)&set(pivs))
                pivs[j]=(len(pivs),row)
                if len(pivs)%100==0:
                    print('rank',len(pivs),'row',rid,'maxabs',maxabs,flush=True)
                if len(pivs)==n:break
            else:nxt.append((rid,row))
        print('pass',rounds,'rank',len(pivs),'maxabs',maxabs,'pending',len(nxt),
              'time',round(time.monotonic()-start,2),flush=True)
        if len(pivs)==before:
            if len(pivs)==n-1:
                g=0;samples=[];col=None
                for rid,row in nxt:
                    assert len(row)==1
                    j,c=next(iter(row.items()))
                    assert col is None or col==j
                    col=j
                    new=math.gcd(g,c)
                    if new!=g:samples.append((rid,c,new))
                    g=new
                print('LAST COLUMN',col,'gcd',g,'witnesses',samples,flush=True)
                if g==1:
                    print('FULL BY BEZOUT',n,flush=True)
                    return n
            break
        pending=nxt
    if len(pivs)==n:print('FULL',n,'maxabs',maxabs,flush=True)
    return len(pivs)

if __name__=='__main__':
    n,rows=read(sys.argv[1])
    assert rank(n,rows)==n, 'integer lattice generation not certified'
