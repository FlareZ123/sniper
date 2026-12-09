"""Exact rational finite reduction for sharp metabelian order threshold.
No finite-group search; every residue field and module length is bounded
by the inequalities in im-results/sharp-order-threshold-agent19.md.
Run: python3 sims/sharp_order_threshold_agent19.py
"""
from fractions import Fraction as F
from functools import lru_cache

assert 3**63 < 2**100 < 3**64
assert 3**146 < 5**100
BLO, BHI, V4, V5 = 63, 64, 126, 146

def cost3(j):
    return 100*(j+j*j//4)+BHI

@lru_cache(None)
def other_rates(cap, over):
    ans = F(0)
    for j in range(1, cap//V5+1):
        ans = max(ans, (2 if over else 1)*
                  (1+F(j*j//4,j)+F(BHI,j*V5)))
    for j in range(1, cap//V4+1):
        ans = max(ans, (F(3,2) if over else 1)*
                  (1+F(j*j//4+1,j)))
    return ans

@lru_cache(None)
def q3_dp(cap, units, limit4):
    # units is integral budget in multiples of 1/2 or 1.
    # Enumerate exact q=3 weights by ordinary unbounded knapsack;
    # exceptional length-four type is bounded if limit4>=0.
    dp = [None]*(units+1)
    dp[0] = 0
    for j in range(1, cap+1):
        if j == 4 and limit4 >= 0:
            old = dp[:]
            for k in range(units+1):
                for a in range(1,min(limit4,k//j)+1):
                    if old[k-a*j] is not None:
                        v = old[k-a*j]+a*cost3(j)
                        if dp[k] is None or v > dp[k]:
                            dp[k] = v
        else:
            for k in range(j,units+1):
                if dp[k-j] is not None:
                    v = dp[k-j]+cost3(j)
                    if dp[k] is None or v > dp[k]:
                        dp[k] = v
    return tuple(dp)

@lru_cache(None)
def residual(budget, cap, over, limit4=-1):
    assert budget >= 0 and cap >= 0
    unit = 50 if over else 100
    r = other_rates(cap,over)
    minnon = 73 if over else 126
    dp = q3_dp(cap//100,budget//unit,limit4)
    best = F(0)
    for k,v in enumerate(dp):
        if v is None:
            continue
        rem = budget-k*unit
        best = max(best, v+(r*rem if rem >= minnon else 0))
    return best # hundredths of log_3 order

def largest_other(hi):
    candidates = [hi*(1+F(j*j//4+1,j))
                  for j in range(1,hi//V4+1)]
    candidates += [hi*(1+F(j*j//4,j))+BHI
                   for j in range(1,hi//V5+1)]
    return max(candidates,default=F(0))

def verify(n):
    target = 100*(n+n*n//4)+BLO
    Y = 100*(n+1)
    worst = {}
    for over in (False,True):
        K = Y-(BLO if over else 0)
        vals = []
        for t in range(1,n):
            budget = K-100*t
            T = min(100*t,budget)
            limit4 = 1 if (n,t,over)==(9,4,True) else -1
            ub = cost3(t)+residual(budget,T,over,limit4)
            ub -= BLO if over else 0
            vals.append((F(target)-ub,t))
        worst["3-over" if over else "3-fit"] = min(vals)

        vals = []
        # Every non-q=3 maximal weight t is strictly below K/100.
        # Cover the full interval by closed cells, even endpoints.
        for lo in range(V4,K):
            hi = lo+1
            budget = K-lo
            T = min(hi,budget)
            ub = largest_other(hi)+residual(budget,T,over)
            ub -= BLO if over else 0
            vals.append((F(target)-ub,lo))
        worst["other-over" if over else "other-fit"] = min(vals)
    return worst

if __name__ == "__main__":
    # Exceptional three q=3 length-four factors: at most one other,
    # whose weight is <= 10-.63-8, and its cost <= twice its weight.
    assert 3*cost3(4)+2*(1000-BLO-800) < 100*(9+9*9//4)+BLO
    # Counterexample immediately below the threshold.
    assert 3**8 < 4**7 < 3**9 and 3*4**19 > 2*3**24
    # Strictly positive exact endpoint inequalities for the analytic tail.
    X = F(22)
    assert 7*X*X/128-7*X/16-F(33,8)-8*X*X/(X-4)**2 > 0
    assert X*X/20-X/2-F(7,3) > 0
    assert 3*X*X/40-X-F(13,3) > 0
    assert X*X/16-X-3 > 0
    for n in range(9,22):
        z = verify(n)
        assert all(v[0] > 0 for v in z.values()), (n,z)
        print(n, " ".join(f"{k}:{v[0]/100}@{v[1]}" for k,v in z.items()))
    print("PASS: strict finite exclusions for n=9,...,21; tail analytic.")
