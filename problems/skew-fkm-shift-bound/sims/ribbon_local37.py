from fractions import Fraction as F
from itertools import product
from math import factorial, prod
import random


def rising(m,k):
    return prod(range(m+1,m+k+1))


def groups(a,mask):
    out=[]; m=k=0
    for i,x in enumerate(a):
        m+=x; k+=1
        if i==len(a)-1 or mask>>i&1:
            out.append((m,k)); m=k=0
    return out


def weight(gs):
    m=sum(x for x,k in gs); k=sum(k for x,k in gs)
    z=F(factorial(k-1)*prod(rising(x,h) for x,h in gs), rising(m,k)*prod(factorial(h-1) for x,h in gs))
    off=0
    for x,h in gs[:-1]:
        off+=h; z*=F(off+1,off)
    return z


def odds_dp(gs):
    dp=[(F(1),F(0))]
    for j in range(1,len(gs)+1):
        ev=od=F(0)
        for i in range(j):
            v=weight(gs[i:j]); e,o=dp[i]
            if (j-i-1)%2: e,o=o,e
            ev+=v*e; od+=v*o
        dp.append((ev,od))
    return dp[-1]


def odds_brute(a,D):
    # Independently use original factorials, explicit labels of selected boundaries.
    n=sum(a)+len(a); fine=groups(a,D)
    hD=prod(factorial(k-1) for m,k in fine)
    MD=factorial(n)//prod(factorial(m+k) for m,k in fine)
    ev=od=F(0); C=D
    while True:
        coarse=groups(a,C); MC=factorial(n)//prod(factorial(m+k) for m,k in coarse)
        B=prod(factorial(m) for m,k in coarse)//prod(factorial(m) for m,k in fine)
        d=1; off=0
        for i in range(len(a)-1):
            off+=1
            if C>>i&1: off=0
            else: d*=off+(D>>i&1)
        v=F(MC*B*d,MD*hD)
        if (D^C).bit_count()%2: od+=v
        else: ev+=v
        if C==0:break
        C=(C-1)&D
    return ev,od


def edge(g,h):
    u,k=g; v,l=h
    return F(factorial(k+l-1)*rising(u,k)*rising(v,l),factorial(k-1)*factorial(l-1)*rising(u+v,k+l))


def max_load(a):
    n=len(a); pref=[0]
    for x in a: pref.append(pref[-1]+x)
    def g(i,j):return pref[j]-pref[i],j-i
    best={}
    for j in range(1,n+1):
        for i in range(j):
            best[i,j]=max((best[h,i]+edge(g(h,i),g(i,j)) for h in range(i)),default=F(0))
    return max(best[i,n] for i in range(n))


def exact_test(a):
    q=len(a)-1
    mx=max_load(a); brute=F(0); mxodd=F(0)
    for D in range(1<<q):
        gs=groups(a,D)
        brute=max(brute,sum((edge(g,h) for g,h in zip(gs,gs[1:])),F(0)))
        ev,od=odds_dp(gs)
        assert (ev,od)==odds_brute(a,D),(a,D,(ev,od),odds_brute(a,D))
        mxodd=max(mxodd,od)
    assert mx==brute
    if mx<=F(2,5): assert mxodd<1
    return mxodd


def main():
    count=0
    for l in range(1,6):
        for a in product(range(3),repeat=l):exact_test(a); count+=1
    rng=random.Random(3709)
    for _ in range(100):exact_test([rng.randrange(16) for _ in range(rng.randrange(2,8))]);count+=1
    print('PASS',count,'independent factorial/DP and max-load comparisons')
    for q in range(2,10):
        a=[1]; L=5*(q+1)
        while len(a)<=q:a.append(L*(1+sum(a)))
        assert a[1]<5*q*(q+1)*(a[0]+1)
        assert max_load(a)<=F(2,5)
        m=max(odds_dp(groups(a,D))[1] for D in range(1<<q))
        assert m<1
        b=[10,10]; L=30*(q+1)
        while len(b)<=q:b.append(L*(1+sum(b)))
        assert max_load(b)<=F(2,5)
        v=max(odds_dp(groups(b,D))[1] for D in range(1<<q))
        assert v<1
        print('q',q,'superincreasing odd load',float(m),'balanced pair',float(v))

if __name__=='__main__':main()
