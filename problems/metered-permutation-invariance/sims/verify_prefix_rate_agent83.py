#!/usr/bin/env python3
"""Exact envelope combination for ordinary, layerwise, and full-only prefix logs.
The native projected-row and prefix-mass theorems are hypotheses. No float
or root approximation participates in any inequality or closure decision.
"""
from fractions import Fraction as Q
from pathlib import Path
import argparse
import re

DIRECT=re.compile(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+)(?: approx .*|$)")
PREFIX=re.compile(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) prefix_lo (-?\d+) prefix_hi (-?\d+) rate (\d+)/(\d+)(?: approx .*|$)")

def read(path,n,t,sgn):
    lines=Path(path).read_text().splitlines()
    head=next(s for s in lines if s.startswith("n="))
    cfg=dict(re.findall(r"(\w+)=([^ ]+)",head))
    assert tuple(int(cfg[k]) for k in ("n","t","sign","count"))==(n,t,sgn,1)
    C=int(cfg["cap"]);F=int(cfg["full"])
    assert C>0 and F>0
    dots={};rates=[]
    if cfg.get("layerwise")=="1":
        A,D=int(cfg["A"]),int(cfg["D"]);S=[1]*(t+1)
        rows=[tuple(map(int,l.split())) for l in lines if l and l[0].isdigit()]
        delayed=[]
        for i,row in enumerate(rows):
            assert len(row)==t+12
            h,mn,mx,z,*rest=row
            assert h==i and -C<=mn<=z<=mx<=C and mn*sgn>0 and mx*sgn>0
            ds=rest[:t+1];sl,rn,rd,peak,keep,hidden,full=rest[t+1:]
            if h:
                assert all(d>0 for d in ds) and ds[t-1]==ds[t] and full==F
                S=[ds[p]*S[min(p+1,t)] for p in range(t+1)]
            else:assert ds==[0]*(t+1) and mn==mx==z==C*sgn
            assert 0<=keep<=hidden<=full and peak>=keep
            dots[h]=Q(sgn*z*S[0],C)
            if h>=24:
                assert rn>0 and rd>0
                rate=Q(rn,rd);assert (sl>=0)==(sgn*(rate-Q(A,D))>=0)
                delayed.append((h-1+t,rate))
        rates=[(a,dots[a],r,str(path)) for a,r in delayed if a in dots]
    else:
        prefix=cfg.get("prefix_full_only")=="1"
        mass=(n-t+1)*(n+1)**(t-1) if prefix else 1
        if prefix:
            mm=next(s for s in lines if s.startswith("# classical_prefix "))
            mcfg=dict(re.findall(r"(\w+)=(\d+)",mm))
            assert int(mcfg["total"])==mass==int(mcfg["base"])+int(mcfg["residual"])
        prod=1;shift=t if prefix else 0
        for line in lines:
            if not line.startswith("h "):continue
            match=(PREFIX if prefix else DIRECT).fullmatch(line);assert match,line
            v=tuple(map(int,match.groups()))
            h,d,mn,mx=v[:4];lo,hi,rn,rd=v[4:] if prefix else (v[4],v[4],v[5],v[6])
            assert h==len(dots) and -C<=mn<=mx<=C and mn*sgn>0 and mx*sgn>0
            assert mn*mass<=lo<=hi<=mx*mass and rd>0
            if h:
                assert d>0;prod*=d
                if rn:
                    assert rn>0
                    a=h-1+shift;rates.append((a,dots[a],Q(rn,rd),str(path)))
            else:assert (d,mn,mx,lo,hi,rn,rd)==(0,sgn*C,sgn*C,sgn*C*mass,sgn*C*mass,0,1)
            dots[h+shift]=Q(sgn*lo*prod,C)
    assert dots and all(x>0 for x in dots.values())
    return dots,rates

def combine(n,t,lower,upper,limit):
    lo=[read(p,n,t,1) for p in lower];hi=[read(p,n,t+1,-1) for p in upper]
    lr=[r for _,rr in lo for r in rr];ur=[r for _,rr in hi for r in rr]
    print("best lower",max(((r,a,p) for a,_,r,p in lr),default=None))
    print("best upper",min(((r,a,p) for a,_,r,p in ur),default=None))
    def envelopes(traces,m):
        for dots,rates in traces:
            if m in dots:yield dots[m]
            for a,x,r,_ in rates:
                if a<=m:yield x*r**(m-a)
    ratios=[];gaps=[];eventual=None
    for m in range(t+2,limit+1):
        a,b=max(envelopes(lo,m),default=None),min(envelopes(hi,m),default=None)
        if a is None or b is None or a<=b:gaps.append(m)
        else:ratios.append((a/b,m))
        la=[(x*r**(m-a),a,r,p) for a,x,r,p in lr if a<=m]
        ua=[(x*r**(m-a),a,r,p) for a,x,r,p in ur if a<=m]
        cert=next(((aa,bb) for aa in la for bb in ua if aa[2]>=bb[2] and aa[0]>bb[0]),None)
        if cert:
            eventual=(m,cert);break
    print("strict finite lengths:",[m for _,m in ratios])
    print("unseparated lengths:",gaps)
    if ratios:
        x,m=min(ratios);print("weakest strict finite length",m,"ratio >=",int(x*10**6),"/1000000")
    if eventual:
        m,(aa,bb)=eventual
        print("PERMANENT from",m,"lower anchor/rate/source",aa[1:],"upper anchor/rate/source",bb[1:])
        print("initial permanent ratio >=",int(aa[0]/bb[0]*10**6),"/1000000")
    if eventual and not gaps:
        print(f"ALL_LENGTH_PASS n={n}, meters {t}->{t+1}, equality iff m<={t+1}")
        return True
    print("PARTIAL: no complete all-length certificate; no counterexample implied.")
    return False

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("n",type=int);p.add_argument("t",type=int)
    p.add_argument("--lower",nargs="+",required=True);p.add_argument("--upper",nargs="+",required=True)
    p.add_argument("--limit",type=int,default=300);p.add_argument("--allow-partial",action="store_true")
    a=p.parse_args()
    ok=combine(a.n,a.t,a.lower,a.upper,a.limit)
    raise SystemExit(0 if ok or a.allow_partial else 2)
