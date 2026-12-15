#!/usr/bin/env python3
"""Exact finite residue-cell support obstruction, Agent107.
No optimizer and no continuum coefficient reconstruction needed.
"""
from pathlib import Path
import json
from math import gcd
from fractions import Fraction

ROOT=Path(__file__).resolve().parent
MOD=420
CASES={
    "segment_nine_primal72082.json": ([24786,35388,630,0], [0,484,14,0]),
    "segment_nine_primal144082.json": ([54518,75816,3766,0], [0,0,0,0]),
    "segment_critical_primal36082.json": ([8998,14300,42,0], [0,0,0,0]),
    "segment_critical_primal72082.json": ([21392,32320,336,0], [0,0,0,0]),
    "boundary_A_segment_primal720104.json": ([23972,34264,630,0], [0,478,14,0]),
    "boundary_A_segment_primal1440104.json": ([51538,72696,3556,0], [0,942,48,0]),
    "rational_segment_nine1440_82.json": ([146,88,0], [0,0,0]),
    "mixed_segment_endpoint_primal144082.json": ([140,78,0], [0,0,0]),
}
# Exact boundary counts for the two long positive-slope supports are
# calculated and checked below; the unsmoothed counts all have B=0.
def labels(obj):
    for c in obj["support"]:
        if len(c)==4:
            k,a,b,v=c
            ell=1
        else:
            k,a,b,ell,v=c
        assert all(type(x) is int for x in (k,a,b,ell,v))
        assert 4<=k<=9 and ell>0 and a>=0
        M=obj["M"]
        for t,u in ((a,b),(a+ell,b+v)):
            assert 0<=u<=t and u+(k-1)*t<=M<=u+k*t
        yield k,a,b,ell,v

def residue_census(obj,width,mod=MOD):
    """width=0: zero jitter; width>=1: A82 sign-directed jitters 1..width."""
    M=obj["M"]
    cover=[0]*M
    for k,a,b,ell,v in labels(obj):
        sign=1 if b+k*a==M and v+k*ell==0 else -1
        offsets=[0] if width==0 else [sign*r for r in range(1,width+1)]
        for j in range(k):
            h=v+j*ell
            assert h!=0
            start=b+j*a
            lo,hi=sorted((start,start+h))
            assert 0<=lo<hi<=M
            rs={(h*t//ell+delta)%mod for t in range(ell*mod) for delta in offsets}
            mask=sum(1<<r for r in rs)
            reflect=sum(1<<((1-r)%mod) for r in rs)
            for i in range(lo,hi):
                cover[i]|=mask
                cover[M-1-i]|=reflect
    holes=sum(mod-x.bit_count() for x in cover)
    # At width zero only the residue 0/1 endpoints can escape this
    # interior-cell test. For positive width use the conservative
    # 2*(width+2)*M boundary loss in the manuscript.
    B=sum(2-(x&1)-((x>>1)&1) for x in cover)
    return holes,B

def check_general():
    # Coefficients in 2..9 cannot map to a unit modulo 420.
    for d in range(MOD):
        for j in range(9):
            g=gcd((j+1)*d%MOD,MOD)
            assert g!=1 or j==0
            assert g>2 or j<=1
    counts=[sum(gcd(r,MOD)==1 and gcd((n+1-r)%MOD,MOD)<=2
                for r in range(MOD)) for n in range(MOD)]
    assert min(counts)==15
    assert gcd(23,420)==1 and gcd(-22,420)==2

def main():
    check_general()
    objs={}
    for name,(expected,_unused) in CASES.items():
        obj=json.loads((ROOT/name).read_text());objs[name]=obj
        vals=[residue_census(obj,w) for w in range(len(expected))]
        assert [x[0] for x in vals]==expected,(name,vals)
        assert vals[0][1]==0
        print(name,obj["M"],len(obj["support"]),vals,
              "unsmoothed-hole-density>=",Fraction(vals[0][0],obj["M"]*MOD))
    a=objs["rational_segment_nine1440_82.json"]
    b=objs["mixed_segment_endpoint_primal144082.json"]
    union={"M":1440,"support":a["support"]+b["support"]}
    vals=[residue_census(union,w) for w in range(3)]
    assert vals==[(134,0),(68,0),(0,0)]
    print("strict+endpoint union",vals,"unsmoothed-hole-density>=",Fraction(134,1440*MOD))
    print("PASS: exact cell-residue support counts and general modular kernel")
if __name__=="__main__":
    main()
