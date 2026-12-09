#!/usr/bin/env python3
"""Exact independent value-DP and two-extremizer regression checks."""
from functools import lru_cache
from itertools import product


def cap(n, b, E, s):
    return (2*s*b + (2*n-1)*s*(n-s) + E)//(2*n)


def prefix(n, b, E, k):
    return -k*(k-1)//2 + max(0, b-n+k, (2*k*b-k*(n-k)+E)//(2*n))


def balanced(n, b, T):
    return sum(max(0, T-j) for j in range(n-1)) + max(0, T+b-n+1)


def envelope(n, b, E, T):
    num = n*T+b
    a = max(0, min(n, num//(n-1)))
    z = min(n, a+1)
    return max(balanced(n,b,T), *(
        (2*k*num-(n-1)*k*k+E)//(2*n) for k in (a,z)))


def tent(n,b,E,T):
    j,q=T+1,T+b-n+1
    return balanced(n,b,T)+max(
        0,(j*(n-j)+E-2*j*max(0,-q)-2*(n-j)*max(0,q))//(2*n))


def row_dp(n,b,E,T):
    cs=[cap(n,b,E,s) for s in range(n+1)]
    @lru_cache(None)
    def f(i,last,tail):
        if i==n:
            return 0 if tail==b else -10**9
        r=n-i
        lo=max(-n,-((tail-b)//r))
        hi=min(last,cs[i+1]-tail,b-tail+n*(r-1))
        return max((max(0,x-(n-1-i)+T)+f(i+1,x,tail+x)
                    for x in range(lo,hi+1)),default=-10**9)
    return f(0,n,0)


def main():
    count=0
    for n in range(2,201):
        for b in range(n):
            for E in (0,1,n//2,n):
                c=[cap(n,b,E,s) for s in range(n+1)]
                desc=[c[i+1]-c[i] for i in range(n)]
                assert all(x>=y for x,y in zip(desc,desc[1:]))
                us=[sorted((x-j for j,x in enumerate(row)),reverse=True)
                    for row in (desc[::-1],[0]*(n-b)+[1]*b)]
                p1=p2=0
                for k,(v1,v2) in enumerate(zip(*us),1):
                    p1+=v1
                    p2+=v2
                    assert max(p1,p2)==prefix(n,b,E,k),(n,b,E,k)
                    count+=1
                for T in (0,1,n//2,n-1):
                    assert envelope(n,b,E,T)==tent(n,b,E,T),(n,b,E,T)
    assert count==10746796
    print("prefix attainment:",count)
    count=0
    for n in range(2,12):
        for b,E,T in product(range(n),range(2*n),range(-2,n+3)):
            got=row_dp(n,b,E,T)
            assert got==envelope(n,b,E,T),(n,b,E,T,got)
            if 0<=T<n:
                assert got==tent(n,b,E,T),(n,b,E,T,got)
            count+=1
    assert count==13760
    print("independent exact DP comparisons:",count)
    for n in (15,16,20,30,100):
        gains=[(w,envelope(n,w%n,0,w//n+1)-balanced(n,w%n,w//n+1))
               for w in range(n*(n-2)+1)]
        positive=[g for _,g in gains if g>0]
        print(n,len(positive),max(positive,default=0))


if __name__=="__main__":
    main()
