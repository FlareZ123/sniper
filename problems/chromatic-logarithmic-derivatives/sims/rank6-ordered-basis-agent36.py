#!/usr/bin/env python3
"""Exact sharp order threshold for rank-six graphs with a full ordered-cycle basis.
Only integer or Fraction arithmetic is used for sign decisions.
"""
from fractions import Fraction as Q
from functools import lru_cache
from hashlib import sha256
from time import monotonic

R=6
MAXSUM=109
MAXCAP=MAXSUM-R+1
SCALE=1<<40
ZHI=Q(55,56)

@lru_cache(maxsize=16384)
def moments(z, maxcap=MAXCAP):
    """For each 1<=c<=maxcap, exact tilted mean and mean+variance of [0,c]."""
    a,b=z.numerator,z.denominator
    w=1; s0=1;s1=s2=0;out=[None]
    for c in range(1,maxcap+1):
        w*=a
        s0=b*s0+w;s1=b*s1+c*w;s2=b*s2+c*(c+1)*w
        mu=Q(s1,s0);out.append((mu,Q(s2,s0)-mu*mu))
    return out

def ceilq(x): return -((-x.numerator)//x.denominator)

def maxsum_cost(cost, total=MAXSUM, r=R):
    """Max of sum cost[c_i] over ordered positive integer compositions of sum <=total."""
    dp=[None]*(total+1);dp[0]=0
    for k in range(1,r+1):
        ndp=[None]*(total+1)
        for s in range(k,total-(r-k)+1):
            ndp[s]=max(dp[s-c]+cost[c] for c in range(1,min(s-k+1,len(cost)-1)+1) if dp[s-c] is not None)
        dp=ndp
    return max(v for v in dp if v is not None)

def prove():
    # High-z: J<=S<=109, Var(J)<=S^2/4; d>=S+1.
    assert Q(MAXSUM**2,4)<1/(1-ZHI)**2
    todo=[(Q(0),ZHI,0)]; nodes=leaves=maxdepth=0
    # Largest certified upper bound after subtracting the threshold; should be negative.
    worst=None
    while todo:
        a,b,dep=todo.pop();nodes+=1;maxdepth=max(maxdepth,dep)
        A,B=moments(a),moments(b)
        cost=[None]+[ceilq(SCALE*(max(A[c][1],B[c][1])+(B[c][0]-A[c][0])**2/4-c)) for c in range(1,MAXCAP+1)]
        bound=Q(maxsum_cost(cost),SCALE)-1-1/(1-a)**2
        if bound<0:
            leaves+=1;worst=bound if worst is None else max(worst,bound)
            continue
        assert dep<60,('unresolved',a,b,bound)
        m=(a+b)/2;todo.extend(((a,m,dep+1),(m,b,dep+1)))
    assert nodes==2*leaves-1
    print('PASS all sums <=',MAXSUM,'nodes',nodes,'leaves',leaves,'depth',maxdepth,'exact endpoints',moments.cache_info().misses,'largest leaf bound',worst,flush=True)

def witness():
    # Six cycles sharing exactly the common edge, lengths c_i+2.
    caps=(1,1,27,27,27,27);S=sum(caps);d=S+1;z=Q(8,9)
    W=moments(z,max(caps))
    val=sum(W[c][1] for c in caps)-d-1/(1-z)**2
    assert val>0
    print('WITNESS n',d+1,'caps',caps,'z',z,'scaled curvature',val,flush=True)
    return val

if __name__=='__main__':
    start=monotonic();prove();witness();print('seconds',round(monotonic()-start,3))
