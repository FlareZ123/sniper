"""Exact finite-budget upper bound for C4-free depth-three layering.

No external packages. The recurrence deliberately relaxes realizability:
every actual proper-layering witness contributes a feasible state sequence,
whose order is bounded above by the objective. See accompanying proof.
"""
from functools import lru_cache
from math import isqrt

NEG = -10**9

def interior(p,q,r,s):
    # p,q = centers in L_(j-1), L_j in W_(j-1);
    # r,s = centers in L_j, L_(j+1) in W_j.
    if p==0 and s==0:return min(q,r)
    if p==0:return q
    if s==0:return r
    return q+r+p*s

@lru_cache(None)
def extend(p,q,remaining,has_two):
    # Future windows budget, including the final endpoint size lower bound.
    # Return max(sum U_j - sum of future centers), with at least two windows.
    best=NEG
    arg=None
    if has_two and remaining>=max(1,q):
        best=0;arg=()
    for r in range(remaining):
      for s in range(max(0,1-r),remaining-r):
        if r+s+1>remaining:continue
        sub,tail=extend(r,s,remaining-r-s,True)
        if tail is None:continue
        cand=interior(p,q,r,s)-r-s+sub
        if cand>best:best=cand;arg=((r,s),)+tail
    return best,arg

def bound(delta):
    best=NEG;arg=None
    for p in range(delta):
      for q in range(max(0,1-p),delta-p):
        rem=delta-max(1,p)-p-q
        if rem<2:continue
        sub,tail=extend(p,q,rem,False)
        if tail is None:continue
        cand=delta-p-q+sub
        if cand>best:best=cand;arg=((p,q),)+tail
    return best,arg

def F(z): return (z-2)**2//4+1

def H(z): return max(2*z-3,F(z))

def Hb(z): return max(z-1,2*z-6,F(z))

def rootceil(n): return 0 if n==1 else 1+isqrt(4*(n-1)-1)

def deficit(n): return min((n+4)//2,rootceil(n)+2)

def deficit_b(n): return min(n+1,(n+7)//2,rootceil(n)+2)

def certify():
    expected={4:3,5:4,6:6,7:8,8:10,9:13,10:17,11:21,12:26,13:31,14:37,15:43}
    for z,b in expected.items():
        got,arg=bound(z)
        assert got==b and got<=Hb(z)<=H(z),(z,got,b)
        print(z,got,arg)
    for n in range(1,10001):
        for fn,inv in ((H,deficit),(Hb,deficit_b)):
            z=inv(n)
            assert fn(z)>=n and (z==2 or fn(z-1)<n),(n,z)
    for fn in H,Hb:
        vals=[0,0]+[fn(z) for z in range(2,25)]
        diffs=[b-a for a,b in zip(vals,vals[1:])]
        assert diffs==sorted(diffs)
    print('PASS: 12 exact finite layering bounds, 20000 inverse checks, discrete convexity')

if __name__=='__main__':certify()
