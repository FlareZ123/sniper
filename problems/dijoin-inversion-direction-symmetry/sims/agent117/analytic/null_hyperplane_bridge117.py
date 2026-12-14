#!/usr/bin/env python3
"""Null-hyperplane incidences for symmetric cap2 and alternating cap2.

This module loads an isolated copy of the hyperplane recurrences with every
extension weight set to1.  Those recurrences then count isotropic subspaces,
not ambient graphs; no weighted graph bound is divided by an extension count.
"""
from functools import lru_cache as cache
from fractions import Fraction
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
from tight import G,I,avoid,SG
from constrained_rankone117 import pow2

_spec=spec_from_file_location('_pure_hyperplane_zero117',Path(__file__).with_name('hyperplane_zero117.py'))
_pure=module_from_spec(_spec)
_spec.loader.exec_module(_pure)
_pure.extcount=lambda *args:1

@cache(None)
def null_subspace_ar(d,r,k,a,s,c,ar,alternating=None):
    """Isotropic h-null k-subspaces, exact intersection ar with rad(Omega)."""
    # n=0 is an inert cache-key component when all extension weights equal1.
    if alternating is None:
        return max(null_subspace_ar(d,r,k,a,s,c,ar,True),
                   null_subspace_ar(d,r,k,a,s,c,ar,False))
    if alternating and c%2:return 0
    if not alternating and not c:return 0
    f=_pure.alt_fixed_ar if alternating else _pure.nonalt_fixed_ar
    return f(0,d,r,k,a,s,c,ar)

@cache(None)
def one_line_extensions(n,d,r,t,ars,j):
    """Extensions of a fixed (t-1)-subspace, final ar=ars+j, j=0or1."""
    if j not in (0,1):return 0
    k=t-1;dd=d-2*k+ars;rr=r-ars
    if n<t or k<0 or not 0<=rr<=dd or (dd-rr)%2:return 0
    mm=(dd-rr)//2
    if j>rr or 1-j>mm:return 0
    all_lagrangians=G(rr,j)*I(mm,1-j)*(1<<((1-j)*(rr-j)))*avoid(n-t,dd-2+j,rr-j)
    return min(all_lagrangians,SG(n-k))

@cache(None)
def null_witnesses(t,rank,k,alternating):
    """Exact number of k-dimensional null subspaces of a symmetric form."""
    rr=t-rank
    return sum(G(rr,j)*_pure.symiso_type(rank,k-j,alternating)*(1<<((k-j)*(rr-j)))
               for j in range(max(0,k-rank),min(k,rr)+1))

@cache(None)
def witness_minimum(t,cap,k,alternating=False):
    ranks=range(0,min(t,cap)+1,2) if alternating else range(min(t,cap)+1)
    counts=[]
    for rr in ranks:
        if rr%2==0:counts.append(null_witnesses(t,rr,k,True))
        if rr and not alternating:counts.append(null_witnesses(t,rr,k,False))
    return min(counts)

@cache(None)
def subspace_extensions(n,d,r,t,k,ars,j):
    """Exact all-Lagrangian extensions with target ar=ars+j, capped by graphs."""
    u=t-k;dd=d-2*k+ars;rr=r-ars
    if n<t or k<0 or not 0<=rr<=dd or (dd-rr)%2:return 0
    mm=(dd-rr)//2
    if not 0<=j<=min(u,rr) or not 0<=u-j<=mm:return 0
    all_lagrangians=G(rr,j)*I(mm,u-j)*(1<<((u-j)*(rr-j)))*avoid(n-t,dd-2*u+j,rr-j)
    return min(all_lagrangians,SG(n-k))

@cache(None)
def lowrank_witness_ar(n,d,r,t,cap,a,s,c,ar,k,radical_alternating=None,restriction_alternating=False):
    """General null-witness bridge for a chosen witness dimension k."""
    m=(d-r)//2
    if t<0 or not 0<=k<=t or not 0<=ar<=min(t,r) or not 0<=t-ar<=m:return 0
    effcap=min(t,cap)
    if restriction_alternating:effcap-=effcap%2
    denominator=witness_minimum(t,effcap,k,restriction_alternating)
    assert denominator>0
    incidences=0
    for j in range(t-k+1):
        ars=ar-j
        if not 0<=ars<=min(k,r):continue
        extensions=subspace_extensions(n,d,r,t,k,ars,j)
        if not extensions:continue
        count=null_subspace_ar(d,r,k,a,s,c,ars,radical_alternating)
        incidences+=count*extensions
    return incidences//denominator

@cache(None)
def lowrank_ar(n,d,r,t,cap,a,s,c,ar,radical_alternating=None,restriction_alternating=False):
    """General null-witness bridge, using a guaranteed maximal null dimension."""
    effcap=min(t,cap)
    if restriction_alternating:effcap-=effcap%2
    k=t-(effcap+1)//2
    return lowrank_witness_ar(n,d,r,t,cap,a,s,c,ar,k,radical_alternating,restriction_alternating)

@cache(None)
def lowrank_fixed(n,d,r,t,cap,a,s,c,radical_alternating=None,restriction_alternating=False):
    m=(d-r)//2
    return sum(lowrank_ar(n,d,r,t,cap,a,s,c,ar,radical_alternating,restriction_alternating)
               for ar in range(max(0,t-m),min(t,r)+1))

