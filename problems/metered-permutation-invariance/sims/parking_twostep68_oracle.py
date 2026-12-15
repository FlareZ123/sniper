#!/usr/bin/env python3
"""Literal independent two-step FIFO and both prefix anchors (even meters)."""
from fractions import Fraction as F
from itertools import permutations
from bisect import bisect_left,bisect_right
import os,subprocess,sys
CAP=8191<<15
GRID=[(4096+i%4096)<<(i//4096) for i in range(65536)]
def check(exe,n,t,L,sgn):
    g=(1,)*L+(n-L,); H=t+2
    queues=list(permutations(range(n),t));cat=lambda q:tuple(min(L,y) for y in q)
    cells={cat(q) for q in queues}; qrows={}; mass={}
    for q in queues:
        vacant=set(range(n))-set(q);nxt=[]
        for a in range(n):
            v=[y for y in vacant if y<=a]
            if v:nxt.append(q[1:]+(max(v),))
        qrows[q]=nxt
        avail=list(range(n)); w=1
        for y in q:
            j=avail.index(y);d=(avail[j+1] if j+1<len(avail) else n)-y
            w*=d;avail.pop(j)
        mass[cat(q)]=mass.get(cat(q),0)+w
    total=(n-t+1)*(n+1)**(t-1);assert sum(mass.values())==total
    a=dict.fromkeys(cells,CAP);want=[];ext=min if sgn>0 else max
    for h in range(1,H+1):
        D=(n*n*max(a.values())+CAP-1)//CAP
        lit={q:sum(a[cat(k)] for k in nxt) for q,nxt in qrows.items()}
        raw={};odd={}
        for q,nxt in qrows.items():
            k=cat(q);v=sum(lit[z] for z in nxt)
            if k not in raw:raw[k]=v;odd[k]=lit[q]
            else:raw[k]=ext(raw[k],v);odd[k]=ext(odd[k],lit[q])
        def quant(x):return GRID[bisect_right(GRID,x//D)-1] if sgn>0 else GRID[bisect_left(GRID,(x+D-1)//D)]
        b={k:quant(v) for k,v in raw.items()}
        ratios=[F(v,a[k]) for k,v in raw.items()];lo,hi=(min(ratios),max(ratios)) if 2*(h-1)%t==0 else (F(0),F(0))
        want.append((h,D,min(b.values()),max(b.values()),total,sum(a[k]*mass[k] for k in cells),sum(odd[k]*mass[k] for k in cells),lo,hi));a=b
    env={**os.environ,'OMP_NUM_THREADS':'2','CHUNK68':'3','H68':str(H)}
    out=subprocess.check_output([exe,str(n),str(t),str(L),str(sgn)],text=True,stderr=subprocess.DEVNULL,env=env)
    got=[]
    for l in out.splitlines():
        if l.startswith('TWO '):
            x=list(map(int,l.split()[1:]));got.append(tuple(x[:7])+(F(*x[7:9]),F(*x[9:11])))
    assert got==want,(n,t,L,sgn,got,want)
    return len(queues)*H
if __name__=='__main__':
    count=rows=0
    for n in range(3,8):
        for t in range(2,n,2):
            for L in range(n):
                for sgn in (1,-1):
                    rows+=check(sys.argv[1],n,t,L,sgn);count+=1
    print('PASS',count,'signed boards,',rows,'literal full queue iterations')
