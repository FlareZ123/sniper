#!/usr/bin/env python3
"""Rooted all-forced certificate model, splitting only the common-core color."""
import argparse, json, runpy
from pathlib import Path
base=runpy.run_path(str(Path(__file__).with_name('golden-one-exception-agent79.py')))
C,grid,binprod,power,Model=(base[k] for k in ('C','grid','binprod','power','Model'))

def make(q,z1,dB,forced=True,other=None):
    n=q-1;b=q+1;c=11-b;z=11-q
    sizes=(dB,b-dB,1,c,z-z1,z1);m=Model(); X={};Y={};states=list(grid(sizes))
    def goodQ(d,t):
        bp,bm,e,cc,z0,z1=t;B=bp+bm
        if d==0:return True
        if d+B+e+cc>12-int(forced):return False
        if B>dB:return False
        if z0 and (d+B+1>12 or d==q):return False
        if z1 and (d+B+e+1>12 or d==q):return False
        return True
    for h in range(2):
      for a in range(n+1):
        def good(t):
            if h==0 and a==0:return t==sizes
            if h and t[1]:return False
            if h and other is not None and any(t[i+2]>other[i] for i in range(4)):return False
            if h and a==0:
                if t[0]!=dB:return False
                if other is not None and t[2:]!=other:return False
            return goodQ(a+h,t)
        X[h,a]=m.group([t for t in states if good(t)],C(n,a))
    # All subsets with at most one mark: a sound weakening.
    ystates=[s for s in states if s[4]+s[5]<=1]
    for s in ystates:
        def good(d,h):
            if not any(s):return (d,h)==(n,1)
            if s[1] and h:return False
            if s[0] and not any(s[1:]) and not h:return False
            if other is not None and h and any(s[i+2]>other[i] for i in range(4)):return False
            D=d+h;bp,bm,e,cc,z0,z1=s;B=bp+bm
            if not z0+z1 and D and D+B+e+cc>12-int(forced):return False
            if z0+z1 and D==q:return False
            if z0 and D+B+1>12:return False
            if z1 and D+B+e+1>12:return False
            return True
        Y[s]=m.group([(d,h) for d in range(n+1) for h in range(2) if good(d,h)],binprod(sizes,s))
    co={}
    for (h,a),da in X.items():
        for (bp,bm,e,cc,z0,z1),i in da.items():
            B=bp+bm
            co[i]=[u+z0*v+z1*w for u,v,w in zip(power(a+h,B+e+cc),power(a+h+1,B),power(a+h+1,B+e))]
    for j in range(4):m.row({i:v[j] for i,v in co.items()},eq=True)
    for s in ystates:
      for (h,a),da in X.items():
        if a==0 and h==0:continue
        row={i:binprod(t,s) for t,i in da.items() if all(x>=y for x,y in zip(t,s))}
        row.update({i:-C(d,a) for (d,j),i in Y[s].items() if d>=a and j>=h})
        m.row(row,eq=True)
    for a in range(n+1):
        for k in range(dB+1):
            row={i:1 for t,i in X[0,a].items() if t[0]==k}
            row.update({i:-1 for t,i in X[1,a].items() if t[0]==k})
            m.row(row,eq=True)
        for s in ystates:
            if not any(s) or sum(s)>4:continue
            row={i:-1 for t,i in X[0,a].items() if all(x>=y for x,y in zip(t,s))}
            row.update({i:1 for t,i in X[1,a].items() if all(x>=y for x,y in zip(t,s))})
            m.row(row)
    for h in range(2):
      for a in range(1,n):
        for s in ystates:
            if not any(s) or sum(s)>4:continue
            row={i:-C(n,a+1) for t,i in X[h,a].items() if all(x>=y for x,y in zip(t,s))}
            row.update({i:C(n,a) for t,i in X[h,a+1].items() if all(x>=y for x,y in zip(t,s))})
            m.row(row)
    for s in ystates:
      for j,N in enumerate(sizes):
        if s[j]==N:continue
        t=s[:j]+(s[j]+1,)+s[j+1:]
        if t not in Y:continue
        for d0 in range(1,4):
          for h0 in (0,1):
            row={i:-(N-s[j]) for (d,h),i in Y[s].items() if d>=d0 and h>=h0}
            row.update({i:s[j]+1 for (d,h),i in Y[t].items() if d>=d0 and h>=h0})
            m.row(row)
    return m

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('q',type=int,choices=[7,8])
    p.add_argument('z1',type=int)
    p.add_argument('dB',type=int)
    p.add_argument('--certificate',default='certificate.json')
    p.add_argument('--verify',action='store_true')
    a=p.parse_args()
    m=make(a.q,a.z1,a.dB)
    if a.verify:
        with open(a.certificate) as f:cert=json.load(f)
    else:
        cert=m.solve()
        if cert is None:raise SystemExit('No strict integer certificate found; not an exclusion.')
        with open(a.certificate,'w') as f:json.dump(cert,f,separators=(',',':'))
    print('EXACT ROOT CERTIFICATE VERIFIED:',a.q,a.z1,a.dB,m.replay(cert),flush=True)