@cache(None)
def lowrank_at(n,d,r,t,cap,lo,hi,slo=0,shi=None):
    m=(d-r)//2
    if shi is None:shi=r
    return max((lowrank_fixed(n,d,r,t,cap,a,s,c)
                for a in range(max(0,lo),min(hi,m+r)+1)
                for s in range(max(slo,0,a-m),min(shi,r,a)+1)
                for c in range(r-s+1)),default=0)

@cache(None)
def bridge_ar(n,d,r,t,a,s,c,ar,radical_alternating=None,restriction_alternating=False):
    """Graph intersections with rank<=2; optional alternating restriction.

    Every rank<=2 symmetric restriction has a null hyperplane.  Every rank<=2
    alternating restriction has at least3 when t>=2.  Keep the original ar
    by splitting hyperplanes according to ars=ar or ar-1.
    """
    m=(d-r)//2
    if t==0:return min(avoid(n,d,r),SG(n)) if ar==0 else 0
    if t<0 or not 0<=ar<=min(t,r) or not 0<=t-ar<=m:return 0
    incidences=0
    for j in (0,1):
        ars=ar-j
        if not 0<=ars<=min(t-1,r):continue
        extensions=one_line_extensions(n,d,r,t,ars,j)
        if not extensions:continue
        count=null_subspace_ar(d,r,t-1,a,s,c,ars,radical_alternating)
        incidences+=count*extensions
    if restriction_alternating and t>=2:incidences//=3
    return incidences

@cache(None)
def bridge_fixed(n,d,r,t,a,s,c,radical_alternating=None,restriction_alternating=False):
    m=(d-r)//2
    return sum(bridge_ar(n,d,r,t,a,s,c,ar,radical_alternating,restriction_alternating)
               for ar in range(max(0,t-m),min(t,r)+1))

@cache(None)
def bridge_at(n,d,r,t,lo,hi,slo=0,shi=None):
    m=(d-r)//2
    if shi is None:shi=r
    return max((bridge_fixed(n,d,r,t,a,s,c)
                for a in range(max(0,lo),min(hi,m+r)+1)
                for s in range(max(slo,0,a-m),min(shi,r,a)+1)
                for c in range(r-s+1)),default=0)

@cache(None)
def odd_cap_fixed(n,d,r,t,cap,a,s0,cR):
    """Odd cap by constrained diagonal correction and an even alternating cap."""
    assert cap>=1 and cap%2==1
    m=(d-r)//2;z=a-s0;b=r-s0-cR
    if not 0<=cR<=r-s0 or not 0<=s0<=min(r,a) or not 0<=z<=min(m,2*m-b):return 0
    cp=cR-(cR%2);p0=pow2(-z)
    extra=pow2(b-2*m) if cR%2 else Fraction(0)
    tlo=max(pow2(-2*z),extra,2*p0-1);thi=pow2(-2*z+min(z,b))
    if tlo>thi:return 0
    total=0
    for ar in range(max(0,t-m),min(t,r)+1):
        F=lambda aa,ss:lowrank_ar(n,d,r,t,cap-1,aa,ss,cp,ar,True,True)
        x=F(a-1,s0);y=F(a,s0);zz=max(y,F(a+1,s0))
        w=F(a+1,s0+1) if extra else 0
        slope=x-2*y+zz;tau=thi if slope>=0 else tlo
        av=(1-2*p0)*x+2*p0*y+tau*slope+extra*(w-zz)
        assert av>=0
        num=av*(1<<(t-ar));total+=num.numerator//num.denominator
    return min(total,lowrank_fixed(n,d,r,t,cap,a,s0,cR))

@cache(None)
def odd_three_fixed(n,d,r,t,a,s0,cR):
    return odd_cap_fixed(n,d,r,t,3,a,s0,cR)

@cache(None)
def odd_cap_at(n,d,r,t,cap,lo,hi,slo=0,shi=None):
    m=(d-r)//2
    if shi is None:shi=r
    return max((odd_cap_fixed(n,d,r,t,cap,a,s,c)
                for a in range(max(0,lo),min(hi,m+r)+1)
                for s in range(max(slo,0,a-m),min(shi,r,a)+1)
                for c in range(r-s+1)),default=0)

@cache(None)
def odd_three_at(n,d,r,t,lo,hi,slo=0,shi=None):
    return odd_cap_at(n,d,r,t,3,lo,hi,slo,shi)

def clear_caches():
    for module in (_pure,globals()):
        values=vars(module).values() if not isinstance(module,dict) else module.values()
        for value in tuple(values):
            if callable(value) and hasattr(value,'cache_clear'):value.cache_clear()

if __name__=='__main__':
    import time
    from radical143 import avg_graph_at
    for args,cap,slo,shi in [((45,70,20,36,24,25),2,6,8),
                             ((45,71,19,37,20,21),3,4,6),
                             ((45,72,18,37,28,29),2,8,10),
                             ((45,73,17,38,26,27),3,6,9)]:
        now=time.monotonic();print(args,'cap',cap,'s',slo,shi,flush=True)
        a=(bridge_at if cap==2 else odd_three_at)(*args,slo,shi)
        b=avg_graph_at(*args[:4],cap,*args[4:])
        print('new/oldavg',float(a/b),'bits',a.bit_length(),b.bit_length(),'seconds',time.monotonic()-now,flush=True)
