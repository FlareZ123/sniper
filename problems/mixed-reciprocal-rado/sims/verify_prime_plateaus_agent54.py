#!/usr/bin/env python3
"""Exact replay of critical-line residual and record-slope data.
Uses the prime-group reduction of Agent15, generalized to arbitrary finite
small denominator sets. No third-party dependencies.
"""
from fractions import Fraction
from heapq import heappush, heappop
from math import gcd, isqrt, lcm, prod

ROWS = [(11, 1, 2520, 7, 9), (13, 1, 3960, 8, 11),
        (13, 2, 3960, 8, 11), (17, 1, 102960, 10, 16),
        (19, 1, 1750320, 9, 17), (19, 2, 1750320, 9, 17),
        (19, 3, 1750320, 9, 17), (23, 1, 4849845, 13, 22),
        (29, 1, 787386600, 16, 25)]
C_TABLE = [1, 1, 2, 6, 12, 60, 60, 210, 210, 2520, 2520, 3960,
           3960, 72072, 72072, 72072, 102960, 1750320, 1750320,
           2116296, 3423420, 3423420, 4849845, 137287920, 137287920,
           787386600, 787386600, 787386600, 787386600, 45668422800,
           45668422800, 45668422800, 45668422800, 45668422800,
           45668422800, 116925953760, 116925953760, 230875959600]
# C_TABLE[b-1] = C_b, b=1,...,38; C_1 is a dummy, not used.
C39 = Fraction(58075341924600, 131)

def prime(p):
    return p >= 2 and all(p % q for q in range(2, isqrt(p) + 1))

def groups(den, transferable=False):
    n = max(den); L = lcm(*den)
    for p in range(n, isqrt(n), -1):
        if not prime(p):
            continue
        js = [x // p for x in den if x % p == 0]
        if not js:
            continue
        d = lcm(*js)
        if transferable and d != 1 and d not in den:
            continue
        yield p, d, L // (p*d), js

def minimum_deficit(den, upper):
    L = lcm(*den); gps = []
    for p, d, c, js in groups(den, True):
        dist = [None] * p; dist[0] = 0; heap = [(0, 0)]
        while heap:
            h, a = heappop(heap)
            if h != dist[a]:
                continue
            for j in js:
                v = h + d//j; z = v % p
                if dist[z] is None or v < dist[z]:
                    dist[z] = v; heappush(heap, (v, z))
        assert all(v is not None for v in dist)
        gps.append((p, [c*dist[(-r*pow(c,-1,p)) % p] for r in range(p)]))
    P = prod(p for p, _ in gps); D = L//P
    bits = 1; mask = (1 << D) - 1
    for x in den:
        if any(x % p == 0 for p, _ in gps):
            continue
        w = D//x; assert D % x == 0
        while w < D:
            bits = (bits | (bits << w)) & mask; w *= 2
    for r in range(1, upper+1):
        T = L-r-sum(v[r%p] for p,v in gps)
        if T < 0:
            continue
        q, rem = divmod(T, P); assert rem == 0
        if (bits >> q) & 1:
            return r
    return None

def min_count(den, r, y):
    L = lcm(*den); T = L//y-r; inf = 10**9; gps = []
    if T < 0:
        return inf
    for p,d,c,js in groups(den):
        mx = T//c; a = (T*pow(c,-1,p))%p
        dp = [inf]*(mx+1); dp[0] = 0
        weights = [d//j for j in js if p*j > y]
        for h in range(1,mx+1):
            dp[h] = min((dp[h-w]+1 for w in weights if w <= h), default=inf)
        opts = [(h,dp[h]) for h in range(a,mx+1,p) if dp[h] < inf]
        if not opts:
            return inf
        gps.append((p,c,opts))
    P = prod(p for p,_,_ in gps); D=L//P
    T -= sum(c*opts[0][0] for _,c,opts in gps)
    if T < 0:
        return inf
    q,rem = divmod(T,P); assert rem==0
    weights = [D//x for x in den if x > y and all(x%p for p,_,_ in gps)]
    dp = [inf]*(q+1); dp[0]=0
    for h in range(1,q+1):
        dp[h] = min((dp[h-w]+1 for w in weights if w<=h),default=inf)
    for p,c,opts in gps:
        h0=opts[0][0]; new=[inf]*(q+1)
        for h,cost in opts:
            w,rem = divmod((h-h0)*c,P); assert rem==0
            for s in range(w,q+1):
                new[s] = min(new[s],dp[s-w]+cost)
        dp = new
    return dp[q]

def verify():
    # The prefix table is the previously certified Agent27/Agent15 data.
    # The only fresh computation is the denominator-set stability test.
    for b,d,C,J,p in ROWS:
        den=list(range(2,b))+list(range(b+1,b+d+1)); L=lcm(*den)
        assert L%C==0 and minimum_deficit(den,L//C)==L//C
        assert min(min_count(den,L//C,y) for y in [1]+den)==J
        den0=list(range(2,b));L0=lcm(*den0)
        assert L0%C==0 and minimum_deficit(den0,L0//C)==L0//C
        assert min(min_count(den0,L0//C,y) for y in [1]+den0)==J
        beta=Fraction(C,b)
        assert C_TABLE[b-1]==C and Fraction(C_TABLE[p-1],p)<beta
        assert all(Fraction(C_TABLE[c-1],c)>beta for c in range(p+1,39) if c!=b)
        # Agent15 proved every later beta_c strictly exceeds beta_39.
        assert C39/39>beta
        g=gcd(d,C)
        assert gcd(b,C)==1 and C>(b*b*g+1)*d
        print(f'b={b} d={d} C={C} J={J} p={p} PASS')
    print(f'{len(ROWS)} exact critical-line certificates PASS')

if __name__ == '__main__':
    verify()
