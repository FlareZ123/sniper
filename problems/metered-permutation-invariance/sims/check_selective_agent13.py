#!/usr/bin/env python3
"""Exact signed-dot checks and all-residue cycle comparison. No float gates."""
from fractions import Fraction as F
import re,sys,math,itertools
from functools import lru_cache

def fields(line):
    return dict(re.findall(r"(\w+)=([^\s]+)",line))

def parse(path):
    dots={};cycles=[];mode={};params=None;scale=1;h=0;last=0;cycleprod=1
    for line in open(path):
        x=fields(line)
        if line.startswith("PARAM "):
            assert params is None;params={k:int(v) for k,v in x.items()}
        elif line.startswith("SWITCH "):
            assert int(x["h"])==h and int(x["scale"])==scale and h%params["t"]==0
        elif line.startswith("dot "):
            m=int(x["m"]);v=int(x["value"]);d=int(x["denom"]);md=int(x["mode"])
            assert int(x["scale"])==scale and m>=params["t"]+h
            assert params["sign"]*v>0 and d>0 and m not in dots
            want=params["cap"]*(65536*(1024 if m>params["t"]+h else 1) if md else 1)
            assert d==want
            dots[m]=F(abs(v)*scale,d);mode[m]=md
        elif line.startswith("h="):
            nh=int(x["h"]);b=int(x["b"]);div=int(x["div"])
            assert nh==h+b and div>0
            assert 0<params["sign"]*int(x["min"])<=params["cap"]
            assert 0<params["sign"]*int(x["max"])<=params["cap"]
            h=nh;scale*=div;cycleprod*=div
        elif line.startswith("cycle "):
            assert int(x["h"])==h and h-last==params["t"] and int(x["divprod"])==cycleprod
            r=F(x["ratio"])*cycleprod;assert r>0
            cycles.append((h,r,int(x["mode"])))
            last=h;cycleprod=1
    assert params is not None and dots
    t=params["t"]
    # A cycle ending at h anchors its residue classes at m=h,...,h+t-1.
    # Dots inside that cycle must use a single lift mode.
    usable=[(h,r) for h,r,md in cycles
            if all(m in dots and mode[m]==md for m in range(h,h+t))]
    return params,dots,usable

def cycval(dots,t,cycle,m):
    h,r=cycle
    if m<h:return None
    k,j=divmod(m-h,t)
    return dots[h+j]*r**k

def literal_counts(n,t,H):
    @lru_cache(None)
    def step(q):
        out={}
        occ=set(q)
        for p in range(n):
            y=next((x for x in range(p,-1,-1) if x not in occ),None)
            if y is not None:
                z=(q+(y,))[-t:];out[z]=out.get(z,0)+1
        return out
    d={():1};a=[1]
    for _ in range(H):
        e={}
        for q,v in d.items():
            for z,k in step(q).items():e[z]=e.get(z,0)+v*k
        d=e;a.append(sum(d.values()))
    return a

def small(paths):
    total=0
    for path in paths:
        p,d,c=parse(path);a=literal_counts(p["n"],p["t"],max(d)+2*p["t"])
        s=p["sign"];assert p["n"]<=9
        for m,v in d.items():
            assert s*(F(a[m])-v)>=0,(path,m,v,a[m]);total+=1
        for cyc in c:
            for m in range(cyc[0],len(a)):
                v=cycval(d,p["t"],cyc,m)
                assert s*(F(a[m])-v)>=0,(path,m,cyc)
                total+=1
    print("SMALL_LITERAL_SIGNED_DOTS_AND_CYCLES_PASS",total)

def pair(lo,hi):
    pl,dl,cl=parse(lo);pu,du,cu=parse(hi)
    assert pl["n"]==pu["n"]==17 and pl["t"]==10 and pu["t"]==11
    assert pl["sign"]==1 and pu["sign"]==-1
    tl,tu=pl["t"],pu["t"];period=math.lcm(tl,tu)
    def best(ds,t,cs,m,sign):
        v=[cycval(ds,t,c,m) for c in cs if c[0]<=m]
        if m in ds:v.append(ds[m])
        return (max if sign>0 else min)(v) if v else None
    # Short containment covers m<=23, strict from 12.
    if cl:print("BEST_LOWER_CYCLE",max(cl,key=lambda c:c[1]))
    if cu:print("BEST_UPPER_CYCLE",min(cu,key=lambda c:c[1]))
    passed=[];missing=[]
    M=max(min(max(dl),max(du)),24)
    for m in range(24,M+1):
        a,b=best(dl,tl,cl,m,1),best(du,tu,cu,m,-1)
        if a is not None and b is not None and a>b:passed.append(m)
        else:missing.append(m)
    print("FINITE_STRICT",passed,"FINITE_UNRESOLVED",missing)
    failures=[]
    for l,u in itertools.product(cl,cu):
        if l[1]**(period//tl)<=u[1]**(period//tu):continue
        start=max(l[0],u[0],24)
        finite=[]
        for m in range(24,start):
            a,b=best(dl,tl,cl,m,1),best(du,tu,cu,m,-1)
            if a is None or b is None or a<=b:break
            finite.append(a/b)
        else:
            ratios=[cycval(dl,tl,l,m)/cycval(du,tu,u,m) for m in range(start,start+period)]
            if min(ratios)>1:
                print("ALL_LENGTH_PASS","lower_anchor",l[0],"lower_factor",l[1],
                      "upper_anchor",u[0],"upper_factor",u[1],"residue_start",start,
                      "period",period,"min_finite_and_residue_ratio",min(finite+ratios))
                return
            failures.append((l[0],u[0],sum(v<=1 for v in ratios)))
    print("NO_ALL_LENGTH_CERTIFICATE","rate_separated_but_failed_residues",failures)

if __name__=="__main__":
    if sys.argv[1]=="small":small(sys.argv[2:])
    elif sys.argv[1]=="pair":pair(*sys.argv[2:])
    else:raise SystemExit("use small ... or pair lower upper")
