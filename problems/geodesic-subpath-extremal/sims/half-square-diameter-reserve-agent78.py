#!/usr/bin/env python3
"""Independent large half-square diameter deletion certificate (conditional induction)."""
from functools import lru_cache
from math import prod, comb
@lru_cache(None)
def widths(n,d):
    if d==0:return [()] if n==0 else []
    return [(x,)+v for x in range(1,n-d+2) for v in widths(n-x,d-1)]
def product(B,m):
    if not m:return 1
    if B<m:return 0
    q,r=divmod(B,m)
    return q**(m-r)*(q+1)**r

def bound(w,s):
    d=len(w);b=s-d+1
    ans=1+b+comb(b,2)
    for l in range(1,d+1):
        for j in range(0,min(l,d-l)+1):
            v=prod(w[i]*(w[i]-1) for i in range(j))*prod(w[j:l])
            if not v:continue
            z=0
            for e in (0,1):
                for f in (0,1):
                    reserve=max(0,d-l-int(bool(f or (j==l and e))))
                    z+=product(s-reserve,j+l+e+f)
            if j==l: assert v%2==0;v//=2
            ans+=v*z
    return ans

def T(n):
    t=n%3;k=(n-(6,10,8)[t])//3
    return ((121,529,253)[t]*3**k+66*k+(-9,31,11)[t])//4

def main():
    actual=[]
    for n in range(20,31):
        U=[];count=0
        for r in range(10,n//2+1):
            s=n-r
            V=max(bound(w,s) for d in range(9,r) for w in widths(r-1,d) if w[0]==1)
            for d in range(9,r):
                for w in widths(r-1,d):
                    z=bound(w,s)
                    if w[-2:]==(1,1):z=min(z,V)
                    U.append((z,r,d,w));count+=1
        cap=max(U)[0];gap=T(n)-T(n-1)
        assert cap<gap
        print(n,count,cap,gap,'PASS');actual.append(cap)
    assert actual==[56,111,213,401,758,1413,2898,5573,11494,21956,43862]
if __name__=='__main__':main()
