#!/usr/bin/env python3
"""Closed threshold formula for the minimum positive distance inertia."""
from fractions import Fraction as F

def min_threshold(h):
    """Return None for infinite persistence, else (T,i,j,A,B2,balanced)."""
    if h<1:raise ValueError('h must be positive')
    L=2*h;D=[1,-1]
    for _ in range(2,L):D.append(D[-1]-2*D[-2])
    det=-D[-1]-2*D[-2]
    nums=[D[k]*D[L-1-k] for k in range(L)]
    if any(n*det>0 for n in nums):return None
    # Minimum normalized absolute leading continuant, by exact squares.
    i=min(range(L),key=lambda k:F(D[k]**2,1<<k))
    j=L-1-i
    A=F(abs(nums[i]),abs(det))
    assert A==min(F(abs(n),abs(det)) for n in nums)
    if i>j:return (int(1/A),i+1,j+1,A,None,False)
    assert i<j
    B2=F((1<<(j-i))*D[i]**2*D[L-1-j]**2,det**2)
    assert B2<A*A
    def good(R):
        r=R//2;s=R-r
        x=1-A*r;y=1-A*s
        return x>=0 and y>=0 and x*y>=B2*r*s
    lo=0;hi=2*int(1/A)+2
    while hi-lo>1:
        m=(lo+hi)//2
        if good(m):lo=m
        else:hi=m
    return (lo,i+1,j+1,A,B2,True)

if __name__=='__main__':
    import argparse,time,importlib.util,pathlib
    ap=argparse.ArgumentParser();ap.add_argument('h',type=int,nargs='*',default=[5,218,431,644,1396,2148]);ap.add_argument('--cross-check',action='store_true');args=ap.parse_args()
    if args.cross_check:
        s=importlib.util.spec_from_file_location('linear_profile',pathlib.Path(__file__).with_name('linear-profile-agent8.py'))
        mod=importlib.util.module_from_spec(s);s.loader.exec_module(mod)
    for h in args.h:
        t=time.monotonic();z=min_threshold(h)
        if z is None:print(h,'nonexceptional',flush=True)
        else:
            T,i,j,A,B2,bal=z
            print(h,T,i,j,'balanced' if bal else 'concentrated',float(A),float(B2) if B2 is not None else None,round(time.monotonic()-t,3),flush=True)
        if args.cross_check:
            assert mod.sweep_min_threshold(h)==(None if z is None else z[0])
            print('exact sweep cross-check passed',flush=True)
