#!/usr/bin/env python3
"""Integer union bound with exact incompatible-oo radical-rank strata."""
import sys,pathlib,argparse,time
root=pathlib.Path(__file__).resolve().parent
sys.path[:0]=[str(root/'base'),str(root/'rank_refinement'),str(root/'analytic'),str(root)]
import run_common117 as inherited
from radical_metadata117 import records
from exact_cross61 import marked_cross
from common_edges117 import common_mean_ratio
from tight import good_symmetric,base_graph,census
import common_bounds117 as common
import constrained_rankone117 as constrained
import hyperplane_zero117 as hyper
import diagonal_radical_bounds117 as diagonal
from null_hyperplane_bridge117 import clear_caches
import nilpotent117
from functools import lru_cache

@lru_cache(None)
def diagonal_at_light(n,d,r,t,cap,lo,hi,slo,shi,clo=0,chi=None):
    # Each small_diagonal entry is itself a proved upper bound. Generic
    # bounds are subsequently applied to significant whole cells. Avoid
    # paying their unrestricted rank searches for tiny diagonal strata.
    if cap <= 4:
        return diagonal.small_diagonal(n,d,r,t,cap,lo,hi,slo,shi,clo,chi)
    return min(diagonal.rad.avg_graph_at(n,d,r,t,cap,lo,hi),
               diagonal.rad.tight_graph_at(n,d,r,t,cap,hi))
diagonal.diagonal_at = diagonal_at_light

def bound(n,g,first,last,threshold_factor=2000000,max_l=32,bridge_cap=4,coarse_threshold=False):
    N=2*n;den=good_symmetric(n);B=0
    if last is None:last=N
    common.USE_HYPERPLANES=True;constrained.null_alt_ar=hyper.alt_fixed_ar
    raw=marked_cross(N);threshold=den//(threshold_factor*N)
    for d in range(first,last+1):
        start=time.monotonic();items=[]
        for (l,o,cat,C),counts in raw.items():
            compatible=(o==0 and cat=='se') or (o==2 and cat=='oo')
            if d not in ((N-l,N-l+1) if compatible else (N-l+2,)):continue
            ratio=common_mean_ratio(n,l,o,C)
            if not ratio:continue
            for cross in (False,True):
                if not counts[int(cross)]:continue
                if coarse_threshold and l<=max_l:
                    cheap=[];a0=n-C//2
                    for dd,rr,exact,al,ah,mult,low in inherited.variants(N,l,o,cat,cross):
                        if dd!=d:continue
                        cnt=(counts[int(cross)]*ratio.numerator//ratio.denominator)*mult
                        v=max((base_graph(n,d,x,g) for x in ([rr] if exact else range(max(d%2,rr-2),rr+1,2))),default=0)
                        cheap.append((v,cnt,l,o,cat,C,a0+al,a0+ah,rr,-1,0,None))
                    if all(row[0]*row[1]<=threshold for row in cheap):
                        items.extend(row for row in cheap if row[0] and row[1]);continue
                if l>max_l:
                    a0=n-C//2
                    for dd,r,exact,al,ah,mult,low in inherited.variants(N,l,o,cat,cross):
                        if dd!=d:continue
                        cnt=(counts[int(cross)]*ratio.numerator//ratio.denominator)*mult
                        lo=a0+al;hi=a0+ah
                        v=max((base_graph(n,d,x,g) for x in ([r] if exact else range(max(d%2,r-2),r+1,2))),default=0)
                        if cnt*v>threshold:v=min(v,inherited.weight(n,d,r,exact,g,lo,hi,0,r,False))
                        if cnt and v:items.append((v,cnt,l,o,cat,C,lo,hi,r,-1,0,None))
                    continue
                rs=records(N,l,o,cat,C,cross,d,max_l)
                expected=counts[int(cross)]*(1 if compatible else 2)
                assert sum(row[5] for row in rs)==expected,(N,l,o,cat,C,cross,d,'total')
                grouped={}
                for a,r,s,clo,chi,num,j,q in rs:
                    if not 0<=r<=min(d,N-d) or (d-r)%2:continue
                    if not 0<=s<=min(a,r) or not 0<=a-s<=(d-r)//2:continue
                    if clo>r-s:continue
                    cnt=num*ratio.numerator//ratio.denominator
                    if cnt:
                        key=(a,r,s,clo,chi)
                        grouped[key]=grouped.get(key,0)+cnt
                for (a,r,s,clo,chi),cnt in grouped.items():
                    v=base_graph(n,d,r,g)
                    # The exact diagonal metadata usually supplies the
                    # strongest inexpensive bound. Apply it first so a
                    # negligible cell does not trigger optional generic
                    # searches. Every skipped search only tightens v.
                    if cat=='oo' and o>=4 and cnt*v>threshold:
                        v=min(v,diagonal.lift_diagonal(n,d,r,g,a,a,s,s,clo,chi))
                    if cnt*v>threshold:
                        v=min(v,inherited.weight(n,d,r,True,g,a,a,s,s,True))
                    if bridge_cap>=2 and cnt*v>threshold:
                        v=min(v,inherited.weight(n,d,r,True,g,a,a,s,s,True,bridge_cap))
                    if v:items.append((v,cnt,l,o,cat,C,a,a,r,s,clo,chi))
        remaining=census(N,d,'marked');term=0
        for v,c,*_ in sorted(items,key=lambda row:row[0],reverse=True):
            used=min(remaining,c);term+=used*v;remaining-=used
            if not remaining:break
        B+=term
        print('rank',d,'ratio',term/den,'hex',hex(term),'seconds',time.monotonic()-start,
              'top',[(l,o,cat,C,a,r,s,clo,chi,(v*c).bit_length()-den.bit_length())
                     for v,c,l,o,cat,C,a,_,r,s,clo,chi in sorted(items,key=lambda z:z[0]*z[1],reverse=True)[:5]],flush=True)
        nilpotent117.dist.cache_clear()
        inherited.clear_rank();inherited.weight.cache_clear();common.clear()
        constrained.constrained_fixed.cache_clear();clear_caches();diagonal.clear_caches()
        for f in tuple(vars(hyper).values()):
            if callable(f) and hasattr(f,'cache_clear'):f.cache_clear()
    print('RESULT',n,g,first,last,'ratio',B/den,'success',B<den,'bits',B.bit_length(),den.bit_length(),
          'numerator',hex(B),'denominator',hex(den),flush=True)
    return B

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--g',type=int,default=2)
    p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int)
    p.add_argument('--threshold-factor',type=int,default=2000000);p.add_argument('--max-l',type=int,default=32)
    p.add_argument('--bridge-cap',type=int,default=4)
    p.add_argument('--coarse-threshold',action='store_true')
    a=p.parse_args();bound(a.n,a.g,a.first,a.last,a.threshold_factor,a.max_l,a.bridge_cap,a.coarse_threshold)
