#!/usr/bin/env python3
"""Necessary one-path unit profiles from short-cycle site budgets (A35).
This finite word enumeration is a relaxation, not a host existence search.
See mathematical proof for the capacity and colour constraints.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
import json

@lru_cache(None)
def capacities(counts,b,a,s):
    g=4-b
    r=g-counts[0]
    if r not in (0,3):return ()
    if r==3 and a+b>1:return ()
    if len(counts)==1 and (a or r):return ()
    out=[]
    # Every damaged K5 meets the sole path. No remainder 4 can cycle.
    # At a deficient centre no K5-K5 six-cycle; only R-K5 may leave 3.
    for hs in product(range(a+1),repeat=len(counts)-1):
        if sum(hs)!=a:continue
        rem=tuple(5-h-m for h,m in zip(hs,counts[1:]))
        if any(x not in (0,3) for x in rem):continue
        if rem.count(3)!=(r==3):continue
        # All positive labels are actually visited by the path.
        assert all(m>0 for m in counts[1:])
        parity=((r==0)+rem.count(0))%2
        out.append((parity,hs,r,rem.index(3)+1 if r==3 else 0))
    return tuple(out)

def words(n,k,l,r):
    # Canonical first appearance of K5 labels. Anomalies occur only at
    # outward endpoints; ordinary cross goes from R to a K5.
    def dfs(w,cross,counts):
        j=len(w)
        if j==n:
            yield tuple(w),cross,tuple(counts)
            return
        for x in range(min(4,len(counts))+1):
            if w and x==w[-1]:continue
            c=counts[x] if x<len(counts) else 0
            if c >= (4 if x==0 else 5):continue
            cx=cross
            if j>=2:
                h=j-2;y=w[-2]
                src,dst=(y,x) if h<k else (x,y)
                an=(h==0 and l) or (h==n-3 and r)
                if an:
                    if src==dst:continue
                elif src!=dst:
                    if src!=0 or dst==0:continue
                    cx+=1
                    if cx>2:continue
            cc=counts[:]
            if x==len(cc):cc.append(1)
            else:cc[x]+=1
            yield from dfs(w+[x],cx,cc)
    yield from dfs([],0,[0])

@lru_cache(None)
def profiles(s):
    """Records: (parity, word, k, l, r, hs, cl, cr, X, H, rr, red_in, cycleLabel).
    rr = number of red unmatched tags. red_in excludes anomalies/companions
    (for a singleton it counts the unique red tag, not a transport).
    This allows all possible mixed q8 exceptions; separate incidence flags prune them.
    """
    out=defaultdict(set)
    for b in range(s):
        for a in range(s-b):
            for w in [(0,),(1,)]:
                cnt=(1,) if w==(0,) else (0,1)
                for parity,hs,resrem,cyc in capacities(cnt,b,a,s):
                    # If singleton, its two unmatched stubs have opposite colors.
                    out[a,b].add((parity,w,0,0,0,hs,0,0,0,0,1,1,cyc))
    # Every path of a unit site has at most q_good+12 positions by A36.
    for n in range(2,17):
        for k in range(n-1):
            for l,r in product(range(2),repeat=2):
                if (l and k==0) or (r and k==n-2) or (n==2 and (l or r)):continue
                for w,x,counts in words(n,k,l,r):
                    for cl,cr in product(range(2),repeat=2):
                        if (k>0 and not cl) or (k+1<n-1 and not cr):continue
                        H=cl*cr;B=(1-cl)*(1-cr)
                        if H and ((w[k]==0)+(w[k+1]==0)!=1):continue
                        if x+H>2:continue
                        rl=(1-cl) if k==0 else l
                        rr=(1-cr) if k==n-2 else r
                        I=rl+rr-l-r-2*B
                        if I<0:continue
                        for b in range(s):
                            if n>4-b+12:continue
                            for a in range(s-b):
                                if l+r-int(l and r and n==5)>s-1-a-b:continue
                                for parity,hs,resrem,cyc in capacities(counts,b,a,s):
                                    if resrem==3 and x+H:continue
                                    assert n%2==(parity-1-a-b)%2
                                    out[a,b].add((parity,w,k,l,r,hs,cl,cr,x,H,rl+rr,I,cyc))
    return {k:tuple(sorted(v)) for k,v in out.items()}

def main():
    for s in (3,4):
        pp=profiles(s)
        for b in range(s):
            for a in range(s-b):
                rec=pp.get((a,b),())
                print('sites',s,'a,b',a,b,'total',len(rec),'odd',sum(z[0] for z in rec),'even',sum(not z[0] for z in rec))
                for parity in (0,1):
                    rows=[z for z in rec if z[0]==parity]
                    sig=sorted(set((z[8],z[9],z[3]+z[4],z[10],z[11],bool(z[12]),len(z[1]),z[1].count(0)) for z in rows))
                    print('  parity',parity,'signatures',sig)
        assert s!=3 or not any(z[0] for rs in pp.values() for z in rs)
        assert s!=4 or not any(z[0] for (a,b),rs in pp.items() if a+b<2 for z in rs)
        assert not pp.get((0,1),())
if __name__=='__main__':main()
