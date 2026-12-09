"""Exact integer checks for Agent 51's progression collision theorem."""
from math import gcd, isqrt

def ceil_sqrt(n):
    k = isqrt(n)
    return k + (k*k < n)

def first_direct(a, d):
    seen = set()
    n = 0
    while True:
        n += 1
        for r in range(1, n+1):
            v = r*a + d*(r*(n-r) + r*(r-1)//2)
            if v in seen:
                return n
            seen.add(v)

def first_formula(a, d):
    g = gcd(a, d)
    A, q = a//g, d//g
    best = 1+q+A+q*(q-1)//2
    m = 1
    while True:
        h = m*q
        C = m*A+h*(h-1)//2
        if h+ceil_sqrt(4*C) >= best:
            break
        for r in range(1, best-h):
            for u in range(best-h-r):
                val = C+h*u
                if val % r == 0:
                    best = min(best, r+val//r+h+u)
        m += 1
    return best

def main():
    for a in range(1, 256):
        s = ceil_sqrt(4*a)
        r = next(r for r in range(1,s//2+1) if r*(s-r)>=a)
        e = r*(s-r)-a
        assert s+1+e <= 2+ceil_sqrt(4*(2*a+1)), a
    print("PASS 255 finite comparison cases")
    for a in range(1,101):
        for d in range(1,16):
            n = first_direct(a,d)
            assert first_formula(a,d)==n, (a,d,n)
            g=gcd(a,d)
            A,q=a//g,d//g
            assert n>=q+ceil_sqrt(4*(A+q*(q-1)//2))
    print("PASS 1500 direct progression first-collision cases")
    for a in range(1,501):
        n = first_direct(a,1)
        f = min((r+1)*((a+r-1)//r)+r-1
                for r in range(1,ceil_sqrt(a)+1))
        assert f==a+n-2, (a,n,f)
    print("PASS 500 exact unit-gap extremal cases")

if __name__=="__main__":
    main()
