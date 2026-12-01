#!/usr/bin/env python3
"""Finite negative ordinary/shifted Hankel forms for Class 2.
The high-precision orthogonalizer proposes integer coefficients only. The final
certificate uses exact integer outward rounding; it does not trust approximate
arithmetic, orthogonality, or an approximate pivot sign.
"""
from math import gcd
from hashlib import sha256
import argparse

def moments_interval(a, b, N, digits):
    """Integer intervals containing 10**digits P_n(a/b), n=0..N."""
    scale = 10**digits
    lo = hi = [scale]
    moments = [(scale, scale), (scale, scale)]
    A = [a**k for k in range(N+1)]
    B = [b**k for k in range(N+1)]
    for n in range(1, N):
        tl, th = sum(lo), sum(hi)
        pl = ph = 0
        wl, wh = [], []
        for k in range(n+1):
            wl.append(pl + A[k]*(tl-pl)//B[k])
            wh.append(ph + (A[k]*(th-ph)+B[k]-1)//B[k])
            if k < n:
                pl += lo[k]
                ph += hi[k]
        lo, hi = wl, wh
        moments.append((sum(lo), sum(hi)))
    return moments[:N+1]

def propose(moments, shift, degree, digits, coeff_digits):
    """Deterministic high-precision proposal, not part of proof of sign."""
    import mpmath as mp
    with mp.workdps(digits):
        z = [(mp.mpf(l)+mp.mpf(h))/2 for l,h in moments[shift:]]
        prev = None
        hprev = None
        c, cprev = [mp.mpf(1)], []
        for k in range(degree):
            h = z[k]
            assert h != 0
            beta = h/hprev if k else mp.mpf(0)
            alpha = z[k+1]/h + (c[-2] if k else 0)
            nz = [z[j+1]-alpha*z[j]-(beta*prev[j] if k else 0)
                  for j in range(len(z)-1)]
            nc = [mp.mpf(0)]+c
            for j,x in enumerate(c):
                nc[j] -= alpha*x
            for j,x in enumerate(cprev):
                nc[j] -= beta*x
            prev,z,hprev,cprev,c = z,nz,h,c,nc
        factor = mp.mpf(10)**coeff_digits
        out = [int(mp.nint(x*factor)) for x in c]
        assert len(out) == degree+1 and out[-1] == 10**coeff_digits
        return out

def check(moments, c, shift):
    """Return exact integer lower and upper bounds on scaled L[x^shift c^2]."""
    sq = [0]*(2*len(c)-1)
    for i,x in enumerate(c):
        for j,y in enumerate(c):
            sq[i+j] += x*y
    lower = upper = 0
    for k,v in enumerate(sq):
        l,h = moments[k+shift]
        lower += v*(l if v >= 0 else h)
        upper += v*(h if v >= 0 else l)
    assert lower <= upper
    return lower, upper

CASES = {
    '1/10': (1, 10, 0, 88, 350, 60),
    '1/5': (1, 5, 1, 112, 500, 60),
    '3/10': (3, 10, 1, 190, 700, 100),
    '2/5': (2, 5, 0, 412, 1200, 200),
}

def run(case, read=None):
    a,b,shift,d,digits,coeff_digits = CASES[case]
    assert 0 < a < b and gcd(a,b) == 1
    p = moments_interval(a,b,2*d+shift,digits)
    for i,(num,den) in enumerate([(1,1),(1,1),(2,1),(5*b+a,b),
                                 (15*b*b+6*a*b+3*a*a,b*b)]):
        assert p[i][0]*den <= num*10**digits <= p[i][1]*den
    if read:
        with open(read) as f:
            c = [int(line) for line in f]
        assert len(c) == d+1 and c[-1] == 10**coeff_digits
    else:
        c = propose(p,shift,d,digits,coeff_digits)
    lo,hi = check(p,c,shift)
    assert hi < 0, (case, shift, d, hi.bit_length())
    digest = sha256(('\n'.join(map(str,c))+'\n').encode()).hexdigest()
    print(f'PASS q={case}, shift={shift}, degree={d}, upper magnitude bits={(-hi).bit_length()}, coefficient SHA256={digest}', flush=True)
    return c

if __name__ == '__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--case',choices=CASES,action='append')
    ap.add_argument('--write',help='write coefficient list (requires a single --case)')
    ap.add_argument('--read',help='verify supplied coefficient list using integer arithmetic only (requires single --case)')
    args=ap.parse_args()
    cases=args.case or list(CASES)
    if (args.write or args.read) and len(cases)!=1:
        ap.error('--write/--read requires one --case')
    for case in cases:
        c=run(case,args.read)
        if args.write:
            with open(args.write,'w') as f:
                f.write('\n'.join(map(str,c))+'\n')
