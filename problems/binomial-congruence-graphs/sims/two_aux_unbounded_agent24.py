#!/usr/bin/env python3
"""Direct numerical-semigroup checks of the two-auxiliary circular-arc construction."""
from math import gcd

def params(k):
    t=k;h=2*t;M=t*(k-1)+1;m=h*M;n=m+1;u=t
    a=h*(m-t+1);b=h*(m+t);D=m*n-u*(m+n)
    return t,h,M,m,n,a,b,D

def direct(D,a,b,m,n,r,s):
    residual=D-a*r-b*s
    if residual<0:return False
    return residual>=n*(residual%m)

def arc_mask(t,M,r):
    return sum(1<<(((t-1)*r+i)%M) for i in range(r+1))

def check(k):
    t,h,M,m,n,a,b,D=params(k)
    assert gcd(m,n)==1 and 0<a<b and D>0 and D//a<M
    masks=[arc_mask(t,M,r) for r in range(M)]
    assert all(masks[r]&masks[s]==0 for r in range(k) for s in range(r+1,k))
    edges=0
    for r in range(M):
        for s in range(M):
            v=direct(D,a,b,m,n,r,s)
            assert v==(masks[r]&masks[s]==0),(k,r,s)
            assert v==direct(D,a,b,m,n,s,r) and (r!=s or not v),(k,r,s)
            edges+=v
    return M*M,edges//2,D+1

if __name__=='__main__':
    count=edges=0
    for k in range(3,31):
        x,y,e=check(k);count+=x;edges+=y
        print(k,e,x,y)
    print('PASS',count,'ordered valuation pairs;',edges,'edges')
