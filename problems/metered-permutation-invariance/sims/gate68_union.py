#!/usr/bin/env python3
"""Exact scalar checker for agent68's directed count certificates.
Trace format: every row stores h,D,dot (or old-prefix magnitude), and any raw rates.
The literal/oracle and complete board scans justify the stored inequalities.
"""
from fractions import Fraction as F
from pathlib import Path
import json,sys
CAP=268402688

def load(p):
    z=json.loads(Path(p).read_text()); assert z['n']==20 and z['cap']==CAP
    direct={1:{},-1:{}}; rays={1:[],-1:[]}
    for tr in z['traces']:
        t=tr['t'];sg=tr['sign']; kind=tr['kind']; ds=tr['divisors']; dots=tr['dots']; rates={a[0]:F(a[1],a[2]) for a in tr['rates']}; assert t in (10,11) and sg==(1 if t==10 else -1)
        assert len(ds)==len(dots); p=1; step=2 if kind=='two' else 1
        assert all((h-1)*step%t==0 for h in rates)
        for h,(d,dot) in enumerate(zip(ds,dots),1):
            assert 0<d<=20**step
            m=t+(h-1)*step
            if kind=='row':vals=[F(int(dot)*p*d*20**(t-1),CAP)]
            elif kind=='two':vals=[F(int(v)*p,CAP) for v in dot]
            else:vals=[F(int(dot)*p,CAP)]
            for i,v in enumerate(vals):
                if v:
                    k=m+i; dct=direct[sg];dct[k]=(max if sg==1 else min)(dct.get(k,v),v)
                    if h in rates:rays[sg].append((k,v,rates[h],step))
            p*=d
    for a in z['products']:
        rays[1].append((10,F(int(a['prefix']),int(a['maximum'])),F(*a['rate']),1))
    return direct,rays

def first_cross(l,u,parity):
    a,b,r,d=l; c,e,s,f=u
    m=max(a,c);m+=((parity-m)%2)
    if (m-a)%d or (m-c)%f:return None
    q=r**(2//d)/s**(2//f)
    if q<=1:return None
    x=b*r**((m-a)//d)/(e*s**((m-c)//f))
    if x>1:return m
    lo=0;hi=1
    while x*q**hi<=1:
        hi*=2
        if hi>100000:return None
    while hi-lo>1:
        mid=(hi+lo)//2
        if x*q**mid>1:hi=mid
        else:lo=mid
    return m+2*hi

def main(path):
    direct,rays=load(path)
    def bound(s,m):
        x=direct[s].get(m); vals=[x] if x is not None else []
        vals.extend(v*r**((m-a)//d) for a,v,r,d in rays[s] if m>=a and (m-a)%d==0)
        return (max if s==1 else min)(vals)
    start=[]
    for parity in (0,1):
        cand=[(m,l[0],u[0]) for l in rays[1] for u in rays[-1] if (m:=first_cross(l,u,parity)) is not None]
        start.append(min(cand) if cand else None)
    print('permanent crossing by parity (length, lower anchor, upper anchor)',start)
    end=max(v[0] for v in start)-1 if all(start) else 120
    # Check finite lengths by exact direct + geometric envelopes. A first gap is not a counterexample.
    gaps=[]; intervals=[]; run=None
    for m in range(12,end+1):
        good=bound(1,m)>bound(-1,m)
        if good and run is None:run=m
        if not good:
            gaps.append(m)
            if run is not None:intervals.append((run,m-1));run=None
    if run is not None:intervals.append((run,end))
    if all(start):
        tail=max(start[0][0]-1,start[1][0]-1)
        # Every m >= tail is covered by its parity's ray.
        assert tail%2!=0 or tail>=start[0][0]; assert tail%2!=1 or tail>=start[1][0]
        print('strict for all m >=',tail)
    print('finite strict intervals:',intervals)
    print('first and last uncovered length:',(gaps[0],gaps[-1]) if gaps else None,'count',len(gaps))
    if gaps:
        for m in sorted(set([gaps[0]-1,gaps[0],gaps[-1],gaps[-1]+1])):
            print('m',m,'floor(1e9 lower/upper)',int(10**9*bound(1,m)/bound(-1,m)))
    else:print('ALL-LENGTH STRICT CERTIFICATE after inherited equality m<=11')
if __name__=='__main__':main(sys.argv[1])
