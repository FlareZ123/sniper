from collections import Counter
from functools import lru_cache
from math import factorial, gcd, comb, prod
from fractions import Fraction

@lru_cache(None)
def partitions(n, lo=1):
    if n==0: return ((),)
    return tuple((d,)+p for d in range(lo,n+1) for p in partitions(n-d,d))

@lru_cache(None)
def z(p):
    return prod(d**a*factorial(a) for d,a in Counter(p).items())

def power(p,m):
    return tuple(sorted(l//gcd(l,m) for l in p for _ in range(gcd(l,m))))

def choose(n,k): return comb(n,k) if 0<=k<=n else 0

npairs=ncoeff=0
for n in range(3,13):
    M=factorial(n); P=partitions(n); K=8
    totals=[0]*(K+1)
    for a in P:
        ap=[power(a,j) for j in range(1,K+1)]
        for b in P:
            bp=[power(b,j) for j in range(1,K+1)]
            c=[0]*(K+1); poly=[1]+[0]*K
            for j in range(1,K+1):
                f=z(ap[j-1]) if ap[j-1]==bp[j-1] else 0
                q=f-sum(d*c[d] for d in range(1,j) if j%d==0)
                assert q>=0 and q%j==0
                c[j]=q//j
                poly=[sum(poly[k-j*i]*choose(c[j],i) for i in range(k//j+1)) for k in range(K+1)]
            w=(M//z(a))*(M//z(b))
            for k in range(K+1): totals[k]+=w*poly[k]
            npairs+=1
    assert all(t%(M*M)==0 for t in totals)
    T=[t//(M*M) for t in totals]
    assert T[:3]==[1,1,len(P)-1]
    for k in range(3,min(K,M-1)+1):
        R=Fraction(totals[k],choose(M,k))-1
        pt=sum((Fraction((M//z(p))**2*choose(z(p),k),choose(M,k)) for p in P if p!=(1,)*n),Fraction(0))
        assert R>=pt
        s=k-2
        central=sum((Fraction(z(p),M)**s for p in P if p!=(1,)*n),Fraction(0))
        support=sum((Fraction(sum(z(p)**s for p in partitions(j,2)),prod(range(n-j+1,n+1))**s) for j in range(2,n+1)),Fraction(0))
        assert central==support
        ncoeff+=1
    print('orbit',n,T[:5])
print('orbit checks',npairs,ncoeff)

nchecks=nmax=0
for n in range(1,25):
    P=partitions(n); M=factorial(n)
    for m in range(1,25):
        D=[d for d in range(1,n+1) if m%d==0]
        dp=[1]+[None]*n
        for d in D:
            dp2=[None]*(n+1)
            for t in range(n+1):
                vals=[d**a*factorial(a)*dp[t-d*a] for a in range(t//d+1) if dp[t-d*a] is not None]
                if vals: dp2[t]=min(vals)
            dp=dp2
        assert dp[n] is not None
        best=M//dp[n]; attained=False
        for p in P:
            pp=power(p,m)
            assert z(pp)%z(p)==0
            r=z(pp)//z(p)
            assert r<=best,(n,m,p,r,best)
            if r==best:
                attained=True
                if n>=3 and len(D)>1: assert pp==(1,)*n
            nchecks+=1
        assert attained
        nmax+=1
print('power checks',nchecks,nmax)
