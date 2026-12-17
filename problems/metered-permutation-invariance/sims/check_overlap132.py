#!/usr/bin/env python3
"""Exact directed prefix/rate ledger; no claim on incomplete/nonseparated data."""
import re,sys
from fractions import Fraction as F
def parse(path,sgn,t):
    s=open(path).read()
    p=re.search(r"PARAM n=(\d+) t=(\d+) L=(\d+) G=(\d+) sign=(-?\d+) CAP=(\d+) D=(\d+)",s)
    assert p and int(p[1])==18 and int(p[2])==t and int(p[5])==sgn
    cap,D=map(int,(p[6],p[7]))
    prefixes={int(h):int(v) for h,v in re.findall(r"^PREFIX h=(\d+) E=(\d+)$",s,re.M)}
    steps={int(h):(F(int(p),int(q)),int(d)) for h,p,q,d in re.findall(r"^STEP h=(\d+) rate=(\d+)/(\d+) divisor=(\d+)",s,re.M)}
    scale=F(1,cap*cap); out=[]
    for h in range(max(steps,default=-1)+1):
        assert h in steps
        r,d=steps[h]
        assert r>0 and d>0
        if h in prefixes:
            out.append((t+h,scale*prefixes[h],r))
        scale*=F(d,D)
    assert out and out[0][0]==t
    assert out[0][1]==(19-t)*19**(t-1), "initial classical prefix"
    return out
def bounds(a,m,lower):
    vals=[v*r**(m-k) for k,v,r in a if k<=m]
    return (max if lower else min)(vals)
if __name__=="__main__":
    lo=parse(sys.argv[1],1,10);hi=parse(sys.argv[2],-1,11)
    rL=max(x[2] for x in lo);rU=min(x[2] for x in hi)
    print("best lower rate",rL,float(rL),"best upper rate",rU,float(rU))
    # A finite common anchor with a strict count and nondecreasing ratio.
    bridge=None
    for m in range(24,701):
        l=bounds(lo,m,True);u=bounds(hi,m,False)
        if m<=max(lo[-1][0],hi[-1][0]) or m%25==0:print("m",m,"ratio",float(l/u))
        for k,a,r in lo:
            if k>m:continue
            for j,b,s in hi:
                if j<=m and r>=s and a*r**(m-k)>b*s**(m-j):
                    bridge=m;break
            if bridge:break
        if bridge:break
    if bridge:
        gaps=[m for m in range(24,bridge) if bounds(lo,m,True)<=bounds(hi,m,False)]
        print("permanent bridge",bridge,"finite gaps",gaps)
        if not gaps: print("ALL LENGTHS >=24 STRICT; combine established short containment")
    else: print("INCONCLUSIVE: no permanent bridge through m=700 (not a counterexample)")
