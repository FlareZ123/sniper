#!/usr/bin/env python3
"""Exact replay of odd-core correlated unit-packing exclusions.

Usage: python odd_unit_sampling_agent3.py [path/to/unit-sampling-certs-agent3.json]
Only the Python standard library is needed; no optimizer is trusted.
"""
from functools import lru_cache
from math import comb, lcm
from fractions import Fraction
from pathlib import Path
import json
import sys


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def profile(h, m, kind):
    K = (h + 1) // 2
    assert h % 2 == 1 and 13 <= h <= 23
    assert kind in ('matching', 'path', 'loop')
    z = {'matching': 0, 'path': 3, 'loop': 1}[kind]
    r = m - {'matching': 0, 'path': 2, 'loop': 1}[kind]
    w = h - 2*r - z
    q = K-m
    assert 0 <= r and 0 <= w and 0 <= q
    return r, z, w, q


def certificate(h, m, kind, samples, lam):
    r, z, w, q = profile(h, m, kind)
    den = []
    for p, s, a in samples:
        assert 0 <= p <= r and 0 <= s <= w and p+s > q and a > 0
        den.append(C(r,p)*C(w,s)*(p+s-q))
    assert samples and len(set((p,s) for p,s,a in samples))==len(samples)
    L = lcm(*den)
    coef = [a*(L//d) for (p,s,a),d in zip(samples,den)]
    target = L*sum(a for p,s,a in samples)
    vals = []
    option_count = 0
    for paired in (1,0):
        A=w-(1-paired); B=r-paired
        # All slots get a distinct rank label t in 2,...,h+1.
        opt = [None]*(h+2)
        for a in range(A+1):
            for b1 in range(B+1):
                for b2 in range(B-b1+1):
                    for f in range(z+1):
                        b=b1+b2
                        d=a+b1+2*b2+f+paired
                        if d < (2 if paired else 3): continue
                        counts=[]
                        for p,s,alpha in samples:
                            P=p-paired; S=s-(1-paired)
                            if f>=2 or (paired and f): v=0
                            else:
                                v=C(A-a,S-a)*C(B-b,P-b)
                                if not paired and not f:
                                    v+=a*C(A-a,S-a+1)*C(B-b,P-b)
                                    v+=b1*C(A-a,S-a)*C(B-b,P-b+1)
                            counts.append(v)
                        delta=a if paired else -(b1+2*b2)
                        score=sum(c*v for c,v in zip(coef,counts))+L*lam*delta
                        cap=min(h+1,C(d,2)+paired)
                        for t in range(2,cap+1):
                            if opt[t] is None or score>opt[t]:opt[t]=score
                        option_count+=1
        vals.append(opt)
    @lru_cache(None)
    def dp(i,np,ns):
        if i==h:return 0 if (np,ns)==(2*r,w) else None
        cand=[];t=i+2
        for k,np2,ns2 in ((0,np+1,ns),(1,np,ns+1),(2,np,ns)):
            if np2>2*r or ns2>w or i+1-np2-ns2>z:continue
            v=0 if k==2 else vals[k][t]
            if v is None:continue
            u=dp(i+1,np2,ns2)
            if u is not None:cand.append(u+v)
        return max(cand) if cand else None
    bound=dp(0,0,0)
    assert bound is not None and bound<target,(h,m,kind,bound,target)
    return Fraction(bound,target),option_count


def main():
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('unit-sampling-certs-agent3.json')
    certs=json.loads(path.read_text())
    expected=set()
    for h in range(13,24,2):
        K=(h+1)//2
        for kind in ('matching','path','loop'):
            start=2 if kind=='path' else 1
            end=(K+1+int(kind=='path'))//2
            allowed=3 if kind!='path' or h==13 else 4
            expected.update((h,m,kind) for m in range(max(start,allowed+1),end+1))
    actual=set();options=0;worst=Fraction(0)
    for h,m,kind,samples,lam in certs:
        key=(h,m,kind)
        assert key not in actual;actual.add(key)
        bound,n=certificate(h,m,kind,samples,lam)
        options+=n;worst=max(worst,bound)
        print(h,m,kind,str(bound),f'{float(bound):.9f}')
    assert actual==expected,(expected-actual,actual-expected)
    print('PASS',len(actual),'profiles;',options,'local options; worst',worst)


if __name__=='__main__':main()
