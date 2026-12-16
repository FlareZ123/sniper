#!/usr/bin/env python3
"""Exact union certificate with common-kernel and constrained-square bounds.

The inactive marginal drops the marked category; retaining every original
bin capacity via a local greedy allocation avoids duplicating its mass.
The later global rank allocation is the existing marked-census bound.
"""
import sys,pathlib,argparse,time
from functools import lru_cache as cache
root=pathlib.Path(__file__).resolve().parent
sys.path[:0]=[str(root/'base'),str(root/'rank_refinement'),str(root/'analytic'),str(root)]
import invariant61
from nilpotent117 import exact_nilpotent
invariant61.nilpotent=exact_nilpotent
import rankone117
rankone117.install()
from exact_cross61 import marked_cross
from common_edges117 import common_mean_ratio
from inactive_cross117 import distribution
from marked_inactive117 import distribution as marked_distribution,special_distribution
from odd_eligible117 import eligible_distribution
from common_bounds117 import lift_common,common_interval
import common_bounds117
import constrained_rankone117 as constrained
from run_radical143 import clear_rank
from tight import good_symmetric,base_graph,rank_even_kernel,census,tight_radical_graph
from update143 import restriction
from radical143 import lift_rad_graph

def variants(N,l,o,cat,cross):
    compatible=(o==0 and cat=='se') or (o==2 and cat=='oo')
    if compatible:
        for d in (N-l,N-l+1):
            if not 2<=d<=N:continue
            s=N-d
            r=s if s<=d else (s-2 if d==N-l and s-2<=d else -1)
            if r<0:continue
            exact=(d==N-l+1 or r!=s or s<2)
            yield d,r,exact,0,int(cross),1,d==N-l
    else:
        d=N-l+2;r=N-d-rank_even_kernel(o,cat)
        if not 2<=d<=N or not 0<=r<=min(d,N-d):return
        if cross:
            yield d,r,True,0,0,1,False
            yield d,r,True,1,1,1,False
        else:
            yield d,r,True,0,0,2,False

