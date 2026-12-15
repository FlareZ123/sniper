#!/usr/bin/env python3
"""Literal independent FIFO gate for the two-tag length-25 certificate."""
from collections import defaultdict
from subprocess import check_output
import os,re,sys

def step(q,p,k):
    if q is None:return None
    z=next((x for x in range(p,-1,-1) if x not in q),-1)
    return None if z<0 else (q+(z,))[-k:]

def literal(n,t):
    s=t+1;m=2*t+5;D={((),(),0):1}
    forward=[0]*(m+1);reverse=0
    for j in range(1,m+1):
        E=defaultdict(int)
        for (a,d,k),w in D.items():
            for p in range(n):
                b=step(a,p,t);e=step(d,p,s)
                if b is None and e is None:continue
                kk=j-s if d is not None and e is None else k
                if j==m:
                    if b is not None and e is None:forward[kk]+=w
                    if b is None and e is not None:reverse+=w
                else:E[b,e,kk]+=w
        D=E
    return forward,reverse

def native(n,t,L,k):
    a=check_output([sys.argv[1],str(n),str(t),str(L),str(k)],text=True)
    b=check_output([sys.argv[2],str(n),str(t),str(L),'1'],text=True,env={**os.environ,'OMP_NUM_THREADS':os.environ.get('OMP_NUM_THREADS','3')})
    f={int(x):int(y) for x,y in re.findall(r'^forward k (\d+) (\d+)$',a,re.M)}
    r=int(re.search(r'^reverse25 total (\d+)$',b,re.M)[1]);return f,r

if __name__=='__main__':
    if 'large-only' not in sys.argv:
        for n,t in ((4,2),(5,2),(5,3),(6,2),(6,3),(7,2),(7,3)):
            f,r=literal(n,t)
            for L in range(t,min(n,t+2)+1):
                b,R=native(n,t,L,min(3,t))
                assert all(v<=f[k] for k,v in b.items()),(n,t,L,b,f)
                assert r<=R,(n,t,L,r,R)
                print('literal PASS',n,t,L,'forward',sum(f),'reverse',r,'bounds',sum(b.values()),R,flush=True)
    if 'small-only' not in sys.argv:
        f,r=native(20,10,12,3)
        assert list(f.values())==[402535733875771414723019326728,332058244239098597716765426445,277236681174369799818979561356]
        assert r==885283051462460141103018900320
        assert sum(f.values())-r==126547607826779671155745414209
        print('exact gate PASS',sum(f.values()),r,sum(f.values())-r,flush=True)
