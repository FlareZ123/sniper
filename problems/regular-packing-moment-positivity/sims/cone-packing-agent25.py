#!/usr/bin/env python3
"""Independent exact prefix-word and gap-transfer cross-check, v=0."""
from functools import lru_cache
from itertools import product
from math import comb, acos, pi
from fractions import Fraction

def prefix_valid(k, a, j):
    for i in range(len(a)-1):
        if k[i+1]:
            q = min(j-1, (k[i+1]-1)//a[i+1])
            if k[i] < (q+1)*a[i]+1:
                return False
    return True

def words(a,j):
    top=tuple(j*x+1 for x in a)
    @lru_cache(None)
    def f(k):
        if not any(k): return 1
        if not prefix_valid(k,a,j): return 0
        return sum(f(k[:i]+(k[i]-1,)+k[i+1:]) for i in range(len(a)) if k[i])
    return f(top)

def gap(a,j):
    c=a[1:]; d=len(c); dp={c:1}
    for _ in range(j-1):
        nxt={}
        for s,w in dp.items():
            for ls in product(*(range(x+1) for x in s)):
                t=tuple(c[i]+s[i]-ls[i]+(ls[i+1] if i+1<d else 0) for i in range(d))
                u=w
                for i in range(d): u*=comb(ls[i]+a[i]-1,a[i]-1)
                nxt[t]=nxt.get(t,0)+u
        dp=nxt
    return sum(dp.values())

def exponent(a):
    x,y,z=a
    r=Fraction(x*z,(x+y)*(y+z))
    return 1+pi/acos(float(r)**0.5), r

def main():
    n=0
    for m,lim,maxj in [(2,4,5),(3,3,5),(4,2,4),(5,2,3)]:
        for a in product(range(1,lim+1),repeat=m):
            for j in range(1,maxj+1):
                x,y=words(a,j),gap(a,j)
                assert x==y,(a,j,x,y)
                n+=1
    print(n,'exact word/gap comparisons passed')
    for a in [(1,1,1),(1,2,1),(2,1,1),(2,2,2),(2,1,3),(3,1,3),(2,2,6)]:
        e,r=exponent(a)
        print(a,'cos^2=',r,'exponent=',round(e,8),'first moments:',[words(a,j) for j in range(1,5)])
if __name__=='__main__': main()
