#!/usr/bin/env python3
"""Exact transported full-only anchors on the 65535-level shifted signed grid.
Read the same scalar traces as verify_shifted_adjacent_agent124.py. A later
raw-rate witness needs no new t-step prefix: transport earlier prefix bounds
through the monotone iteration using the exact uniform grid distortion bound.
"""
from fractions import Fraction as F
import argparse,re
from verify_shifted_adjacent_agent124 import CAP,PAT,on_grid,census as spatial_census
from chronocensus124 import census as chrono_census
Q=13107

def read(path,limit=None):
    lines=open(path,encoding='utf-8').read().splitlines();p={k:int(v) for k,v in re.findall(r'(\w+)=(-?\d+)',lines[0])}
    n,t,L,K,O,sgn=(p[k] for k in ('n','t','L','K','old','sign'))
    B,QLOW=p.get('B',0),p.get('QLOW',0)
    assert p['count']==1 and p['cap']==CAP and sgn in (-1,1)
    assert 1<=t<n and 1<=L<=n and 0<=QLOW<=B<=L and 0<=K<=t and 0<=O<=t
    if 'CHRONO' in p:
        C=p['CHRONO'];assert 0<=C<=t;counts=chrono_census(n,t,L,K,O,B,QLOW,C)
    else:counts=spatial_census(n,t,L,K,O,B,QLOW)
    assert counts==(p['full'],p['total']),p
    rows=[]
    for line in lines[1:]:
        if line.startswith('#') or not line:continue
        m=PAT.fullmatch(line);cols=m.groups() if m else line.split();assert len(cols)==7,line
        h,d,mn,mx,e,a,b=map(int,cols);assert h==len(rows)
        if limit is not None and h>limit:break
        assert -CAP<=mn<=e<=mx<=CAP and sgn*mn>0 and sgn*mx>0 and all(map(on_grid,(mn,mx,e)))
        assert b>0 and a>=0
        if h==0:assert (d,mn,mx,e,a,b)==(0,sgn*CAP,sgn*CAP,sgn*CAP,0,1)
        else:
            _,_,lo,hi,_,_,_=rows[-1];assert d==max(1,(n*max(abs(lo),abs(hi))+CAP-1)//CAP)
            if a:assert F(a,b)<=n*F(max(abs(lo),abs(hi)),min(abs(lo),abs(hi)))
        rows.append((h,d,mn,mx,e,a,b))
    P=1;finite=[]
    for h,d,mn,mx,e,a,b in rows:
        if h:P*=d
        finite.append(F(sgn*e*P,CAP))
    rates={h-1:F(a,b) for h,d,mn,mx,e,a,b in rows if h>0 and a>0}
    return p,finite,rates

def transported(p,finite,rates):
    t,sgn=p['t'],p['sign'];c=F(Q,Q+1) if sgn==1 else F(Q+1,Q)
    bounds={}
    for h,r in sorted(rates.items()):
        choices=[]
        if h+t<len(finite):choices.append((finite[h+t],(h,)))
        for a,(bound,chain) in bounds.items():
            assert a<h
            choices.append((bound*(c*rates[a])**(h-a),chain+(h,)))
        if choices:bounds[h]=(max if sgn==1 else min)(choices,key=lambda x:x[0])
    return [(h+t,b,rates[h],h,chain) for h,(b,chain) in bounds.items()]

def envelope(m,finite,anchors,sign):
    candidates=[]
    if m<len(finite):candidates.append(finite[m])
    candidates.extend(v*r**(m-a) for a,v,r,h,chain in anchors if a<=m)
    return (max if sign==1 else min)(candidates) if candidates else None

def main():
    ap=argparse.ArgumentParser();ap.add_argument('lower');ap.add_argument('upper');ap.add_argument('--lower-limit',type=int);ap.add_argument('--upper-limit',type=int);ap.add_argument('--lower-seed',type=int);ap.add_argument('--upper-seed',type=int);ap.add_argument('--max-m',type=int);args=ap.parse_args()
    lp,l,lr=read(args.lower,args.lower_limit);up,u,ur=read(args.upper,args.upper_limit)
    n,t,s=lp['n'],lp['t'],up['t'];assert up['n']==n and lp['sign']==1 and up['sign']==-1 and s==t+1 and n>s
    la=transported(lp,l,lr);ua=transported(up,u,ur);assert la and ua,'no direct anchor available for transport'
    ltail=[x for x in la if args.lower_seed is None or x[3]==args.lower_seed];utail=[x for x in ua if args.upper_seed is None or x[3]==args.upper_seed]
    assert ltail and utail
    start=t+s+3;H=args.max_m if args.max_m is not None else max(max(a[0] for a in la),max(a[0] for a in ua),len(l)-1,len(u)-1)
    minimum=None
    print('observed horizons:',len(l)-1,len(u)-1,'; max admissible lower/min upper rates:',max(x[2] for x in la),min(x[2] for x in ua))
    for m in range(start,H+1):
        pairs=[(a[1]*a[2]**(m-a[0])/(b[1]*b[2]**(m-b[0])),a,b) for a in ltail for b in utail if a[0]<=m and b[0]<=m and a[2]>=b[2]]
        if pairs:
            ratio,a,b=max(pairs,key=lambda x:x[0])
            if ratio>1:
                print(f'PASS n={n}, {t}->{s}; equal m<= {t+1}, strict m={t+2}..{start-1} by A34')
                print(f'finite {start}..{m-1}:',minimum,'; permanent from',m,':',ratio)
                print('lower seed/anchor/rate:',a[3],a[0],a[2],'; chain:',a[4])
                print('upper seed/anchor/rate:',b[3],b[0],b[2],'; chain:',b[4])
                return 0
        lo=envelope(m,l,la,1);hi=envelope(m,u,ua,-1)
        if lo is None or hi is None or lo<=hi:
            print('INCONCLUSIVE finite envelope at',m,':',None if lo is None or hi is None else lo/hi);return 2
        r=lo/hi
        if minimum is None or r<minimum[0]:minimum=(r,m)
    print('INCONCLUSIVE no separated permanent pair through',H);return 2

if __name__=='__main__':raise SystemExit(main())
