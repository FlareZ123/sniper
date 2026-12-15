"""Exact finite and residue-wise union gate for signed phase-cycle count logs."""
from fractions import Fraction as F
from collections import defaultdict
from functools import lru_cache
import sys, math, re, itertools
def fields(line): return dict(re.findall(r"(\w+)=([^\s]+)",line))
def parse(path):
    dots={}; cycles=[]; modes={}; p=None; scale=cyc=1; h=last=0; finished=False
    for line in open(path):
        x=fields(line)
        if line.startswith("PARAM "):
            assert p is None
            p={k:int(v) for k,v in x.items()}
        elif line.startswith("dot "):
            m=int(x["m"]); v=int(x["value"]); den=int(x["denom"])
            assert int(x["scale"])==scale and p["t"]+h<=m<p["t"]+h+4
            md=int(x.get("mode",0))
            assert m not in dots and v!=0 and den>0
            if "mode" in x: assert p["sign"]*v>0
            else: assert v>0 and den==p["cap"]
            dots[m]=F(abs(v)*scale,den);modes[m]=md
        elif line.startswith("SWITCH "):
            assert int(x["h"])==h and h%p["t"]==0 and int(x["scale"])==scale
        elif line.startswith("h="):
            nh=int(x["h"]); b=int(x["b"]); div=int(x["div"])
            assert nh==h+b and 1<=b<=4 and div>0
            assert 0<abs(int(x["min"]))<=p["cap"] and 0<abs(int(x["max"]))<=p["cap"]
            h=nh;scale*=div;cyc*=div
        elif line.startswith("cycle "):
            assert int(x["h"])==h and h-last==p["t"] and int(x["divprod"])==cyc
            fac=F(x["ratio"])*cyc
            assert fac>0
            cycles.append((h,fac,int(x.get("mode",0))));last=h;cyc=1
        elif line.startswith("COMPLETE "):
            assert h>=int(line.strip().split(">=")[-1]);finished=True
    assert p is not None
    anchors=[(a,f) for a,f,md in cycles if all(m in dots and modes[m]==md for m in range(a,a+p["t"]))]
    print("TRACE",path,"complete",finished,"direct",len(dots),"cycles",len(cycles),"usable",len(anchors))
    if cycles:
        a,f,md=(max if p["sign"]>0 else min)(cycles,key=lambda x:x[1])
        print("BEST_EXACT_RATE_POWER",p["sign"],a,f,"root",float(f)**(1/p["t"]))
    return p,dots,anchors
def val(trace,anchor,m):
    p,d,_=trace;a,f=anchor
    k,j=divmod(m-a,p["t"])
    assert k>=0
    return d[a+j]*f**k
def best(traces,m,sign):
    v=[]
    for tr in traces:
        p,d,c=tr
        if m in d:v.append(d[m])
        v.extend(val(tr,a,m) for a in c if a[0]<=m)
    return (max if sign>0 else min)(v) if v else None
def crossing(c,q):
    # First k>=0 with c*q^k>1; exact, with a conservative bounded guard.
    if c>1:return 0
    if q<=1:return None
    hi=1
    while hi<=16384 and c*q**hi<=1:hi*=2
    if hi>16384:return None
    lo=0
    while lo+1<hi:
        m=(lo+hi)//2
        if c*q**m>1:hi=m
        else:lo=m
    return hi
def cover(pairs):
    k=min((j for c,q in pairs if q>=1 and (j:=crossing(c,q)) is not None),default=None)
    if k is None:return False,None
    if k==0:return True,0
    return any(q<=1 and c*q**(k-1)>1 for c,q in pairs),k
def pair(paths):
    traces=[parse(x) for x in paths]
    assert all(x[0]["n"]==17 and x[0]["t"]==(10 if x[0]["sign"]==1 else 11) for x in traces)
    low=[x for x in traces if x[0]["sign"]>0];up=[x for x in traces if x[0]["sign"]<0]
    assert low and up
    la=[(x,a) for x in low for a in x[2]];ua=[(x,a) for x in up for a in x[2]]
    M=max([24]+[a[0] for x,a in la+ua]);period=110
    finite=[];missing=[]
    for m in range(24,M):
        a,b=best(low,m,1),best(up,m,-1)
        if a is not None and b is not None and a>b:finite.append(a/b)
        else:missing.append(m)
    print("FINITE_MISSING",missing,"minimum",min(finite) if finite else None)
    bad=[];latest=0
    for m in range(M,M+period):
        pairs=[(val(x,a,m)/val(y,b,m),a[1]**11/b[1]**10) for (x,a),(y,b) in itertools.product(la,ua)]
        ok,k=cover(pairs)
        if not ok:bad.append(m)
        elif k is not None:latest=max(latest,k)
    print("RESIDUE_MISSING",bad,"latest_increasing_pair_crossing_periods",latest)
    if not missing and not bad:print("ALL_LENGTH_PASS strict m>=12; equality m<=11 (short containment m<=23)")
    else:print("INCONCLUSIVE no all-length claim")
def selftest():
    assert cover([(F(1,2),F(2)),(F(2),F(1))])==(True,2)
    assert cover([(F(1,2),F(2)),(F(1),F(1))])==(False,2)
    assert cover([(F(3,2),F(1))])==(True,0)
    assert cover([(F(3,2),F(1,2))])==(False,None)
    assert cover([(F(1,2),F(2)),(F(3),F(1,2))])==(True,2)
    print("RESIDUE_UNION_SELFTEST_PASS")
if __name__=="__main__":
    if sys.argv[1]=="selftest":selftest()
    else:pair(sys.argv[1:])
