#!/usr/bin/env python3
"""Exact scalar certificate for a quartic kernel without two-edge cuts."""
from fractions import Fraction as F
from functools import lru_cache
A=F(223,588); B=F(191,588); EPS=F(1,1000)

@lru_cache(None)
def parts(k,maxpart=None):
    if k==0: return [()]
    if maxpart is None: maxpart=k
    return [(a,)+p for a in range(min(k,maxpart),0,-1) for p in parts(k-a,a)]

def best(t,k):
    m=2*t; M=m+k; val=None; arg=None; feasible=0
    for p in parts(k):
        if len(p)>m: continue
        Ls=[a+1 for a in p]+[1]*(m-len(p))
        seg=[]; total=F(t+1); base=F(0)
        for L in Ls:
            lo=F(9*L,M+8*L); hi=F(3,5) if L==1 else F(2*L,2*L+1)
            if hi<lo: break
            fun=lambda x:x*x/L-F(L,2)*(1-x)
            base+=fun(lo); total-=lo; seg.append(((lo+hi)/L+F(L,2),hi-lo))
        else:
            if total<0 or sum(cap for slope,cap in seg)<total: continue
            feasible+=1
            for slope,cap in sorted(seg,reverse=True):
                z=min(total,cap); base+=slope*z; total-=z
            assert total==0
            J=(t+2*k-3+base)/3
            s=t+k; f=F(1,2*s-1)
            J=(1-f)*J+f*(F(t-1,4)+F(k,2))
            if val is None or J>val: val,arg=J,p
    return val,arg,feasible

if __name__=='__main__':
    pairs=profiles=0; minmargin=(F(10),None)
    for k in range(1,12):
        for t in range(2,35):
            if t+k<11: continue
            u,p,feasible=best(t,k); profiles+=feasible
            if u is None: continue
            pairs+=1
            a=A*(t+k-1)+B*(k-2); mar=(a-u)/(t+k-1)
            assert mar>=EPS,(t,k,u,a,p,mar)
            if mar<minmargin[0]: minmargin=(mar,(t,k,p))
    for t,k in [(35,1),(2,12)]:
        assert F(37*t+110*k-1163,2940)>=EPS*(t+k-1)
    assert F(37,2940)>EPS and F(110,2940)>EPS
    print('PAIRS',pairs,'FEASIBLE PROFILES',profiles,'MIN MARGIN',minmargin,'PASS')
