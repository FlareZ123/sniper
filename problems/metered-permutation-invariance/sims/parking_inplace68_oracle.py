#!/usr/bin/env python3
"""Independent literal-queue oracle, exact rational all-length gate."""
from fractions import Fraction as F
from itertools import permutations
from pathlib import Path
import argparse, subprocess, os
CAP=8191<<15
GRID=[(4096+(i%4096))<<(i//4096) for i in range(65536)]
from bisect import bisect_left,bisect_right

def parse(text):
    lines=text.splitlines();meta=lines[0].split()
    assert meta[:2]==['META','n'] and meta[11]=='blocks', meta
    n,t,sign,cap,full=map(int,meta[2:11:2]);g=tuple(map(int,meta[12:]))
    assert sum(g)==n and cap==CAP and 0<t<n and sign in (-1,1)
    rows=[tuple(map(int,l.split()[1:])) for l in lines[1:] if l.startswith('ROW ')]
    assert all(len(r)==9 for r in rows) and [r[0] for r in rows]==list(range(1,len(rows)+1))
    return n,t,sign,g,full,rows

def literal(n,t,sign,g,H):
    cat=tuple(j for j,k in enumerate(g) for _ in range(k))
    levels=[list(permutations(range(n),p)) for p in range(t+1)]
    def proj(q): return tuple(cat[x] for x in q)
    keys=[set(map(proj,qs)) for qs in levels]
    a=dict.fromkeys(keys[t],CAP);r=[]
    succ=[]
    for p,qs in enumerate(levels):
        ds=[]
        for q in qs:
            vacant=set(range(n))-set(q);targets=[]
            for k in range(n):
                avail=[v for v in vacant if v<=k]
                if avail:
                    qq=q+(max(avail),)
                    if p==t: qq=qq[1:]
                    targets.append(proj(qq))
            ds.append((proj(q),targets))
        succ.append(ds)
    def reduce(p,values,D):
        raw={}
        for q,targets in succ[p]:
            x=sum(values[k] for k in targets)
            if q not in raw: raw[q]=x
            elif sign>0: raw[q]=min(raw[q],x)
            else: raw[q]=max(raw[q],x)
        def quant(x):
            if sign>0:return GRID[bisect_right(GRID,x//D)-1]
            return GRID[bisect_left(GRID,(x+D-1)//D)]
        return raw,{k:quant(v) for k,v in raw.items()}
    for h in range(1,H+1):
        D=(n*max(a.values())+CAP-1)//CAP
        raw,b=reduce(t,a,D)
        rate=[F(v,a[k]) for k,v in raw.items()];lo,hi=(min(rate),max(rate)) if (h-1)%t==0 else (F(0),F(0))
        child=a
        for p in range(t-1,-1,-1):
            _,child=reduce(p,child,D if p==t-1 else n)
        r.append((h,D,min(b.values()),max(b.values()),child[()],lo.numerator,lo.denominator,hi.numerator,hi.denominator))
        a=b
    return len(keys[t]),r,sum(map(len,levels))*H

def comps(n):
    if n==0: yield ()
    else:
        for i in range(1,n+1):
            for rest in comps(n-i): yield (i,)+rest

def verify(exe):
    checks=rows_checked=literal_rows=0
    for n in range(2,7):
        for g in comps(n):
            for t in range(1,n):
                for sign in (-1,1):
                    H=t+2 # includes a complete phase cycle and wraparound
                    out=subprocess.check_output([exe,str(t),str(sign),str(H),*map(str,g)],text=True,stderr=subprocess.DEVNULL,env={**os.environ,'OMP_NUM_THREADS':'2','CHUNK68':'3'})
                    n1,t1,s1,g1,full,got=parse(out)
                    assert (n1,t1,s1,g1)==(n,t,sign,g)
                    full1,want,work=literal(n,t,sign,g,H);assert full==full1
                    for x,y in zip(got,want):
                        assert x[:5]==y[:5] and F(*x[5:7])==F(*y[5:7]) and F(*x[7:9])==F(*y[7:9]), (n,t,sign,g,x,y)
                    checks+=1;rows_checked+=len(got);literal_rows+=work
    print('PASS',checks,'boards,',rows_checked,'trace rows,',literal_rows,'literal rows')

def envelope(path):
    n,t,sign,g,full,rows=parse(Path(path).read_text());bounds={};anchors=[];prod=1
    for h,D,lo,hi,empty,*rates in rows:
        assert 1<=D<=n and 0<lo<=hi<=CAP and 0<empty<=CAP
        prod*=D;m=h+t-1;v=F(empty*prod*n**(t-1),CAP)
        rate=F(*(rates[:2] if sign>0 else rates[2:]));bounds[m]=v
        if rate:anchors.append((m,v,rate))
    return n,t,sign,bounds,anchors

def gate(lower,upper,known=23,limit=400):
    n,t,s,L,la=envelope(lower);n2,t2,s2,U,ua=envelope(upper)
    assert n==n2 and t2==t+1 and s==1 and s2==-1
    def at(m,base,anchors,lower):
        a=([base[m]] if m in base else [])+[v*r**(m-k) for k,v,r in anchors if k<=m]
        if a:return max(a) if lower else min(a)
    print('best certified full seed rates',max(x[2] for x in la),min(x[2] for x in ua),float(max(x[2] for x in la)),float(min(x[2] for x in ua)))
    checked=known
    for m in range(known+1,limit+1):
        lo,hi=at(m,L,la,True),at(m,U,ua,False)
        if lo is None or hi is None or lo<=hi:
            print('Consecutive strict certified through',checked,'first uncovered',m,'ratio',float(lo/hi) if lo and hi else None);break
        checked=m
        for k,v,r in la:
            for j,w,s in ua:
                if max(k,j)<=m and r>=s and v*r**(m-k)>w*s**(m-j):
                    print('ALL-LENGTH PASS, anchor',m,'rates',r,s);return True
    print('INCONCLUSIVE: no complete permanent separation');return False
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exe');p.add_argument('--gate',nargs=2);p.add_argument('--known',type=int,default=23);p.add_argument('--limit',type=int,default=400);a=p.parse_args()
    if a.exe:verify(a.exe)
    if a.gate:gate(*a.gate,a.known,a.limit)
