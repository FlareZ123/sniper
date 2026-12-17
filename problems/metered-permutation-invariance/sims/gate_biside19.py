#!/usr/bin/env python3
"""Exact all-length gate for biside19 logs. Start must be justified independently."""
import argparse
import re
from fractions import Fraction as F

CAP=65520

def parse(path,sign):
    n=t=None; product=1; h=0; direct={}; rates=[]; pending=None
    for line in open(path):
        if line.startswith('n='):
            vals=dict(re.findall(r'(\w+)=(\d+)',line));n=int(vals['n']);t=int(vals['t'])
        elif line.startswith('rate '):
            v={k:int(x) for k,x in (s.split('=') for s in line.split()[1:])}
            assert n is not None and v['h']==h and v['ratio_num']>0 and v['ratio_den']>0
            assert v['divisor']>0 and 0<=v['anchor']<=CAP
            pending=v['divisor']
            if v['anchor']:
                m=t+h;a=F(product*pending*n**(t-1)*v['anchor'],CAP);r=F(v['ratio_num'],v['ratio_den'])
                direct[m]=a;rates.append((m,a,r))
        elif line.startswith('h='):
            v={k:int(x) for k,x in (s.split('=') for s in line.split())}
            assert 0<v['min']<=v['max']<=CAP and v['divisor']>0
            if v['h']==0:
                assert h==0 and product==1 and v['divisor']==1
                continue
            assert n is not None and v['h']==h+1
            d=v['divisor'];assert pending is None or pending==d
            if v['anchor']:
                m=t+h;a=F(product*d*n**(t-1)*v['anchor'],CAP)
                direct[m]=a
            product*=d;h+=1;pending=None
    assert n is not None and direct and rates,(path,h)
    return n,t,direct,rates

def bound(m,direct,rates,sign):
    a=[(direct[m],None)] if m in direct else []
    a.extend((v*r**(m-k),(k,r)) for k,v,r in rates if k<=m)
    if not a:return None
    return (max if sign>0 else min)(a,key=lambda x:x[0])

def check(lo,hi,start,limit):
    n,t,dl,rl=lo;n2,s,du,ru=hi;assert n==n2 and s==t+1 and start>=s+1
    first_gap=None
    for m in range(start,limit+1):
        l=bound(m,dl,rl,1);u=bound(m,du,ru,-1)
        strict=l is not None and u is not None and l[0]>u[0]
        if not strict and first_gap is None:first_gap=m
        if first_gap is not None:continue
        # Any separated permanent pair at this m gives strict separation forever.
        for kl,al,vl in rl:
            if kl>m:continue
            for ku,au,vu in ru:
                if ku>m or vl<vu:continue
                if al*vl**(m-kl)>au*vu**(m-ku):
                    print(f'PASS n={n} t={t}->{s} strict m={start}..infinity, tail starts {m}; lower {vl} (anchor {kl}), upper {vu} (anchor {ku})')
                    return True
    print(f'OPEN n={n} t={t}->{s}, first unseparated m={first_gap}, tested through {limit}; lower max rate {max(r for _,_,r in rl)}, upper min rate {min(r for _,_,r in ru)}')
    return False

def main():
    ap=argparse.ArgumentParser();ap.add_argument('lower');ap.add_argument('upper');ap.add_argument('--start',type=int,required=True);ap.add_argument('--limit',type=int,default=500);ap.add_argument('--require',action='store_true');a=ap.parse_args()
    ok=check(parse(a.lower,1),parse(a.upper,-1),a.start,a.limit)
    if a.require and not ok:raise SystemExit(1)
if __name__=='__main__':main()
