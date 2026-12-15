#!/usr/bin/env python3
"""Exact finite-to-infinite bridge using ordinary and product-weighted anchors.
The native engine proves each literal row inequality; this arithmetic gate
does not by itself prove the correctness of native coefficient extraction.
"""
import pathlib
import sys
import re
from fractions import Fraction as F
from verify_shifted_transport124 import read, transported, envelope

def augmented(path):
    p,finite,rates=read(path)
    assert p['n']==20 and p['t'] in (10,11)
    assert p['sign']==(1 if p['t']==10 else -1)
    anchors=transported(p,finite,rates)
    seed=None;out=None
    for line in pathlib.Path(path).read_text().splitlines():
        if line.startswith('# ordered-tail states'):
            m=re.fullmatch(r'# ordered-tail states (\d+) hull vertices (\d+) scale (\d+) seed (\d+)',line)
            assert m
            count,vertices,D,seed=map(int,m.groups())
            from math import comb,perm
            G=p['n']-p['L'];t=p['t']
            assert count==sum(comb(t,h)*perm(G,h) for h in range(max(0,t-p['L']),min(t,G)+1))
            assert D==16384 and vertices>0 and seed+t<len(finite)
        if line.startswith('# tail improvement'):
            m=re.fullmatch(r'# tail improvement iter=(\d+) rate=(\d+)/(\d+) min=(\d+) max=(\d+) approx=.*',line)
            assert m and seed is not None
            i,a,b,lo,hi=map(int,m.groups())
            assert 0<lo<=hi<=1<<27 and a>0 and b>0
            rate=F(a,b);f=F(lo,hi) if p['sign']==1 else F(hi,lo)
            anchors.append((seed+p['t'],finite[seed+p['t']]*f,rate,seed,('product',i)))
        if line.startswith('# PRODUCT_OUTER'):
            m=re.fullmatch(r'# PRODUCT_OUTER seed=(\d+) rate=(\d+)/(\d+) approx=.*',line)
            assert m and int(m[1])==seed
            out=F(int(m[2]),int(m[3]))
    return p,finite,anchors,out

def pairratio(a,b,m):
    return a[1]*a[2]**(m-a[0])/(b[1]*b[2]**(m-b[0]))

def gate(lo,hi):
    lp,l,la,lout=lo;up,u,ua,uout=hi
    print('boards',lp,up,flush=True)
    print('best certified lower/upper rates',
          float(max(a[2] for a in la)),float(min(a[2] for a in ua)),flush=True)
    if lout is not None and uout is not None:
        print('exact product-factor optimum outer bounds',lout,uout,flush=True)
        if lout<uout: print('RETIRE: these fixed product seeds cannot separate by any positive ordered-tail factors',flush=True)
    H=max([len(l)-1,len(u)-1]+[a[0] for a in la+ua])
    finite_min=None
    for m in range(24,H+1):
        for a in la:
            for b in ua:
                if max(a[0],b[0])<=m and a[2]>=b[2] and pairratio(a,b,m)>1:
                    print('PASS n20 all lengths; m24..',m-1,'min ratio',finite_min,
                          'permanent from',m,'ratio',pairratio(a,b,m),'anchors',a,b,flush=True)
                    return True
        x=envelope(m,l,la,1);y=envelope(m,u,ua,-1)
        if x is None or y is None or x<=y:
            print('INCONCLUSIVE m',m,'ratio',None if x is None or y is None else float(x/y),flush=True)
            return False
        z=x/y
        if finite_min is None or z<finite_min[0]:finite_min=(z,m)
    # Complete union-of-geometric-pairs criterion after the finite horizon,
    # subject only to a resource guard (never reports false infeasibility).
    first=None
    for a in la:
        for b in ua:
            if a[2]<=b[2]:continue
            base=pairratio(a,b,H)
            rate=a[2]/b[2]
            k=1
            while k<=16384 and base*rate**k<=1:k*=2
            if k>16384:continue
            low=1;high=k
            while low<high:
                mid=(low+high)//2
                if base*rate**mid>1:high=mid
                else:low=mid+1
            if first is None or low<first[0]:first=(low,a,b)
    if first:
        k,a,b=first
        bridge=None
        if k>1:
            bridge=next(((c,d) for c in la for d in ua if c[2]<=d[2] and pairratio(c,d,H+k-1)>1),None)
        if k==1 or bridge:
            print('PASS n20 all lengths; finite through',H,'minimum',finite_min,
                  'bridge',bridge,'permanent from',H+k,'anchors',a,b,flush=True)
            return True
    print('INCONCLUSIVE permanent rate/anchor bridge; finite strict through',H,'min ratio',finite_min,flush=True)
    return False

def main(directory):
    sides={1:[],-1:[]}
    for path in sorted(pathlib.Path(directory).rglob('*.log')):
        try:
            q=augmented(path)
            if q[2]:sides[q[0]['sign']].append(q)
        except (ValueError,AssertionError,KeyError,IndexError) as e:
            print('invalid or incomplete trace',path,repr(e),flush=True)
    success=False
    for lo in sides[1]:
        for hi in sides[-1]:
            success=gate(lo,hi) or success
    return 0 if success else 2
if __name__=='__main__':raise SystemExit(main(sys.argv[1]))
