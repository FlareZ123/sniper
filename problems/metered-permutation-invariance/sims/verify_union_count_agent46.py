#!/usr/bin/env python3
"""Union exact finite and permanent count bounds from ordinary or full-only prefix logs."""
from fractions import Fraction as F
import argparse,re

def read(path):
    ls=open(path).read().splitlines();kv=dict(re.findall(r"(\w+)=(-?\d+)",ls[0]))
    n,t,sign,cap=(int(kv[k]) for k in ("n","t","sign","cap"))
    assert n==19 and t in (10,11) and sign==(1 if t==10 else -1) and cap>0
    P=1;products={};finite={};rates=[]
    for line in ls[1:]:
        a=line.split()
        if not a:continue
        if a[0]=='h':
            h=int(a[1]);assert h==len(products) and a[2]=='div'
            d=int(a[3]);assert (d==0 if h==0 else d>0);P*=max(1,d);products[h]=P
            assert a[4]=='min' and a[6]=='max'
            mn,mx=int(a[5]),int(a[7]);assert -cap<=mn<=mx<=cap and (mn>0 if sign>0 else mx<0)
            r=F(a[a.index("rate")+1])
            if r>0:
                assert h>0
                rates.append((h-1+t,r))
            if "empty" in a:
                z=sign*int(a[a.index("empty")+1]);assert z>0
                finite[h]=F(z*P,cap)
        elif a[0]=='prefix':
            assert a[1]=='h' and a[3]=='length' and a[5]=='signed'
            h,m,z=int(a[2]),int(a[4]),sign*int(a[6])
            assert m==h+t and h in products and z>0 and m not in finite
            finite[m]=F(z*products[h],cap)
    tails=[(m,r,finite[m]) for m,r in rates if m in finite]
    return t,finite,tails

def main():
    p=argparse.ArgumentParser();p.add_argument('logs',nargs='+');a=p.parse_args()
    sides={10:[],11:[]}
    for path in a.logs:
        t,f,r=read(path);sides[t].append((f,r))
    assert all(sides.values())
    def vals(t,m):
        out=[]
        for f,r in sides[t]:
            if m in f:out.append(f[m])
            out.extend(b*q**(m-k) for k,q,b in r if m>=k)
        return out
    def env(t,m):
        v=vals(t,m)
        return (max(v) if t==10 else min(v)) if v else None
    allrates={t:[r for _,rs in sides[t] for r in rs] for t in (10,11)}
    if all(allrates.values()):
        print('best rate',max(r for _,r,_ in allrates[10]),min(r for _,r,_ in allrates[11]))
    hmax=max(m for side in sides.values() for f,_ in side for m in f)
    bad=[];ratios=[]
    for m in range(24,hmax+1):
        l,u=env(10,m),env(11,m)
        if l is None or u is None or l<=u:bad.append(m)
        else:ratios.append((l/u,m))
    print('finite strict',len(ratios),'first missing or overlapping',bad[:20], 'through', (bad[0]-1 if bad else hmax))
    if ratios:
        print('weakest separated ratio',min(ratios))
    if bad:return
    for m1,r1,b1 in allrates[10]:
        for m2,r2,b2 in allrates[11]:
            m=max(m1,m2,hmax)
            if r1>=r2 and b1*r1**(m-m1)>b2*r2**(m-m2):
                print('ALL LENGTHS >=24 CERTIFIED',m,'rates',r1,r2,'anchors',m1,m2)
                return
    print('NO PERMANENT SEPARATION; no counterexample claimed')
if __name__=='__main__':main()
