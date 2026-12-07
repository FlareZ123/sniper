#!/usr/bin/env python3
"""Two-lucky coefficient: independent bin-excursion identities and exact formula.
Python stdlib; cross-checks the tagged-urn recurrence, not a proof of asymptotics.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb, factorial, prod
from fractions import Fraction
import argparse
from low_luck_urn19 import urn_rows, rise2, S, Z, size_and_mass, expose

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

@lru_cache(None)
def match(N,a):
    return C(N,2*a)*rise2(1,a) if a>=0 else 0

@lru_cache(None)
def avoid(N,a,h):
    """a-edge partial matchings on N slots, no edge inside first h slots."""
    if not 0<=h<=N or a<0: return 0
    return sum((-1)**j*C(h,2*j)*rise2(1,j)*match(N-2*j,a-j)
               for j in range(min(a,h//2)+1))

@lru_cache(None)
def E(z,u,H):
    """Completed prefix excursions with u internal B and >=H trailing D."""
    if z<1 or u<0 or H>u+1:return 0
    if H<=1:return rise2(z,u)
    if z==1:return factorial(2*u+1-H)//(2**(u+1-H)*factorial(u+1-H))
    total=E(z-1,u,H) # last bin receives no births
    for v in range(1,u+1):
        U=u-v
        if H<=2*v:
            total+=rise2(z-1,U)*sum(C(U+1,b)*rise2(1,b)*avoid(2*v-1,v-b,H-1)
                                    for b in range(1,min(v,U+1)+1))
        else:
            total+=E(z-1,U,H-2*v)*C(U+1-(H-2*v),v)*rise2(1,v)
    return total

@lru_cache(None)
def literal_prefix(bins,u,d):
    """Uncompressed weighted prefix paths, retaining original bin positions."""
    z=len(bins)
    if u<0 or d<0:return Counter()
    if u==d==0:return Counter({(0,)*z:1})
    if not any(bins):return Counter()
    i=next(i for i,h in enumerate(bins) if h)
    a=list(bins);a[i]-=1
    out=literal_prefix(tuple(a),u,d-1).copy() if d else Counter()
    if u:
        for j in range(i,z):
            c=a.copy();c[j]+=2
            for k,v in literal_prefix(tuple(c),u-1,d).items():
                k=list(k);k[j]+=1;out[tuple(k)]+=(bins[j]+(i!=j))*v
    return out

def check_prefix(Zmax,Umax):
    tests=0
    for z in range(1,Zmax+1):
        for u in range(Umax+1):
            b=(1,)+(0,)*(z-1)
            complete=literal_prefix(b,u,u+1)
            assert sum(complete.values())==rise2(z,u)
            for k,v in complete.items():
                assert v*prod(factorial(i) for i in k)==factorial(u)*prod(rise2(1,i) for i in k)
            for d in range(u+1):
                H=u+1-d
                partial=literal_prefix(b,u,d)
                assert sum(partial.values())==E(z,u,H)
                for k,v in partial.items():
                    # exact matching tail dominance for each vector
                    assert v*rise2(1,u)*2**d*factorial(d)<=complete[k]*factorial(u+d)
                    tests+=1
    return tests

def formula(n):
    """Return exact mountain M and nonmountain I with exactly 2 lucky cars."""
    if n<2:return 0,0
    f=factorial(n-1)
    M=sum(f//(t-1) for t in range(2,n+1))
    I=0
    for t in range(2,n+1):
        s=n-t
        for z in range(1,t):
            for u in range((s+1)//2): # 2u+1<=s: first return then mountain
                M+=factorial(t-2)*rise2(z,u)*rise2(t,u+1)*(f//factorial(t+2*u))
            for d in range(s//2+1): # still nonmountain at s
                u=s-d;H=1+u-d
                I+=factorial(t-2)*E(z,u,H)*rise2(t,d)
    return M,I

def urn_split_rows(N):
    # Independent use of the urn state update, now distinguishing mountain.
    dp={(1,()):1}
    out=[(0,0),(0,0)]
    for m in range(1,N):
        nxt=defaultdict(int)
        for (k,tail),w in dp.items():
            z,mass=size_and_mass(tail);ell=m-z;h=m-mass
            if k<2:
                nxt[k+1,tail]+=w
                for d in range(ell):
                    nxt[k+1,((Z(d,0),) if d else ())+(S(h),)+tail]+=w
            nxt[k,tail]+=w*h
            for i,(typ,a,b) in enumerate(tail):
                choice=a+2*b if typ else a+1
                update=Z(a,b+1) if typ else S(a+2)
                new=tail[:i]+(update,)+tail[i+1:]
                if h>1:nxt[k,new]+=w*choice
                else:
                    for newtail,count in expose(new,w*choice):nxt[k,newtail]+=count
        dp=nxt
        M=dp.get((2,()),0)
        I=sum(w for (k,tail),w in dp.items() if k==2 and tail)
        out.append((M,I))
    return out

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--n',type=int,default=20);ap.add_argument('--z',type=int,default=4);ap.add_argument('--u',type=int,default=6);a=ap.parse_args()
    print('prefix vector checks',check_prefix(a.z,a.u))
    rows=urn_split_rows(a.n)
    for n in range(2,a.n+1):
        M,I=formula(n);assert (M,I)==rows[n],(n,M,I,rows[n])
        f=factorial(n-1)
        assert I<=2*(n-1)*f
        print(n,M,I,'M/n',float(Fraction(M,n*f)),'I/n',float(Fraction(I,n*f)))
    print('PASS exact formulas and vector matching-tail bounds')
if __name__=='__main__':main()
