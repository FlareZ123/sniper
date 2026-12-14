#!/usr/bin/env python3
"""Literal graph and restricted-correction tests, independent of bound recursion."""
from collections import Counter
from random import Random
from fractions import Fraction
from test_radical143 import rank,all_graph_intersections,all_forms,restriction_rank,null_basis,dot,apply
from constrained_rankone117 import constrained_fixed,null_alt_ar,pow2

def test(maxn=4,samples=60):
    rng=Random(11720261214);checked=0;corrections=0
    for n in range(1,maxn+1):
        for r in range(n+1):
            for m in range(n-r+1):
                d=r+2*m
                if not d:continue
                omega=[0]*r+[1<<(r+m+i) for i in range(m)]+[1<<(r+i) for i in range(m)]
                Ks=Counter(tuple(K) for K in all_graph_intersections(n,m,r))
                for h in all_forms(d,omega,rng,samples if n>=3 else 1000):
                    a=d-rank(h);s0=r-rank(h[:r]);c=rank([v&((1<<r)-1) for v in h[:r]])
                    vals=Counter()
                    for K,cnt in Ks.items():
                        if restriction_rank(h,K)<=1:vals[len(K)]+=cnt
                    for t in range(min(n,m+r)+1):
                        bd=constrained_fixed(n,d,r,t,a,s0,c)
                        assert vals[t]<=bd,('bound',n,d,r,t,h,a,s0,c,vals[t],bd)
                        checked+=1
                    # Check exact constrained corrections and their kernel events.
                    qr=sum(((h[i]>>i)&1)<<i for i in range(r))
                    E=null_basis(h,d)
                    ht=[sum(((h[i]>>k)&1)<<i for i in range(d)) for k in range(d)]
                    Ep=null_basis(ht,d)
                    count00=0;countU=0;countV=0;extra=0
                    for tail in range(1<<(2*m)):
                        q=qr|(tail<<r)
                        hp=[row^(q if (q>>i)&1 else 0) for i,row in enumerate(h)]
                        ap=d-rank(hp);sp=r-rank(hp[:r]);cp=rank([v&((1<<r)-1) for v in hp[:r]])
                        u=any(dot(q,e) for e in E);v=any(dot(q,e) for e in Ep)
                        countU+=not u;countV+=not v;count00+=(not u and not v)
                        assert cp==c-(c%2),('radical rank',h,q,c,cp)
                        assert s0<=sp<=s0+(c%2),('common kernel',h,q,s0,sp,c)
                        if sp>s0:
                            extra+=1
                            assert not u and not v and ap==a+1
                        if u and v:assert ap==a-1
                        elif u or v:assert ap==a
                        else:assert ap in (a,a+1)
                        corrections+=1
                    z=a-s0;b=r-s0-c;den=1<<(2*m)
                    assert Fraction(countU,den)==Fraction(countV,den)==pow2(-z)
                    assert pow2(-2*z)<=Fraction(count00,den)<=pow2(-2*z+min(z,b))
                    assert Fraction(extra,den)==(pow2(b-2*m) if c%2 else 0)
        print('PASS n',n,'cumulative graph cases',checked,'restricted corrections',corrections,flush=True)

if __name__=='__main__':test()
