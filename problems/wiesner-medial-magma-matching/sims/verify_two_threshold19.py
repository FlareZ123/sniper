#!/usr/bin/env python3
"""Exact rational certificate for two-threshold charge feedback. No floats."""
from fractions import Fraction as Q
x=Q(631,250); d=x*x; delta=Q(3,50)
c=Q(11,50); u=Q(7,50)
eps=Q(1,10000)

def qmin(v,w,L):
    assert v>=0 and w>=0 and L>=0
    return v*L*L-w*L if 2*v*L<=w else -w*w/(4*v)

def lower(h0,h1,l0,l1):
    r0=l0*l0; r1=l1*l1
    inv0=1/h1; inv1=1/h0
    q0=1-h1-r1; q1=1-h0-r0
    s0=1-h1; s1=1-h0
    assert q0>0 and s0>0
    br0=1-x+x*(inv0/d+r0)/s1
    if br0<=0:return None
    H_lo=inv0/(d*q1)*br0
    A_hi=x/(d*d*s0*q0)
    k_br=1-x+x*(2*(inv0+delta)/d+r0)/s1
    k_lo=k_br/(d*q1)
    assert k_lo>0
    a_lo=max(Q(0),3-inv1)
    b_lo=max(Q(0),4-max(Q(3),inv1))
    return H_lo-A_hi*delta*delta-l1+c/4+u/8+qmin(k_lo*a_lo,c,Q(1,2))+qmin(k_lo*b_lo,u,Q(1,4))

def verify():
    assert Q(5,36)<1/d and 1-2/x<Q(1,4) and 1-x+4/x>0
    stack=[(Q(1,6),Q(1,2),Q(0),Q(1,2),0)]
    count=0; min_bound=None; max_depth=0
    while stack:
        h0,h1,l0,l1,depth=stack.pop()
        v=lower(h0,h1,l0,l1)
        if v is not None and v>eps:
            count+=1
            max_depth=max(max_depth,depth)
            min_bound=v if min_bound is None else min(min_bound,v)
            continue
        assert depth<32, (h0,h1,l0,l1,v)
        if h1-h0>=l1-l0:
            m=(h0+h1)/2
            stack.extend([(h0,m,l0,l1,depth+1),(m,h1,l0,l1,depth+1)])
        else:
            m=(l0+l1)/2
            stack.extend([(h0,h1,l0,m,depth+1),(h0,h1,m,l1,depth+1)])
    assert min_bound>eps
    print('D =',d,'accepted boxes =',count,'max depth =',max_depth,'minimum lower bound =',min_bound,'> ',eps)

if __name__=='__main__':verify()
