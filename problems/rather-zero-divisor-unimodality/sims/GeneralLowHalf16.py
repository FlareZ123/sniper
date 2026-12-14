#!/usr/bin/env python3
"""Exact low-half reduction for all remaining exponent multisets.
Projection bounds use only Boolean ideal counts through dimension 6.
No external numerical libraries; imported interval/coeff routines are pinned.
"""
from collections import Counter
from functools import cache
from fractions import Fraction as F
from math import comb, prod
from itertools import permutations
from EightFactors99 import moments, gate, early, certify, check
from HighHalf99 import data, prime_sieve
from ThreePrimeAll16 import iroot
import sys

P=tuple(prime_sieve(100))
M=(2,3,6,20,168,7581,7828354)
MB=tuple((v-1).bit_length() for v in M)

def ceil(q):return -(-q.numerator//q.denominator)
def log2up(n):return (n-1).bit_length()

@cache
def ratio(p,e):return F(p**e,(e+1)**4)
mins=[min(ratio(p,e) for e in range(1,6)) for p in P]
@cache
def rw(w):return (prod(F(p+1,p) for p in P[:w])-1)/(1-prod(F(p-1,p) for p in P[:w]))

def coarse(T,w):
    if w>=10:return (T*T+8)//9,8
    if w>=7:return (T*T+5)//6,7
    return T*T,5

# If a nonincreasing exponent profile has a largest exponent >=2, then
# n/p_min^2 >= prod(first primes^e)/4 for any prime assignment.
# For e1>=2 use p_i>=P_i and rearrangement. For e1=1 use p1<=p2,
# hence divide by p1*p2, and swap the maximal exponent from position2
# to position1; 2^(E-2)*3 <= 3^(E-1) when E>=2.
def shapes(w):
    # Slightly enlarge the ratio cutoff to absorb the ceiling in K.
    # For T>=2^w, ceil(T^2/d)<=T^2*(1/d+1/4^w).
    d,C=(9,8) if w>=10 else ((6,7) if w>=7 else (1,5))
    lim=4*C*(F(1,d)+(F(1,4**w) if d>1 else 0))**2
    suf=[prod(mins[i:w]) for i in range(w+1)]
    def go(prefix,partial,cap):
        i=len(prefix)
        if i==w:
            if sum(prefix)>=9 and sum(prefix)-w>=3:yield prefix
            return
        e=1
        while cap is None or e<=cap:
            x=partial*ratio(P[i],e)
            if x*suf[i+1]<lim:yield from go(prefix+(e,),x,e)
            elif e>=5:break
            e+=1
    yield from go((),F(1),None)

@cache
def width(lens):
    # Product of chains is Sperner, via symmetric chain decomposition.
    # Rank polynomial computed with a sliding window, no approximation.
    c=[1]
    for a in lens:
        d=[];s=0
        for i in range(len(c)+a-1):
            if i<len(c):s+=c[i]
            if i>=a:s-=c[i-a]
            d.append(s)
        c=d
    return max(c)

@cache
def box(lens):
    lens=tuple(sorted((x for x in lens if x>1),reverse=True));V=prod(lens)
    if not lens:return F(1),1
    if len(lens)==1:return F(log2up(lens[0]+1)),1
    a,b=lens[:2];bits=F(log2up(comb(a+b,a))*prod(lens[2:]))
    d=min(len(lens),6)
    bits=min(bits,F(MB[d]*V,2**d))
    # Bound using independent two-dimensional slices; Boolean projection
    # improvement is entropy (Shearer), even when a coordinate has >2 levels.
    return bits,width(lens)

def lex_bounds(v):
    bits=F(0);r=0
    for i,x in enumerate(v):
        lens=tuple(sorted([(x+1)//2]+[a+1 for a in v[i+1:]],reverse=True))
        b,j=box(lens);bits+=b;r+=j
        if x%2:break
    Q=prod(x//2+1 for x in v)-1;sig=all(x%2==0 for x in v)
    B=ceil(bits)+log2up(1+sig+10*(Q-sig));r+=bool(Q)
    # (27/10)^5 > 2^7, so a=ceil(5B/7) is sufficient.
    a=(5*B+6)//7
    return B,a,r

def tail(K,t,a,r,B):
    if K<101 or K+1<=r:return False
    if 10+log2up(K)+B>19*(K-1)//(20*t):return False
    # Clear all positive denominators, avoid Fraction allocations.
    u=400*t*(a*a+2*a+2);v=361*K*(t-2)
    x=r*(r-1);y=2*(K+1-r)
    return 1000*(u*y+x*v)<449*v*y

def early_analytic(K,T,C,w):
    return (F(1)/(F(99,100)*C*K*2)+F(2*T)/(F(99,100)**2*C*K)+F(1)/(F(99,100)*C*K*K*2)<F(1,10)
        and F(100,99)*rw(w)/(F(9,10)**3*F(99,100)**2*C)+F(T*T)/(F(9,10)**4*F(99,100)**4*C*C*K)<1)

def params(e):
    T=prod(x+1 for x in e);w=len(e);K0,C0=coarse(T,w);best=(C0*K0*K0,K0,C0,0,0,0,0,e)
    # Use any lex order. Try each distinct odd pivot, and both sorted
    # orders for squares / mixed even pivots. Validity does not rely on
    # global optimization of these bounds.
    orders={e,e[::-1]}
    for x in set(e):
        v=list(e);v.remove(x);orders.add((x,*v))
    for v in sorted(orders):
        B,a,r=lex_bounds(v)
        for t in (4,8,12,16,24,32):
            lo=100;hi=min(K0,max(101,10*(a+r+1)**2))
            if not tail(hi,t,a,r,B):continue
            while hi-lo>1:
                m=(hi+lo)//2
                if tail(m,t,a,r,B):hi=m
                else:lo=m
            K=hi
            C=1
            while not early_analytic(K,T,C,w):C+=1
            cand=(C*K*K,K,C,t,a,r,B,v)
            if cand<best:best=cand
    return best

def lower(e):return prod(p**x for p,x in zip(P,e))//4

def plan(w):
    for e in shapes(w):
        T=prod(x+1 for x in e);K0,C0=coarse(T,w)
        if lower(e)>=C0*K0*K0:continue
        res=params(e)
        if lower(e)<res[0]:yield e,res

if __name__=='__main__':
    for w in map(int,sys.argv[1:]):
        ct=0;Tmax=0
        for e,res in plan(w):
            print(w,e,res,flush=True);ct+=1;Tmax=max(Tmax,prod(x+1 for x in e))
        print('#',w,ct,Tmax,flush=True)
