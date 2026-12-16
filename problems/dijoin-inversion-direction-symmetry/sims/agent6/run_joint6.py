#!/usr/bin/env python3
"""Exact rank-by-rank signed-order union bound, using A117/A49 census
and the new joint right/left kernel-witness cap. All optional refinements
are upper bounds; thresholds do not drop any bins.
Requires the frozen A143 archive and A117 marked_inactive117, paired143.
"""
from collections import defaultdict
from functools import lru_cache as cache
import time,gc,argparse,json
from tight import base_graph, good_symmetric, census, rank_even_kernel, tight_radical_graph
from exact_cross61 import marked_cross
from marked_inactive117 import distribution,special_distribution
from paired143 import sieve_ratio
from update143 import restriction
from joint_fast6 import interval_cap, one_sided, joint_coarse, joint_interval

@cache(None)
def cheap_weight(n,d,g,r,exact,lo,hi):
    return max((interval_cap(n,d,x,g,lo,hi) for x in ([r] if exact else range(max(d%2,r-2),r+1,2))),default=0)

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
                r=N-d;low=d==N-l;exact=not low
                if r>d:
                    if not low or r-2>d:continue
                    r-=2;exact=True
                if cross:
                    out.extend(((r,exact,a0,a0+1,s,s+int(low),num-S),(r,exact,a0,a0+1,s,s+1+int(low),S)))
                else:out.append((r,exact,a0,a0,s,s+int(low),num))
    return tuple(x for x in out if x[-1])

@cache(None)
def one_range(n,d,r,g,lo,hi,slo,shi):
    m=(d-r)//2
    if not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    return max((min(interval_cap(n,d,r,g,a,a),one_sided(n,d,r,g,a,s))
                for a in range(max(lo,0),min(hi,m+r)+1)
                for s in range(max(0,a-m,slo),min(a,r,shi)+1)),default=0)


def improved(n,d,r,g,lo,hi,slo,shi,cut,mode=0,zmax=24):
    """Max of valid per-(a,s) caps. Skip expensive refinement only by
    retaining the prior upper count. The cut is a performance threshold.
    """
    m=(d-r)//2
    if not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    best=0
    for a in range(max(lo,0),min(hi,m+r)+1):
        for s in range(max(0,a-m,slo),min(a,r,shi)+1):
            val=min(interval_cap(n,d,r,g,a,a),one_sided(n,d,r,g,a,s))
            if val<=best:continue
            if val>cut:
                val=min(val,joint_coarse(n,d,r,g,a,s,mode))
            if val>max(cut,best) and a-s<=zmax:
                val=min(val,joint_interval(n,d,r,g,a,s,mode))
            best=max(best,val)
    return best


def bound(n,g,first,last,max_l=48,threshold_factor=5000,detail=True,mode=0,zmax=24,output=None):
    N=2*n;den=good_symmetric(n);B=0;raw=marked_cross(N)
    threshold=max(1,den//(threshold_factor*N));results=[]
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
        # Sort by initial possible contribution, refine meaningful bins first.
        work=sorted(((cheap_weight(n,d,g,r,ex,lo,hi)*cnt,cnt,r,ex,lo,hi,slo,shi)
                     for (r,ex,lo,hi,slo,shi),cnt in groups.items()),reverse=True)
        for idx,(weighted,cnt,r,exact,lo,hi,slo,shi) in enumerate(work):
            rs=[r] if exact else list(range(max(d%2,r-2),r+1,2))
            v=weighted//cnt
            if cnt*v>threshold:
                v=min(v,max((one_range(n,d,x,g,lo,hi,slo,shi) for x in rs),default=0))
            if cnt*v>threshold:
                v=min(v,max((improved(n,d,x,g,lo,hi,slo,shi,threshold//cnt,mode,zmax) for x in rs),default=0))
            if cnt*v>threshold and d<2*n-18:
                v=min(v,max((tight_radical_graph(n,d,x,max(0,d-min(hi,(d+x)//2)),g) for x in rs if lo<=min(hi,(d+x)//2)),default=0))
            if v:items.append((v,cnt,r,exact,lo,hi,slo,shi))
            if detail and idx%100==0:print('group',d,idx,'/',len(groups),'sec',time.monotonic()-start,flush=True)
        remaining=census(N,d,'marked');term=0
        for v,c,*_ in sorted(items,key=lambda row:row[0],reverse=True):
            used=min(remaining,c);term+=used*v;remaining-=used
            if not remaining:break
        B+=term;results.append({'rank':d,'numerator':hex(term)})
        print('rank',d,'ratio',term/den,'hex',hex(term),'seconds',time.monotonic()-start,'top',[(r,exact,lo,hi,slo,shi,(v*c).bit_length()-den.bit_length()) for v,c,r,exact,lo,hi,slo,shi in sorted(items,key=lambda z:z[0]*z[1],reverse=True)[:5]],flush=True)
        if output:
            with open(output,'w') as f:json.dump({'n':n,'g':g,'first':first,'last':d,'threshold_factor':threshold_factor,'max_l':max_l,'mode':mode,'zmax':zmax,'ranks':results,'numerator':hex(B),'denominator':hex(den),'ratio':B/den},f,indent=2)
        with open('/proc/self/status') as f:rss=next(int(s.split()[1]) for s in f if s.startswith('VmRSS:'))
        if rss>1000000:
            import joint_kernel6,joint_fast6,section143,radical143,update143
            for module in (joint_kernel6,joint_fast6,section143,radical143,update143):
                for obj in tuple(vars(module).values()):
                    if hasattr(obj,'cache_clear'):obj.cache_clear()
            for f in (cheap_weight,one_range):f.cache_clear()
            gc.collect()
    print('RESULT',n,g,first,last,'ratio',B/den,'success',B<den,'bits',B.bit_length(),den.bit_length(),'numerator',hex(B),'denominator',hex(den),flush=True)
    return B

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--g',type=int,default=2);p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int);p.add_argument('--max-l',type=int,default=48);p.add_argument('--threshold-factor',type=int,default=5000);p.add_argument('--quiet',action='store_true');p.add_argument('--mode',type=int,default=0,choices=[0,1]);p.add_argument('--zmax',type=int,default=24);p.add_argument('--output');a=p.parse_args();bound(a.n,a.g,a.first,a.last,a.max_l,a.threshold_factor,not a.quiet,a.mode,a.zmax,a.output)
