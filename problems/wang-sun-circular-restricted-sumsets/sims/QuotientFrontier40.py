"""Exact necessary-profile certificate; no finite-group order or rank bound."""
from collections import Counter
from functools import lru_cache
from math import comb
import argparse

def prime_factors(x):
    x = abs(x)
    factors = set()
    q = 2
    while q*q <= x:
        if x % q == 0:
            factors.add(q)
            while x % q == 0:
                x //= q
        q = 3 if q == 2 else q+2
    if x > 1:
        factors.add(x)
    return factors

@lru_cache(None)
def ap_data(r,t):
    h = t-r
    off = [(i,j) for i in range(r) for j in range(t)
           if not (r-1 <= i+j <= t-1 or -h <= i-j <= 0)]
    rc = Counter(i for i,j in off)
    cc = Counter(j for i,j in off)
    rows = sorted(rc[i] for i in range(r))
    cols = sorted(cc[j] for j in range(t))
    multiplicity = max([0]+list(Counter(i+j for i,j in off).values())
                           +list(Counter(i-j for i,j in off).values()))
    return rows,cols,multiplicity

def mincost(degrees,total,cap):
    value = 0
    for k in degrees:
        x = min(total,cap)
        value += k*x
        total -= x
    assert total == 0
    return value

def offlower(r,t,m,n,ma,mb,f):
    zr = max(0,f+2-t)
    zt = max(0,f+2-r)
    return (max(0,(t-f)*(m-r),m-r-zr*(ma-1))
            +max(0,(r-f)*(n-t),n-t-zt*(mb-1)))

def capacity(total,count,other):
    ma,slack = divmod(total-3,other)
    ma += 2
    limit = count*ma
    if slack <= 3:
        limit = min(limit,count*(ma-1)+slack//2+1)
    return ma,limit

def min_total_profiles(max_cap):
    best = {}
    for m in range(11,2*max_cap-9):
        for n in range(11,2*max_cap+2-m):
            for r in range(4,min(m,(n-3)//2)+1):
                for t in range(r,min(n,(m-3)//2)+1):
                    ma,lim_a = capacity(m,r,t)
                    mb,lim_b = capacity(n,t,r)
                    if m > lim_a or n > lim_b:
                        continue
                    W = r*(2*t-3)-(t-r)*m
                    if W < 0:
                        continue
                    h = t-r
                    if h == 0:
                        if offlower(r,t,m,n,ma,mb,2) > (r-1)*W:
                            continue
                    elif offlower(r,t,m,n,ma,mb,2*h) > (r-1)*W:
                        rows,cols,M = ap_data(r,t)
                        if mincost(rows,m-r,ma-1)+mincost(cols,n-t,mb-1) > M*W:
                            continue
                    a,b = sorted((ma,mb))
                    best[(a,b)] = min(best.get((a,b),m+n),m+n)
    return best

def frontier(best,p):
    pairs = [x for x,v in best.items() if v <= 2*p+1]
    return sorted(x for x in pairs if not any(x!=y and x[0]<=y[0] and x[1]<=y[1] for y in pairs))

def bad_primes(F,p):
    bad = set()
    for a in range(4,max(x[0] for x in F)+1):
        for b in range(a,max(x[1] for x in F)+1):
            if not any(a<=x and b<=y for x,y in F):
                continue
            d,e = a+b-2,a-1
            for c in range(1,d//2+1):
                s = d-c
                K = sum((-1)**j*comb(s,j)*comb(c,e-j)
                        for j in range(max(0,e-c),min(s,e)+1))
                if K:
                    bad.update(q for q in prime_factors(K) if q>=p)
    return sorted(bad)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-cap',type=int,default=97)
    args = parser.parse_args()
    P = [p for p in range(13,args.max_cap+1) if prime_factors(p)=={p}]
    best = min_total_profiles(args.max_cap)
    expected = {79:[79],89:[127],97:[127,409,643]}
    for p in P:
        F = frontier(best,p)
        bad = bad_primes(F,p)
        print(f'{p}: {F} bad={bad}',flush=True)
        if p <= 97:
            assert bad == expected.get(p,[]),(p,bad)
    print('Exact necessary-profile certificate passed.',flush=True)

if __name__ == '__main__':
    main()
