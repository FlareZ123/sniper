#!/usr/bin/env python3
"""Necessary one-path profiles at a unit site among five unit-deficit sites.

This extends the A35 word relaxation using good-site demand of all short
regular cycles and an explicit charge for missing incoming-row tags. It is
not an enumeration of realizable hosts. See agent54-five-unit-support.md.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
import json

@lru_cache(None)
def capacities(counts, a, b):
    """Visited regular group holes/remainders, all short-cycle demand."""
    cap = 4-b
    rr = cap-counts[0]
    if rr not in (0,3,4):
        return ()
    # A residual 4-orbit would require all four other sites in its regular
    # partner, leaving the residual orbit saturated; opposite residual
    # pairs must conflict, forbidden by the A58 8-cycle second-target law.
    if rr == 4:
        return ()
    if len(counts) == 1 and a:
        return ()
    good_sites = 4-a-b
    ans = []
    for hs in product(range(a+1), repeat=len(counts)-1):
        if sum(hs) != a:
            continue
        rem = tuple(5-h-c for h,c in zip(hs,counts[1:]))
        if any(x not in (0,3,4) for x in rem):
            continue
        if (rem.count(3)+(rr==3))%2 or rem.count(4)%2:
            continue
        if 2*rem.count(3)+4*rem.count(4) > good_sites:
            continue
        parity = len(counts)%2  # one R label, all unvisited K5s pair
        ans.append((parity, hs, rr, rem))
    return tuple(ans)

def words(n,k,l,r):
    """A35 canonical labels; sink after k forward step-two arrows."""
    def dfs(w,cross,counts):
        j=len(w)
        if j==n:
            yield tuple(w),cross,tuple(counts)
            return
        for x in range(min(4,len(counts))+1):
            if w and x==w[-1]:
                continue
            c=counts[x] if x<len(counts) else 0
            if c >= (4 if x==0 else 5):
                continue
            cx=cross
            if j>=2:
                h=j-2
                y=w[-2]
                src,dst=(y,x) if h<k else (x,y)
                an=(h==0 and l) or (h==n-3 and r)
                if an:
                    if src==dst:
                        continue
                elif src!=dst:
                    if src!=0 or dst==0:
                        continue
                    cx+=1
                    if cx>2:
                        continue
            cc=counts[:]
            if x==len(cc):
                cc.append(1)
            else:
                cc[x]+=1
            yield from dfs(w+[x],cx,cc)
    yield from dfs([],0,[0])

AB=tuple((a,b) for a in range(5) for b in range(5-a))

def record(out,w,k,l,r,counts,x,H):
    n=len(w)
    targets=set()
    if l:
        targets.add(2)
    if r:
        targets.add(n-3)
    target_labels={w[j] for j in targets}
    for a,b in AB:
        if n>4-b+12 or len(targets)>4-a-b:
            continue
        for parity,hs,rr,rem in capacities(counts,a,b):
            # One good omitted site per short regular orbit lies on path;
            # another one (3-orbit) or three (4-orbit) lie on the cycle.
            need=len(targets)+sum(
                (1 if v==3 else 3)+(j not in target_labels)
                for j,v in enumerate(rem,1) if v in (3,4))
            if need>4-a-b:
                continue
            # At b=0 a>=1, a residual 3-orbit uses two external slots:
            # two repeat hits on the remaining good R vertex would force
            # four other GOOD sites, beyond the available budget.
            if rr==3 and b==0 and a>=1 and x+H:
                continue
            # Pair components and path length parity are exact.
            assert n%2==(parity-1-a-b)%2
            # Incoming rows with actual tags and external anomalous tags
            # are disjoint. Each anomaly is one unmatched tag.
            zmin=max(0,a+b+l+r-2)
            out[a,b,parity].add((zmin,l+r,w,k,l,r,hs,x,H,rr,rem))

@lru_cache(None)
def profiles():
    out=defaultdict(set)
    for w in ((0,),(1,)):
        record(out,w,0,0,0,(1,) if w==(0,) else (0,1),0,0)
    for n in range(2,17):
        for k in range(n-1):
            for l,r in product(range(2),repeat=2):
                if (l and k==0) or (r and k==n-2) or (n==2 and (l or r)):
                    continue
                for w,x,counts in words(n,k,l,r):
                    for cl,cr in product(range(2),repeat=2):
                        if (k>0 and not cl) or (k+1<n-1 and not cr):
                            continue
                        H=cl*cr
                        if H and ((w[k]==0)+(w[k+1]==0)!=1):
                            continue
                        if x+H>2:
                            continue
                        record(out,w,k,l,r,counts,x,H)
    return dict(out)

def minzero(a,b,parity):
    rs=profiles().get((a,b,parity),())
    return min((r[0] for r in rs),default=None)

def main():
    rows=[]
    for a,b in AB:
        e,o=(profiles().get((a,b,p),()) for p in (0,1))
        row={'a':a,'b':b,'even_profiles':len(e),'odd_profiles':len(o),
             'even_minzero':minzero(a,b,0),'odd_minzero':minzero(a,b,1)}
        rows.append(row)
        print(json.dumps(row,sort_keys=True),flush=True)
    # Main B=0 consequence: every odd one-path site needs a missing
    # incoming-row tag, irrespective of how many directed site arcs exist.
    assert all(minzero(a,0,1) != 0 for a in range(5))
    # No-path case is separately structural, not included in this table.
    print('PASS five-unit one-path relaxation: no odd path with b=0 and zero missing incoming-row tags',flush=True)

if __name__=='__main__':
    main()
