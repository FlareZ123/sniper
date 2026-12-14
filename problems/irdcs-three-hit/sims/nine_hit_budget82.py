#!/usr/bin/env python3
"""Exact reduced-cost cuts at n=2000 for the 1440-grid nine-hit dual."""
from fractions import Fraction as F
import json
from pathlib import Path
D=json.loads(Path(__file__).with_name('direct_nine_dual144082.json').read_text())
N=D['N'];S=D['scale'];w=D['W'];fp=D['F'];w=w+w[-2::-1]
A=fp[:N//9-N//10+1];B=fp[len(A):]
assert N==1440 and S==1000000 and min(fp)>=0
def num_value(vals,j0,a,q):
    j,r=divmod(a,q); z=j-j0
    assert 0<=z<len(vals) and (r==0 or z+1<len(vals)), (j0,a,q)
    return (q-r)*vals[z]+(r*vals[z+1] if r else 0)
def phase(k,a,b,q):
    return 0<=b<=a and b+k*a>=N*q and b+(k-1)*a<=N*q
def excess(k,a,b,q,side):
    num=sum(num_value(w,0,b+j*a,q) for j in range(k))
    p=num_value(A,N//10,a,q) if side=='A' else num_value(B,N//9,a,q)
    return num-p-(S*q if k==9 else 0)
def interval(j,m,k):
    lo=F(N,k+1);hi=F(N,k-1)
    for c,d in [(j,m),(-j-1,-m),(-(k-j),m-N),(k-1-j,N-m)]:
        if c>0:hi=min(hi,F(d,c))
        elif c<0:lo=max(lo,F(d,c))
        elif d<0:return None
    return (lo,hi) if lo<=hi else None

n=2000;r=4;den=2*n*S
wv=[num_value(w,0,N*(2*i-1),2*n) for i in range(1,n+1)]
fv={}
for d in range(1,n+1):
    if 10*d<=n or 3*d>=n: fv[d]=0
    elif 9*d<=n:fv[d]=2*num_value(A,N//10,N*d,n)
    else:fv[d]=2*num_value(B,N//9,N*d,n)
lnum=sum(wv)-sum(fv.values());budget=r*den-lnum
forced=[d for d in fv if fv[d]>budget]
allrows=[];keep=[];minp=[None]*n;mind={}
for d in range(n//10+1,(n-1)//3+1):
    for a in range(1,d+1):
        xs=list(range(a,n+1,d));k=len(xs)
        if not 4<=k<=9:continue
        slack=int(k==9)*den+fv[d]-sum(wv[x-1] for x in xs)
        assert slack>=0
        allrows.append((a,d,k,slack))
        if slack<=budget:
            keep.append((a,d,k,slack))
            mind[d]=min(mind.get(d,slack),slack)
            share=F(slack,k)
            for x in xs:minp[x-1]=share if minp[x-1] is None else min(minp[x-1],share)
assert len(allrows)==144444
print(json.dumps({'n':n,'assumed_max_R9':r,'L':str(F(lnum,den)),'budget':str(F(budget,den)),
'forced_moduli':forced,'all_rows':len(allrows),'retained_rows':len(keep),'discarded_rows':len(allrows)-len(keep),
'row_classes':{str(k):sum(1 for a,d,j,s in keep if j==k) for k in range(4,10)},
'point_slack_lower':str(sum(minp,F(0))/den) if all(x is not None for x in minp) else None,
'forced_modulus_slack_lower':str(F(sum(mind[d] for d in forced),den)),
'points_without_rows':[i+1 for i,v in enumerate(minp) if v is None],
'forced_min_slack':[[d,mind[d]] for d in forced]}))
