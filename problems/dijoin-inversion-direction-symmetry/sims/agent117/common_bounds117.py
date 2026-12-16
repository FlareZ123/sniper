"""Graph restriction bounds retaining the exact common-kernel interval."""
from functools import lru_cache as cache
import radical143 as rad
from constrained_rankone117 import constrained_fixed
USE_HYPERPLANES=False
USE_BRIDGES=False

@cache(None)
def small_common(n,d,r,t,cap,lo,hi,slo,shi):
    if cap in (2,3):
        from null_hyperplane_bridge117 import bridge_at,odd_three_at
        return (bridge_at if cap==2 else odd_three_at)(n,d,r,t,lo,hi,slo,shi)
    m=(d-r)//2
    best=0
    for a in range(max(0,lo),min(hi,m+r)+1):
        for s in range(max(slo,0,a-m),min(shi,r,a)+1):
            if cap==0:
                value=rad.null_graph_fixed(n,d,r,t,a,s)
                if USE_HYPERPLANES:
                    from hyperplane_zero117 import hyper_fixed
                    value=min(value,max((hyper_fixed(n,d,r,t,a,s,c,alt)
                                         for c in range(r-s+1)
                                         for alt in (True,False)),default=0))
            elif cap==1:
                value=max((constrained_fixed(n,d,r,t,a,s,c)
                           for c in range(r-s+1)),default=0)
            else:
                raise ValueError('small_common supports cap 0 or 1')
            best=max(best,value)
    return best

@cache(None)
def lift_common(n,d,r,g,lo,hi,slo,shi,bridge_cap=0):
    m=(d-r)//2
    if not any(max(slo,0,a-m)<=min(shi,r,a)
               for a in range(max(0,lo),min(hi,m+r)+1)):
        return 0
    result=0
    for t in range((d-g+2)//2,min(n,m+r)+1):
        c=2*t-d+g-1
        v=min(rad.avg_graph_at(n,d,r,t,c,lo,hi),
              rad.tight_graph_at(n,d,r,t,c,hi))
        if c<=1 and v:
            v=min(v,small_common(n,d,r,t,c,lo,hi,slo,shi))
        elif 2<=c<=bridge_cap and v:
            if c<=3:v=min(v,small_common(n,d,r,t,c,lo,hi,slo,shi))
            else:
                from null_hyperplane_bridge117 import lowrank_at
                v=min(v,lowrank_at(n,d,r,t,c,lo,hi,slo,shi))
        result+=v
    return result

def common_interval(j,cat,cross,low_compatible=False):
    """Necessary interval before clipping by a and r; j is inactive count."""
    sub={'se':1,'so':0,'ee':2,'eo':1,'oo':0}[cat]
    if cat=='se' and cross:sub=0
    extra=int(cross and cat in ('eo','oo'))
    return max(0,j-sub),j+extra+int(low_compatible)

def clear():
    small_common.cache_clear();lift_common.cache_clear()
