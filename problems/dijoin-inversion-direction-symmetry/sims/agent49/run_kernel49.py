#!/usr/bin/env python3
"""A49 exact integer union bound using A117 inactive-component census.
No sampling. Unresolved radical rank/type and compatible orientation are maximized.
"""
from collections import defaultdict
from functools import lru_cache as cache
from math import ceil
from pathlib import Path
import sys,time,gc,argparse
from tight import *
from exact_cross61 import marked_cross
from marked_inactive117 import distribution,special_distribution
from paired143 import sieve_ratio
from active49 import lowrank_fixed,active_pure_ar,active_core,core_profile,pure_ar,lowrank_ar,rankone_ar,incidence_ar,avoid_iso,witness_ext
from radical143 import avg_graph_at,tight_graph_at
from update143 import restriction
import active49
from factor49 import exact_section
from kernel49 import kernel_range
old_active_core=active49.active_core
@cache(None)
def factor_core(m,b,z,v,e,cp,alt):
    old=old_active_core(m,b,z,v,e,cp,alt)
    return min(old,exact_section(m,v,z,cp,alt)) if b==0 else old
active49.active_core=factor_core

@cache(None)
def cheap_weight(n,d,g,r,exact,lo,hi):
    return max((min(base_graph(n,d,x,g),restriction(n,2*n-d+g-1,lo,min(hi,(d+x)//2))) for x in ([r] if exact else range(max(d%2,r-2),r+1,2)) if lo<=min(hi,(d+x)//2)),default=0)

def coarse_records(N,l,o,cat,C,cross,d,num):
    a0=N//2-C//2
    compat=(o==0 and cat=='se') or (o==2 and cat=='oo')
    if compat:
        r=N-d;exact=d!=N-l
        if r>d:
            if exact or r-2>d:return ()
            r-=2;exact=True
        return ((r,exact,a0,a0+int(cross),0,r,num),)
    r=N-d-rank_even_kernel(o,cat)
    return ((r,True,a0,a0,0,r,num),(r,True,a0+int(cross),a0+int(cross),0,r,num))

@cache(None)
def profile_bound(n,d,r,t,a,s,cap,clo=0,chi=None,diag=False):
    m=(d-r)//2
    if not 0<=s<=min(a,r) or not 0<=a-s<=m:return 0
    if chi is None:chi=r-s
    old=min(avg_graph_at(n,d,r,t,cap,a,a),tight_graph_at(n,d,r,t,cap,a))
    if not old:return 0
    best=0
    for c in range(max(clo,0,r-s-2*m+(a-s)),min(r-s,chi)+1):
        for alt in (True,False):
            if alt and c%2 or not alt and c==0 or diag and alt and c>0:continue
            v=lowrank_fixed(n,d,r,t,a,s,c,alt,cap)
            if v>=old:return old
            best=max(best,v)
    return best

@cache(None)
def profile_lift(n,d,r,g,a,s):
    """For one exact a,s, maximize over c and symmetric type separately per t."""
    m=(d-r)//2
    return sum(profile_bound(n,d,r,t,a,s,2*t-d+g-1) for t in range((d-g+2)//2,min(n,m+r)+1))

@cache(None)
def range_lift(n,d,r,g,lo,hi,slo,shi):
    m=(d-r)//2
    return max((profile_lift(n,d,r,g,a,s) for a in range(max(0,lo),min(hi,m+r)+1) for s in range(max(0,slo,a-m),min(shi,a,r)+1)),default=0)

@cache(None)
def group_weight(n,d,g,r,exact,lo,hi,slo,shi):
    """A142 exact right-nullity extension; maximize compatible polar band."""
    cap=2*n-d+g-1;best=0
    for rr in ([r] if exact else range(max(d%2,r-2),r+1,2)):
        h=min(hi,(d+rr)//2)
        if lo>h:continue
        base=min(base_graph(n,d,rr,g),restriction(n,cap,lo,h))
        if base:
            base=min(base,range_lift(n,d,rr,g,lo,h,slo,shi))
        best=max(best,base)
    return best

def records(N,l,o,cat,C,cross,d,max_l):
    n=N//2;a0=n-C//2
    compat=(o==0 and cat=='se') or (o==2 and cat=='oo')
    if d not in ((N-l,N-l+1) if compat else (N-l+2,)):return ()
    out=[]
    for q in range(3):
        ds=distribution(N,l,o,cat,C,q,'cross' if cross else 'same',max_l)
        if not ds:continue
        sp=special_distribution(N,l,o,cat,C,q,max_l) if cross else ()
        for J,num in enumerate(ds):
            if not num:continue
            S=sp[J] if J<len(sp) else 0
            assert 0<=S<=num
            s=J-q;assert s>=0
            if not compat:
                r=N-d-rank_even_kernel(o,cat)
                if cross:
                    out.extend(((r,True,a0,a0,s,s,num),(r,True,a0+1,a0+1,s,s,num-S),(r,True,a0+1,a0+1,s+1,s+1,S)))
                else:out.append((r,True,a0,a0,s,s,2*num))
            else:
                # Conservative compatible metadata: low rank has one extra
                # odd-total direction, high rank is entirely even-total.
                r=N-d;low=d==N-l
                # If r>d, the r choice is impossible; r-2 still possible.
                # Represent the latter by an exact bin rather than r>d.
                exact=not low
                if r>d:
                    if not low or r-2>d:continue
                    r-=2;exact=True
                if cross:
                    out.extend(((r,exact,a0,a0+1,s,s+int(low),num-S),(r,exact,a0,a0+1,s,s+1+int(low),S)))
                else:out.append((r,exact,a0,a0,s,s+int(low),num))
    return tuple(x for x in out if x[-1])

def bound(n,g,first,last,max_l=32,threshold_factor=200000,detail=True):
    N=2*n;den=good_symmetric(n);B=0;raw=marked_cross(N)
    threshold=den//(threshold_factor*N)
    if last is None:last=N
    for d in range(first,last+1):
        start=time.monotonic();items=[];groups=defaultdict(int)
        for (l,o,cat,C),counts in raw.items():
            compat=(o==0 and cat=='se') or (o==2 and cat=='oo')
            if d not in ((N-l,N-l+1) if compat else (N-l+2,)):continue
            q=sieve_ratio(n,o,C)
            if not q:continue
            for cross in (False,True):
                num=counts[int(cross)]
                if not num:continue
                coarse=coarse_records(N,l,o,cat,C,cross,d,num)
                if not coarse:continue
                estimate=sum(cheap_weight(n,d,g,r,ex,lo,hi)*(v*q.numerator//q.denominator) for r,ex,lo,hi,_,_,v in coarse if 0<=r<=min(d,N-d))
                if l>max_l or estimate<=threshold:
                    rs=coarse
                else:
                    rs=records(N,l,o,cat,C,cross,d,max_l)
                    assert sum(x[-1] for x in rs)==num*(1 if compat else 2),(N,l,o,cat,C,cross,d,rs,num)
                for r,exact,lo,hi,slo,shi,num1 in rs:
                    if not 0<=r<=min(d,N-d):continue
                    cnt=num1*q.numerator//q.denominator
                    if cnt:groups[r,exact,lo,hi,slo,shi]+=cnt
        print('groups',d,len(groups),'sec',time.monotonic()-start,flush=True)
        # Grouping preserves a capacity sum. Cheap bounds and thresholds are
        # upper estimates, never omitted terms.
        for idx,((r,exact,lo,hi,slo,shi),cnt) in enumerate(groups.items()):
            rs=[r] if exact else list(range(max(d%2,r-2),r+1,2))
            v=max((min(base_graph(n,d,x,g),restriction(n,N-d+g-1,lo,min(hi,(d+x)//2))) for x in rs if lo<=min(hi,(d+x)//2)),default=0)
            if cnt*v>threshold:
                v=min(v,max((kernel_range(n,d,x,g,lo,min(hi,(d+x)//2),slo,shi) for x in rs if lo<=min(hi,(d+x)//2)),default=0))
            if cnt*v>threshold and (shi-slo<r or r==0) and d>=2*n-18:
                v=min(v,group_weight(n,d,g,r,exact,lo,hi,slo,shi))
            if cnt*v>threshold and d<2*n-18:
                v=min(v,max((tight_radical_graph(n,d,x,max(0,d-min(hi,(d+x)//2)),g) for x in rs if lo<=min(hi,(d+x)//2)),default=0))
            if v:items.append((v,cnt,r,exact,lo,hi,slo,shi))
            if detail and idx%250==0:print('group',d,idx,'/',len(groups),'sec',time.monotonic()-start,flush=True)
        remaining=census(N,d,'marked');term=0
        for v,c,*_ in sorted(items,key=lambda row:row[0],reverse=True):
            used=min(remaining,c);term+=used*v;remaining-=used
            if not remaining:break
        B+=term
        print('rank',d,'ratio',term/den,'hex',hex(term),'seconds',time.monotonic()-start,'top',[(r,exact,lo,hi,slo,shi,(v*c).bit_length()-den.bit_length()) for v,c,r,exact,lo,hi,slo,shi in sorted(items,key=lambda z:z[0]*z[1],reverse=True)[:5]],flush=True)
        # Free per-rank state when memory is large; persistent core tables
        # are reused across adjacent ranks if possible.
        with open('/proc/self/status') as f:rss=next(int(s.split()[1]) for s in f if s.startswith('VmRSS:'))
        if rss>1400000:
            import active49,section143,radical143,update143,kernel49
            for module in (active49,section143,radical143,update143,kernel49):
                for obj in tuple(vars(module).values()):
                    if hasattr(obj,'cache_clear'):obj.cache_clear()
            for f in (profile_bound,profile_lift,range_lift,group_weight):f.cache_clear()
            gc.collect()
    print('RESULT',n,g,first,last,'ratio',B/den,'success',B<den,'bits',B.bit_length(),den.bit_length(),'numerator',hex(B),'denominator',hex(den),flush=True)
    return B

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--g',type=int,default=1);p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int);p.add_argument('--max-l',type=int,default=32);p.add_argument('--threshold-factor',type=int,default=200000);p.add_argument('--quiet',action='store_true');a=p.parse_args();bound(a.n,a.g,a.first,a.last,a.max_l,a.threshold_factor,not a.quiet)
