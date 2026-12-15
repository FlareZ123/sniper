#!/usr/bin/env python3
"""Exhaustive integer enumeration of the near-balanced exact-minimum family.
The graph and classification steps are in prime-dense-exception-agent43.md.
"""
import argparse,json
from math import isqrt
from collections import defaultdict

def prime_sieve(n):
    p=bytearray(b'\x01')*(n+1)
    if n>=1:p[:2]=b'\x00\x00'
    else:p[0]=0
    for i in range(2,isqrt(n)+1):
        if p[i]:p[i*i:n+1:i]=b'\x00'*((n-i*i)//i+1)
    return p

def cases(limit):
    isp=prime_sieve(limit)
    found=defaultdict(list)
    for m in range(4,isqrt(limit)+2,2):
        if 3*m*m-2*m+1>limit:break
        nmax=min((limit+m-1)//(3*m-1),m+6+isqrt(24*m-8))
        for n in range(m,nmax+1,2):
            S=m+n;p=3*m*n-S+1
            if S%6 or (n-m)**2>=12*S-44 or m*n<3*S-6 or p==157 or not isp[p]:continue
            D=S-1;K=2*m*n
            assert p%6==1 and D%6==5 and (p+D)%3==0
            assert K==2*(p+D)//3
            assert 3*D*D+2*D+3-4*p==3*(m-n)**2
            assert 3*(D-6)**2+2*(D-6)+3-4*p==3*((m-n)**2-12*S+44)
            assert 3*D*D+2*D+3>=4*p
            assert 3*(D-6)**2+2*(D-6)+3<4*p
            assert 4*K<=3*(p+1)
            if m==n:
                h=m-1
                assert h%6==5 and p==3*h*h+4*h+2
                assert 3*(p+1)>4*K
            found[p].append((m,n,K))
    assert all(len({x[2] for x in v})==1 for v in found.values())
    return dict(sorted(found.items()))

OLD={13,19,31,37,43,61,67,73,79,97,103,109,127,139,151,157,163,199,211,223,283,331,349,397,409,499,619,643,739,829,919,937,367,379,439,463,487,523,547,607,613,631,1009,2017,2137,2833}
if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--limit",type=int,default=10**6)
    ap.add_argument("--json",action="store_true")
    args=ap.parse_args()
    if args.limit<2:raise ValueError("limit must be >=2")
    f=cases(args.limit)
    if args.limit==10**6:
        assert len(f)==1023 and sum(map(len,f.values()))==1023
        assert len(set(f)&OLD)==11 and len(set(f)-OLD)==1012
        for L,num in [(1000,12),(10000,50),(100000,226)]:
            assert sum(p<=L for p in f)==num
    assert 2**7>2*5**2+5+1
    # Inductive semilinear exclusion: difference 2h^2-3h-2>0 for h>=5.
    for h in range(5,1000):
        assert 2*(2*h*h+h+1)-(2*(h+1)**2+(h+1)+1)==2*h*h-3*h-2>0
    if args.json:print(json.dumps(f,indent=2))
    else:print(f"PASS: {len(f)} prime instances through {args.limit}, {len(set(f)-OLD)} outside former 46-case table")
