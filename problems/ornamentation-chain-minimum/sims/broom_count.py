"""Exact labeled linear-extension counts for rooted brooms B_{d,k}."""
from functools import lru_cache
from math import factorial, comb, gamma, exp, log


def count(d, k):
    assert d >= 0 and k >= 0
    stem = [(a,b) for b in range(1,d+1) for a in range(1,b+1)]
    m = len(stem)
    pos = {p:i for i,p in enumerate(stem)}
    pred = [sum(1<<j for j,(c,e) in enumerate(stem) if j!=i and c<=a and e<=b) for i,(a,b) in enumerate(stem)]
    boundary = [1<<pos[(a,d)] for a in range(1,d+1)]
    L = d+1
    full = (1<<m)-1
    @lru_cache(None)
    def dp(mask, counts):
        if counts[-1]==k and mask==full:
            return 1
        ans=0
        for i,p in enumerate(pred):
            if not (mask>>i)&1 and mask&p==p:
                ans += dp(mask|1<<i, counts)
        for h in range(L):
            if counts[h] and (h==d or mask&boundary[h]):
                c=list(counts); c[h]-=1; c[h+1]+=1
                ans += counts[h]*dp(mask,tuple(c))
        return ans
    return dp(0,(k,)+(0,)*L)


def direct(d,k):
    """Independent labeled subset recursion on ancestor-pair poset."""
    parent = [-1]+list(range(d))+[d]*k
    ancestors=[]
    for i in range(len(parent)):
        a=set(); j=i
        while j>=0:
            a.add(j); j=parent[j]
        ancestors.append(a)
    pairs=[(u,v) for v in range(len(parent)) for u in sorted(ancestors[v]-{v})]
    pred=[sum(1<<j for j,(x,y) in enumerate(pairs) if j!=i and x in ancestors[u] and y in ancestors[v]) for i,(u,v) in enumerate(pairs)]
    full=(1<<len(pairs))-1
    @lru_cache(None)
    def dp(mask):
        if mask==full:return 1
        return sum(dp(mask|1<<i) for i,p in enumerate(pred) if not (mask>>i)&1 and mask&p==p)
    return dp(0)


def source_d2(k):
    return sum(factorial(k)//factorial(k-q)*factorial(3*k-q)//(2**q*6**(k-q)) for q in range(k+1))


def asymptotic(d,k):
    L=d+1
    m=d*(d+1)//2
    alpha=sum((L-a)/a for a in range(1,d+1))
    C=1.
    for a in range(1,d+1):
        b=(L-a)/a
        C*=gamma(b)/(a*factorial(d-a)*comb(L,a)**b)
    N=m+k*L
    from math import lgamma
    scaled=exp(log(count(d,k))+k*log(factorial(L))-lgamma(N+1)+alpha*log(k))
    return alpha,C,scaled,scaled/C


if __name__=='__main__':
    import sys
    sys.setrecursionlimit(10000)
    for d in range(5):
        for k in range(5):
            if d*(d+1)//2+k*(d+1)<=25:
                assert count(d,k)==direct(d,k),(d,k)
    for k in range(12):
        assert count(2,k)==source_d2(k),k
    print('independent labeled-subset checks and source d=2 checks passed')
    for d in range(5):
        print('d',d,'k=0..4',[count(d,k) for k in range(5)])
    for d, ks in [(1,[10,20,40]),(2,[10,20,40,80]),(3,[5,10,20,30])]:
        for k in ks: print('asymptotic',d,k,asymptotic(d,k))
