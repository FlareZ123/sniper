#!/usr/bin/env python3
"""Exact signed-column orbit enumeration for antipodal difference sets."""
from itertools import permutations, product, combinations_with_replacement
from collections import Counter, defaultdict
from math import gcd
from functools import reduce
import argparse, time

EVEN=((3,1),(2,1,1),(1,1,1,1))
ODD=((2,1),(1,1,1))

def canonical_cols(cols):
    return tuple(sorted(c if next((x for x in c if x),0)>0 else tuple(-x for x in c) for c in cols if any(c)))

def candidates(cols,parts):
    """Append a row; zero columns are interchangeable, as are equal old columns."""
    r=len(cols[0]) if cols else 0
    groups=[]
    for c in cols+((0,)*r,)*4:
        if groups and groups[-1][0]==c:groups[-1]=(c,groups[-1][1]+1)
        else:groups.append((c,1))
    for pat in parts:
        k=len(pat)
        for gi in combinations_with_replacement(range(len(groups)),k):
            c=Counter(gi)
            if any(n>groups[g][1] for g,n in c.items()):continue
            for ww in set(permutations(pat)):
                for ss in product((1,-1),repeat=k):
                    coeff=tuple(w*s for w,s in zip(ww,ss))
                    if any(gi[j]==gi[j+1] and coeff[j]>coeff[j+1] for j in range(k-1)):continue
                    new=[];i=0
                    for g,(col,n) in enumerate(groups):
                        s=c.get(g,0)
                        new.extend(col+(0,) for _ in range(n-s))
                        new.extend(col+(coeff[j],) for j in range(i,i+s))
                        i+=s
                    yield canonical_cols(new)

def images(cols):
    p=len(cols);r=len(cols[0]);pts=[tuple(int(i==j) for j in range(p)) for i in range(p)]
    for a in zip(*cols):
        v=[sum(x*y for x,y in zip(a,z)) for z in zip(*pts)]
        j=next((j for j,x in enumerate(v) if x),None)
        if j is None:return None
        pts=[tuple(v[j]*z[i]-z[j]*v[i] for i in range(len(v)) if i!=j) for z in pts]
        d=reduce(gcd,(x for z in pts for x in z),0)
        if d>1:pts=[tuple(x//d for x in z) for z in pts]
    return pts

def normsign(v):return v if next((x for x in v if x),0)>=0 else tuple(-x for x in v)

def defect(cols,center):
    pts=images(cols)
    if pts is None:return None
    if any(not any(v) for v in pts) or len({normsign(v) for v in pts})!=len(pts):return None
    R=set()
    for i,a in enumerate(pts):
        R.add(normsign(tuple(2*x for x in a)))
        if center:R.add(normsign(a))
        for b in pts[:i]:
            R.add(normsign(tuple(x+y for x,y in zip(a,b))))
            R.add(normsign(tuple(x-y for x,y in zip(a,b))))
    return len(pts)*(len(pts)+center)-len(R)

def run(center,t):
    parts=EVEN+(ODD if center else ())
    prev={()}; allbest={}
    for r in range(1,t+1):
        start=time.monotonic(); new=set();tried=set();best={};wit={};hist=defaultdict(Counter)
        for old in prev:
            for cols in candidates(old,parts):
                if cols in tried:continue
                tried.add(cols)
                d=defect(cols,center)
                if d is None:continue
                new.add(cols);p=len(cols);hist[p][d]+=1
                if d>best.get(p,-1):best[p]=d;wit[p]=cols
        print('center',center,'rank',r,'tried',len(tried),'valid',len(new),'time',time.monotonic()-start,flush=True)
        for p in sorted(best):print('support',p,'best',best[p],'hist',dict(sorted(hist[p].items())),'witness',tuple(zip(*wit[p])),flush=True)
        prev=new;allbest[r]=best
    return allbest

EXPECTED={0:{1:{2:1,3:2,4:3},2:{3:4,4:6,5:7,6:8,7:6,8:6},3:{4:9,5:12,6:14,7:14,8:15,9:11,10:11,11:9,12:9}},1:{1:{2:2,3:3,4:3},2:{3:6,4:8,5:8,6:8,7:6,8:6},3:{4:12,5:14,6:15,7:15,8:15,9:11,10:11,11:9,12:9}}}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--center',type=int,choices=(0,1),default=0);ap.add_argument('--rank',type=int,choices=(1,2,3),default=3);a=ap.parse_args()
    result=run(a.center,a.rank)
    assert result=={r:EXPECTED[a.center][r] for r in range(1,a.rank+1)}
    print('EXACT SUPPORT MAXIMA PASS',flush=True)
