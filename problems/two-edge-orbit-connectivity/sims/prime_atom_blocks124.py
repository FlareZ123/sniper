#!/usr/bin/env python3
"""Exact arithmetic reproduction of the block-profile theorem; no external packages."""
from math import isqrt
import json

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]
def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def rows(a,r):
    for b in divisors(a)[1:-1]:
        c=a//b
        for t in divisors(r):
            l=r//t
            if t>b or l>=c:
                continue
            for M in range(l,c):
                if b*l%M:
                    continue
                s=b*l//M
                if not t<=s<=b:
                    continue
                q=c-1-M
                h=s-t
                qo=c*M%2==0 and (q==0 or c%(q+1)==0 or M<=q*(q-1))
                po=h==0 or s%h==0 or all(p<=h for p in divisors(t) if prime(p))
                yield dict(profile=[b,c,t,l,M,s], quotient_ok=qo, pair_ok=po)
if __name__=="__main__":
    result={}
    for a,r in [(262,215),(266,207),(268,203),(272,195),(276,187)]:
        rr=list(rows(a,r))
        assert not any(z["quotient_ok"] and z["pair_ok"] for z in rr)
        result[str(a)]=rr
    assert prime(739) and all(n%p for n,p in [(175560,23),(271*270*272,13),(23*22*24,17),(495766656000,17),(244823040,17)])
    print(json.dumps(result,indent=2))
