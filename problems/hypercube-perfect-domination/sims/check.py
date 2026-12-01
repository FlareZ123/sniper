#!/usr/bin/env python3
"""Exact corroboration of the analytic PDS theorem and packing constructions."""
from itertools import product, combinations
from collections import Counter
from math import comb

def projective(r):
    return [v for v in product(range(3), repeat=r) if any(v) and next(x for x in v if x)==1]

def signed_subcubes():
    H=projective(3)
    assert len(H)==13
    assert all(sum(h[i]*h[j] for h in H)%3==0 for i in range(3) for j in range(3))
    patterns=[x for x in product((1,2),repeat=13) if all(sum(x[i]*H[i][j] for i in range(13))%3==0 for j in range(3))]
    assert len(patterns)==288
    patterns += [tuple(sum(a[j]*h[j] for j in range(3))%3 for h in H) for a in product(range(3),repeat=3) if any(a)]
    assert Counter(p.count(0) for p in patterns)=={0:288,4:26}
    assert all(sum(x*y!=0 and x!=y for x,y in zip(p,q))>=3 for p,q in combinations(patterns,2))
    U=set()
    for p in patterns:
        for x in range(1<<13):
            if all(a==0 or a==1+((x>>i)&1) for i,a in enumerate(p)):
                assert x not in U;U.add(x)
    return U

def verify_pds_and_packing(U,n,expected):
    k=lambda x:sum((x^(1<<j)) in U for j in range(n))
    assert all(k(x)==1 for x in range(1<<n) if x not in U)
    S={x for x in U if x.bit_count()%2==0}
    L={x for x in range(1<<n) if x.bit_count()%2==1 and sum((x^(1<<j)) in S for j in range(n))==1}
    assert len(L)==expected
    return len(S),len(L),Counter(k(x) for x in U)

def check_arithmetic():
    # Counts of components with codimensions 13,9,7 are independent of n>=13.
    candidates=[]
    for r in range(17):
        for s in range(52):
            left=8192-512*r-160*s
            if left<0 or left%14:continue
            t=left//14;M=t+16*s+64*r
            if M<704:candidates.append((t,s,r,M))
    assert sorted(candidates)==[(368,19,0,672),(400,13,1,672),(432,7,2,672),(448,12,0,640),(464,1,3,672),(480,6,1,640),(512,0,2,640),(528,5,0,608)]
    for t,s,r,M in candidates:
        if r:
            assert 64*s+384*(r-1)<896
        elif s%2:
            assert min(1+l+comb(l,2)+comb(9-l,2) for l in range(10))==21
            assert s<21
        else:
            assert (t,s)==(448,12)
            b=16*s;V=8192
            assert 138*t*t+18*b*b+36*t*b > V*(-3*t+18*b)
    for j in range(0,128):
        x=j-5
        value=(8*x*x-47-15*(-1)**j)*x*x+18*(2-x)**2+36*x*(2-x)
        if j%2==0:assert value==8*(x*x-1)*(x*x-9)>=0
        else:assert value==2*(4*x*x-9)*(x*x-4)>=0
    for j in range(128):
        ell=2*(j-4)**2-5-3*(-1)**j
        assert (ell<0)==(j==4)

def main():
    check_arithmetic()
    U=signed_subcubes();assert len(U)==704
    print('Q13:',verify_pds_and_packing(U,13,3744))
    U14=U|{x+(1<<13) for x in U};assert len(U14)==1408
    print('Q14:',verify_pds_and_packing(U14,14,7776))
    print('PASS: all component counts, sign construction, 8192/16384 vertices, Fourier polynomials')
if __name__=='__main__':main()
