#!/usr/bin/env python3
"""Necessary diagonal-BC-first profiles after the 3^2 small-span norm gate."""
from itertools import product
from fractions import Fraction as F
from math import gcd,factorial
from one_z_independent25 import cube_possible,vp
from binary_cube25 import alpha3_interval

def mobius(n):
    z=1
    for p in range(2,n+1):
        if n%p==0:
            n//=p;z=-z
            if n%p==0:return 0
    return z

def means(gap):
    # u = |Q_NN|/9 is a totally positive algebraic integer, all conjugates
    # < gap/9 <= 35/9 <4. Kronecker gives u=2+zeta+zeta^-1, order 3..18.
    # Rigorous lower bound on max conjugate using pi<355/113 and cos
    # Taylor truncation through negative x^10 term.
    vals=set()
    for m in range(3,19):
        if m in (8,12,16):continue # odd-conductor field intersection
        x=F(710,113*m)
        lo=2+2*sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(6))
        if lo>=F(gap,9):continue
        phi=sum(gcd(i,m)==1 for i in range(1,m+1))
        vals.add(F(2)+F(2*mobius(m),phi))
    return sorted(vals)

def feasible(T,seq,digits,mixed,first_interval):
    S=len(seq); V=[]
    for i,z in enumerate(seq):
        if not mixed[i]:V.append([F(0)])
        else:V.append([27*m*(1 if z>0 else -1) for m in means(abs(z))])
    if any(not v for v in V):return False
    # Actual terminal weighted owner mean lies in convex hull of all allowed
    # same-spectrum mixed means and zero (orientation may become diagonal).
    vals=[F(0)]+V[-1] if mixed[-1] else [F(0)]
    for v in product(*V):
        # alpha_{S+1}=(w-v_S)/3^{S+1}; use interval for w.
        lo=max(F(-16),(min(vals)-v[-1])/3**(S+1))
        hi=min(F(16),(max(vals)-v[-1])/3**(S+1))
        base=F(0); vs=(F(0),)+v
        for i in range(S,0,-1):
            base+=(vs[i]-vs[i-1])/3**i
            d=digits[i-1]
            lo=max(lo,F(max(-16,d-16))-base)
            hi=min(hi,F(min(16,d+16))-base)
        lo=max(lo,first_interval[0]-base)
        hi=min(hi,first_interval[1]-base)
        if lo<=hi:return True
    return False

def run():
    old=[]; new=[]
    for T in range(-64,65):
        if T%3!=2 or T%5==0 or T%7==0 or T==35: continue
        S=1+vp(35-T,3)
        for suffix in product((T,35),repeat=S-1):
            seq=(T,)+suffix
            if 35 not in seq:continue
            v=(0,)+seq; a=0;ds=[]
            for i in range(S,0,-1):
                k,r=divmod(v[i]-v[i-1],3**(i-1))
                if r:break
                a+=k
                if abs(a)>32:break
                ds.append(a)
            else:
                ds=tuple(reversed(ds))
                for seven in (15,30):
                    if not cube_possible(ds[0],21,seven):continue
                    old.append((T,seq,ds,seven))
                    if abs(3*T)<25:continue # A60 q=5 norm exclusion
                    first_interval=alpha3_interval(ds[0],seven,T)
                    if first_interval is None:continue
                    for L in range(1,S):
                        mixed=(False,)+(True,)*L+(False,)*(S-1-L)
                        if not any(z==35 and m for z,m in zip(seq,mixed)):continue
                        # Duplicating the highest 3-order member of a mixed
                        # AB two-word supplies W3 on both sheets at every
                        # deeper rank. No deeper BC rank can be diagonal.
                        first_ab=next(i for i,(z,m) in enumerate(zip(seq,mixed)) if z==35 and m)
                        if any(z==T and not mixed[i] for i,z in enumerate(seq) if i>first_ab):continue
                        if feasible(T,seq,ds,mixed,first_interval):
                            new.append((T,seq,ds,seven,L));break
    assert len(old)==52 and sorted({x[0] for x in old})==[-34,-31,-22,-19,-16,-13,-4,-1,2,8,11,17,23,26,29]
    assert len(new)==14 and sorted({x[0] for x in new})==[-22,-19,-16,-13,11,17]
    # Analytic joint-slab negative gate, small-gap private-set lift,
    # and T=17 valuation gates from the companion manuscript.
    remaining=[x[:4] for x in new if x[0]>=-17 and abs(3*x[0])>=49 and x[3]==15 and not any(a==35 and b!=35 for a,b in zip(x[1],x[1][1:]))]
    assert sorted(remaining)==[(17,(17,17,35),(19,2,2),15),(17,(17,35,35),(23,6,0),15)]
    print('original rows',len(old),'T',sorted({x[0] for x in old}))
    print('small-span diag BC rows',len(new),'T',sorted({x[0] for x in new}))
    for x in new: print(x)
    print('PASS: final two necessary diagonal BC trace patterns:',remaining)
if __name__=='__main__':run()
