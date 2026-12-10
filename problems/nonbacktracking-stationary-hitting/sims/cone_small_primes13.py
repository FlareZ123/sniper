"""Exact small-prime period/real path packing gate for (3,5) cones."""
from fractions import Fraction as F
from math import lcm
from collections import Counter
from functools import lru_cache
import sympy as sp
from cone_prime_powers13 import order

def periods(u):
    out=[]
    for p,r in sp.factorint(5*u-1).items():
        if p==7:continue  # already excluded by preceding 7-adic theorem
        if p==2:
            if r>=3:out.append((p,r,2**(r-1)))
        elif p==3:
            if r>=2:out.append((p,r,3**(r-1)))
        else:out.append((p,r,order(p,r)))
    return out

def min_cycle_length(u):
    t=F(1,6*u);h=F(1,17*u);x=F(1,4)
    d=(1-t-x)*(x+t-h)
    v=(1-2*t)*(t-h/2)+(x-t)**2
    q=F(3213*u**3+11286*u**2-5700*u+616,17136*u**2*(9*u-2))
    gap=q-v*v/d
    assert gap==F(5049*u*u-974*u-176,238*u*(9*u-2)*(51*u+22))>0
    b=F(12*u,9*u-2)+F(40,7)
    d0,d1=F(1),b
    ell=2
    while F(2**(ell-2),1)/d1>gap:
        d0,d1=d1,b*d1-4*d0
        ell+=1
    return max(ell,5 if u<7 else 6)

def min_cost(ords,g):
    # remove redundant divisibility requirements
    ords=tuple(sorted(set(ords)))
    ords=tuple(m for m in ords if not any(n!=m and n%m==0 for n in ords))
    k=len(ords)
    if k==0:return 0
    costs=[]
    for mask in range(1,1<<k):
        d=lcm(*(ords[i] for i in range(k) if mask>>i&1))
        costs.append((mask,d*((g+d-1)//d)))
    @lru_cache(None)
    def dp(state):
        if not any(state):return 0
        return min(c+dp(tuple(max(0,a-(mask>>i&1)) for i,a in enumerate(state))) for mask,c in costs if any(a and mask>>i&1 for i,a in enumerate(state)))
    return dp((2,)*k)

def prior7(u):return u%7==3 or (u%7==1 and u%49!=43)

def sweep(N):
    cnt=Counter();examples=[]
    for u in range(4,N+1):
        pp=periods(u);ords=[a[2] for a in pp]
        old=any(o>2*u for p,r,o in pp if p not in [2,3])
        new=min_cost(ords,min_cycle_length(u))>4*u
        if old:cnt['old period']+=1
        if new:cnt['packing']+=1
        if new and not old:
            cnt['packing new']+=1
            examples.append(u)
        if prior7(u):cnt['prior7']+=1
        if new or prior7(u):cnt['combined']+=1
    return cnt,examples

if __name__=='__main__':
    counts,examples=sweep(10000)
    assert counts['old period']==1101 and counts['packing']==1104 and counts['combined']==3593
    assert examples==[13,205,3277]
    print(counts,examples)
    print('g examples',[(u,min_cycle_length(u)) for u in [4,5,6,7,10,20,50,100,1000,10000,100000,1000000,10**9]])
