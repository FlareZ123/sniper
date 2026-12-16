#!/usr/bin/env python3
"""Graph restriction bounds conditioned on an actual diagonal radical form.

For incompatible oo classes, the component theorem says cR=0 is alternating
and every positive cR is nonalternating.  Rank intervals [clo,chi] support
either an exact-rank census or a zero-versus-positive census.
"""
from functools import lru_cache as cache
import radical143 as rad
import constrained_rankone117 as constrained
import hyperplane_zero117 as hyper
import null_hyperplane_bridge117 as bridge

@cache(None)
def small_diagonal(n,d,r,t,cap,lo,hi,slo,shi,clo=0,chi=None):
    m=(d-r)//2;best=0
    if chi is None:chi=r
    for a in range(max(0,lo),min(hi,m+r)+1):
        for s in range(max(slo,0,a-m),min(shi,r,a)+1):
            for c in range(max(0,clo),min(chi,r-s)+1):
                if cap==0:value=hyper.hyper_fixed(n,d,r,t,a,s,c,c==0)
                elif cap==1:value=constrained.constrained_fixed(n,d,r,t,a,s,c)
                elif cap==2:value=bridge.bridge_fixed(n,d,r,t,a,s,c,c==0,False)
                elif cap==3:value=bridge.odd_three_fixed(n,d,r,t,a,s,c)
                elif cap==4:value=bridge.lowrank_fixed(n,d,r,t,cap,a,s,c,c==0,False)
                else:raise ValueError('small_diagonal supports caps0..4')
                best=max(best,value)
    return best

@cache(None)
def diagonal_at(n,d,r,t,cap,lo,hi,slo,shi,clo=0,chi=None):
    """One intersection dimension, retaining all prior unconditional bounds."""
    old=min(rad.avg_graph_at(n,d,r,t,cap,lo,hi),rad.tight_graph_at(n,d,r,t,cap,hi))
    if not old or cap>4:return old
    return min(old,small_diagonal(n,d,r,t,cap,lo,hi,slo,shi,clo,chi))

@cache(None)
def lift_diagonal(n,d,r,g,lo,hi,slo,shi,clo=0,chi=None):
    """Sum the exact-intersection bounds; clo=chi fixes the actual cR."""
    m=(d-r)//2
    if chi is None:chi=r
    if not any(max(slo,0,a-m)<=min(shi,r,a) and max(0,clo)<=min(chi,r-max(slo,0,a-m))
               for a in range(max(0,lo),min(hi,m+r)+1)):
        return 0
    return sum(diagonal_at(n,d,r,t,2*t-d+g-1,lo,hi,slo,shi,clo,chi)
               for t in range((d-g+2)//2,min(n,m+r)+1))

def clear_caches():
    small_diagonal.cache_clear();diagonal_at.cache_clear();lift_diagonal.cache_clear()

if __name__=='__main__':
    import time
    # Match the parent's selected strong pipeline: constrained corrections use
    # the hyperplane-refined corrected null count.
    constrained.null_alt_ar=hyper.alt_fixed_ar
    for n,d,r,a,s,t,cap in ((45,73,17,28,8,37,1),(45,73,17,28,8,38,3),
                           (45,75,15,16,2,38,1)):
        now=time.monotonic();vals=[diagonal_at(n,d,r,t,cap,a,a,s,s,c,c) for c in range(r-s+1)]
        zero=vals[0];positive=max(vals[1:],default=0);top=max(vals)
        print((n,d,r,a,s,t,cap),'positive/zero',float(positive/zero) if zero else None,
              'bits',zero.bit_length(),positive.bit_length(),'by_c',[(c,float(v/top)) for c,v in enumerate(vals)],
              'seconds',time.monotonic()-now,flush=True)
