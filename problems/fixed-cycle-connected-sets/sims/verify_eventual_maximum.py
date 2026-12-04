"""Diagnostic only; the mathematical proof is analytic."""
from functools import lru_cache
from math import isqrt

def greedy(d):
    ans = 0
    while d:
        t = (isqrt(8*d+1)-1)//2
        ans += (1<<t)-1
        d -= t*(t+1)//2
    return ans

def check_dp(limit=10000):
    items = [(t*(t+1)//2,(1<<t)-1)
             for t in range(1,(isqrt(8*limit+1)-1)//2+1)]
    dp = [0]*(limit+1)
    for d in range(1,limit+1):
        dp[d] = max(dp[d-c]+w for c,w in items if c<=d)
        assert dp[d] == greedy(d), d
    print("Exact knapsack comparisons:", limit)

def connected_count(adj):
    n=len(adj)
    ans=0
    for s in range(1,1<<n):
        seen=s & -s
        work=seen
        while work:
            u=work & -work
            work ^= u
            reach=adj[u.bit_length()-1] & s & ~seen
            seen |= reach
            work |= reach
        ans += seen==s
    return ans

def cycle_count(adj):
    n=len(adj)
    def dfs(start,last,seen):
        ans=0
        for j in range(start+1,n):
            if adj[last]>>j&1 and not seen>>j&1:
                ans += dfs(start,j,seen|1<<j)
        if seen.bit_count()>=3 and adj[last]>>start&1:
            ans += 1
        return ans
    return sum(dfs(i,i,1<<i) for i in range(n))//2

def cone(ts, isolates):
    n=1+sum(t+1 for t in ts)+isolates
    adj=[0]*n
    def add(i,j):
        adj[i] |= 1<<j
        adj[j] |= 1<<i
    for j in range(1,n): add(0,j)
    p=1
    for t in ts:
        for j in range(p+1,p+t+1): add(p,j)
        p += t+1
    d=sum(t*(t+1)//2 for t in ts)
    assert cycle_count(adj)==d
    assert connected_count(adj)==(1<<(n-1))+n-1+sum((1<<t)-1 for t in ts)

if __name__=="__main__":
    check_dp()
    tests=0
    from itertools import combinations_with_replacement
    for k in range(5):
        for ts in combinations_with_replacement(range(1,6),k):
            if sum(t+1 for t in ts)<=12:
                for isolates in range(3):
                    cone(ts,isolates)
                    tests+=1
    print("Exact cone connected-set and cycle checks:",tests)
