#!/usr/bin/env python3
"""Exact directed geometric-envelope bridge, from gauge78 BOUND records."""
import re,sys
from fractions import Fraction as F
def load(path,upper,t):
    result=[]
    for line in open(path):
        if not line.startswith("BOUND "): continue
        d=dict(re.findall(r"(\w+)=([0-9]+)",line))
        assert int(d["t"])==t and int(d["upper"])==upper
        rate=F(int(d["rate_num"]),int(d["rate_den"]))
        D=10**8
        k=(rate.numerator*D+(rate.denominator-1 if upper else 0))//rate.denominator
        result.append((int(d["m"]),F(int(d["num"]),int(d["den"])),F(k,D)))
    assert result and all(x[2]>0 and x[1]>0 for x in result)
    return result
lo=load(sys.argv[1],0,10);hi=load(sys.argv[2],1,11)
print("best rates",max(x[2] for x in lo),min(x[2] for x in hi),flush=True)
# At common base retain the nondominated pairs (anchor value, rate).
base=max(max(x[0] for x in lo),max(x[0] for x in hi),24)
def frontier(rows,upper):
    candidates=[(v*r**(base-m),r,m) for m,v,r in rows]
    candidates.sort(key=lambda x:x[1],reverse=not upper)
    out=[];best=None
    for v,r,m in candidates:
        if best is None or (v<best if upper else v>best):
            out.append((v,r,m));best=v
    return out
L=frontier(lo,False);U=frontier(hi,True)
tail=None; witness=None
for a,r,ma in L:
    for b,s,mb in U:
        if r<s or (r==s and a<=b):continue
        if a>b:k=0
        else:
            top=1
            while top<=4096 and a*(r/s)**top<=b:top*=2
            if top>4096:continue
            bot=0
            while top-bot>1:
                mid=(top+bot)//2
                if a*(r/s)**mid>b:top=mid
                else:bot=mid
            k=top
        if tail is None or base+k<tail:tail=base+k;witness=(ma,mb,r,s)
print("permanent tail",tail,"witness",witness,flush=True)
end=tail-1 if tail is not None else base
# Use exact rational recurrence, not a floating-point decision.
ll=[];uu=[];gaps=[]
for m in range(10,end+1):
    ll=[(v*r,r) for v,r in ll]+[(v,r) for z,v,r in lo if z==m]
    uu=[(v*r,r) for v,r in uu]+[(v,r) for z,v,r in hi if z==m]
    if m>=24 and (not ll or not uu or max(v for v,r in ll)<=min(v for v,r in uu)):gaps.append(m)
print("checked through",end,"gaps",gaps,flush=True)
if tail is not None and not gaps:print("CERTIFIED all m>=24; m=12..23 by existing containment theorem")
else:print("INCONCLUSIVE; no full comparison claimed")