@cache(None)
def weight(n,d,r,exact,g,lo,hi,slo,shi,use_common,bridge_cap=0):
    result=0
    for x in ([r] if exact else range(max(d%2,r-2),r+1,2)):
        high=min(hi,(d+x)//2)
        if lo>high:continue
        v=min(base_graph(n,d,x,g),restriction(n,2*n-d+g-1,lo,high))
        if use_common:
            v=min(v,lift_common(n,d,x,g,lo,high,slo,shi,bridge_cap))
        else:
            v=min(v,lift_rad_graph(n,d,x,g,lo,high))
        v=min(v,tight_radical_graph(n,d,x,max(0,d-high),g))
        result=max(result,v)
    return result

def bound(n,g,first,last,threshold_factor=2000000,max_l=32,use_marked=True,hyperplanes=False,bridges=False,odd_eligibility=False):
    if hyperplanes:
        import hyperplane_zero117 as hyper
        common_bounds117.USE_HYPERPLANES=True
        constrained.null_alt_ar=hyper.alt_fixed_ar
    common_bounds117.USE_BRIDGES=bridges
    N=2*n;den=good_symmetric(n);B=0
    if last is None:last=N
    raw=marked_cross(N)
    threshold=den//(threshold_factor*N)
    for d in range(first,last+1):
        start=time.monotonic();items=[];oldsubtotal=0;refined_bins=0
        for (l,o,cat,C),counts in raw.items():
            a=n-C//2
            vs=[(cross,v) for cross in (False,True) for v in variants(N,l,o,cat,cross) if v[0]==d]
            if not vs:continue
            q=common_mean_ratio(n,l,o,C)
            for cross,(_,r,exact,addlo,addhi,mult,low) in vs:
                cnt0=counts[int(cross)]
                cnt=(cnt0*q.numerator//q.denominator)*mult
                if not cnt:continue
                lo=a+addlo;hi=a+addhi
                # This inexpensive bound is always valid. Skipping optional
                # refinement leaves the bin fully present in the sum.
                old=max((base_graph(n,d,x,g) for x in ([r] if exact else range(max(d%2,r-2),r+1,2))),default=0)
                if cnt*old<=threshold:
                    items.append((old,cnt,l,o,cat,C,-1));continue
                old=weight(n,d,r,exact,g,lo,hi,0,r,False)
                oldsubtotal+=old*cnt
                if l>max_l or cnt*old<=threshold:
                    items.append((old,cnt,l,o,cat,C,-1));continue
                candidates=[]
                if use_marked:
                    rows=[]
                    for qmark in range(3):
                        ds=marked_distribution(N,l,o,cat,C,qmark,'cross' if cross else 'same',max_l)
                        special=special_distribution(N,l,o,cat,C,qmark,max_l) if cross and cat in ('eo','oo') and hi>=a+1 else ()
                        eligible=eligible_distribution(N,l,cat,C,qmark,'cross' if cross else 'same',max_l) if low and odd_eligibility else ()
                        intersection=eligible_distribution(N,l,cat,C,qmark,'special',max_l) if low and odd_eligibility and cross else ()
                        for j,num in enumerate(ds):
                            exc=special[j] if j<len(special) else 0
                            assert 0<=exc<=num
                            elig=(eligible[j] if j<len(eligible) else 0) if odd_eligibility else (num if low else 0)
                            both=(intersection[j] if j<len(intersection) else 0) if odd_eligibility else (exc if low else 0)
                            cells=((0,0,num-elig-exc+both),(0,1,elig-both),(1,0,exc-both),(1,1,both))
                            assert all(v>=0 for _,_,v in cells),(N,l,o,cat,C,qmark,j,num,exc,elig,both)
                            for ebit,obit,value in cells:
                                if value:rows.append((j,value,j-qmark+ebit,j-qmark+ebit+obit,j-qmark))
                    assert sum(row[1] for row in rows)==cnt0,(N,l,o,cat,C,cross,'marked marginal')
                else:
                    js=distribution(N,l,o,C,max_l)
                    marks=C if cross else N-C
                    rows=[(j,num*marks,*common_interval(j,cat,cross,low),None) for j,num in enumerate(js)]
                for j,num,slo,shi,normal_s in rows:
                    if not num:continue
                    cap=(num*q.numerator//q.denominator)*mult
                    if not cap:continue
                    if use_marked and cross and lo<hi:
                        # The lower-nullity orientation begins A and ends B;
                        # it has neither exceptional even nor odd extension.
                        v=max(weight(n,d,r,exact,g,lo,lo,normal_s,normal_s,True),
                              weight(n,d,r,exact,g,hi,hi,slo,shi,True))
                    else:v=weight(n,d,r,exact,g,lo,hi,slo,shi,True)
                    v=min(old,v)
                    if bridges and cap*v>threshold:
                        if use_marked and cross and lo<hi:
                            strong=max(weight(n,d,r,exact,g,lo,lo,normal_s,normal_s,True,4),
                                       weight(n,d,r,exact,g,hi,hi,slo,shi,True,4))
                        else:strong=weight(n,d,r,exact,g,lo,hi,slo,shi,True,4)
                        v=min(v,strong)
                    if v:candidates.append((v,cap,j))
                left=cnt
                for v,cap,j in sorted(candidates,reverse=True):
                    used=min(left,cap)
                    if used:items.append((v,used,l,o,cat,C,j));left-=used
                    if not left:break
                refined_bins+=1
        tot=census(N,d,'marked');term=0
        for v,c,*_ in sorted(items,reverse=True):
            used=min(tot,c);term+=used*v;tot-=used
            if not tot:break
        B+=term
        print('rank',d,'ratio',term/den,'hex',hex(term),'old_raw',oldsubtotal/den,
              'refined',refined_bins,'seconds',time.monotonic()-start,
              'top',[(l,o,cat,C,j,(v*c).bit_length()-den.bit_length())
                     for v,c,l,o,cat,C,j in sorted(items,key=lambda z:z[0]*z[1],reverse=True)[:5]],flush=True)
        clear_rank();weight.cache_clear();common_bounds117.clear()
        constrained.constrained_fixed.cache_clear();constrained.null_alt_ar.cache_clear()
        if hyperplanes:
            for f in vars(hyper).values():
                if hasattr(f,'cache_clear'):f.cache_clear()
        if bridges:
            from null_hyperplane_bridge117 import clear_caches
            clear_caches()
    print('RESULT',n,g,first,last,'ratio',B/den,'success',B<den,'bits',B.bit_length(),den.bit_length(),
          'numerator',hex(B),'denominator',hex(den),flush=True)
    return B

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--g',type=int,default=2)
    p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int)
    p.add_argument('--threshold-factor',type=int,default=2000000);p.add_argument('--max-l',type=int,default=32)
    p.add_argument('--unmarked',action='store_true')
    p.add_argument('--hyperplanes',action='store_true')
    p.add_argument('--bridges',action='store_true');p.add_argument('--odd-eligibility',action='store_true')
    a=p.parse_args();bound(a.n,a.g,a.first,a.last,a.threshold_factor,a.max_l,not a.unmarked,a.hyperplanes,a.bridges,a.odd_eligibility)
