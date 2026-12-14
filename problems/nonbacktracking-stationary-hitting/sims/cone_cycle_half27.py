"""Exact unbounded-root exclusion for the half-density cycle theorem (Agent 27).
Only Python 3 standard-library integer arithmetic; see the linked proof for
the reduction and completeness of the interval bounds.
"""
from math import isqrt
from collections import Counter

H0 = 3750
MAX_M = 7199

def ceildiv(a, b):
    return -((-a) // b)

def csqrt(a):
    if a <= 0:
        return 0
    r = isqrt(a)
    return r + (r*r < a)

def coeff(m, k):
    return (2*(k*k-6480000*m),
            84240000*m-360*k*m-3*k*k,
            16200*m*m-181440000*m+450*k*m-6*k*k,
            -16200*m*m+110160000*m-495*k*m+5*k*k,
            68850*m*m+64800000*m+945*k*m+6*k*k)

def horner(cs, x):
    v = 0
    for c in cs:
        v = v*x+c
    return v

def bound_m(cs, lo):
    d = len(cs)-1
    return ceildiv(sum(abs(cs[j])*lo**(d-j) for j in range(2,len(cs))),
                   lo**(d-1))

def roots(cs, ct):
    i = 0
    while i < len(cs)-1 and cs[i] == 0:
        i += 1
    cs = cs[i:]
    if len(cs) == 1:
        assert cs[0] != 0
        return []
    if len(cs) == 2:
        a, b = cs
        return [-b//a] if b%a == 0 and -b//a >= H0 else []
    if cs[0] < 0:
        cs = tuple(-c for c in cs)
    a, b = cs[:2]
    lo, hi = H0, None
    for it in range(15):
        M = bound_m(cs, lo)
        nl, nh = max(lo, ceildiv(-b-M,a)), (-b+M)//a
        if hi is not None:
            nh = min(nh, hi)
        if nl > nh:
            return []
        if (nl, nh) == (lo, hi):
            break
        lo, hi = nl, nh
        if hi-lo <= 10:
            break
    ct['nonempty_interval'] += 1
    ct['integer_h_tested'] += hi-lo+1
    ct['max_width'] = max(ct['max_width'], hi-lo)
    return [h for h in range(lo, hi+1) if horner(cs,h) == 0]

def main():
    ct, rr = Counter(), []
    for m in range(1, MAX_M+1):
        base, T = 6480000*m, isqrt(6480000*m)+401
        U = (84240000*m+360*T*m+3*T*T,
             16200*m*m+181440000*m+450*T*m+6*T*T,
             16200*m*m+110160000*m+495*T*m+5*T*T,
             68850*m*m+64800000*m+945*T*m+6*T*T)
        M = ceildiv(U[0]*H0**3+U[1]*H0**2+U[2]*H0+U[3],H0**4)
        lo = max(1,csqrt(ceildiv(2*base-M,2)))
        hi = min(T,isqrt((2*base+M)//2))
        ct['K_candidates'] += max(0, hi-lo+1)
        for k in range(lo, hi+1):
            for h in roots(coeff(m,k),ct):
                rr.append((m,k,h))
                print('root',rr[-1],flush=True)
        if m%1000 == 0:
            print('at',m,dict(ct),'roots',len(rr),flush=True)
    print('FINAL',dict(ct),'roots',rr,flush=True)
    assert not rr
    assert dict(ct) == {'K_candidates':3462923,'nonempty_interval':131080,
                        'integer_h_tested':2029278,'max_width':166250}

if __name__ == '__main__':
    main()
