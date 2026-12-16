#!/usr/bin/env python3
"""Exact reduced finite covariance certificates from variable tridiagonal flows.

All acceptance arithmetic is integral or Fraction. The local matrix identity
is checked on the actual three translated profile classes; no floating
eigenvalues, square-root evaluations, or large dense matrices are used.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import comb
import argparse

CASES=(
    (2,8,F(49,100)),
    (4,40,F(437,1000)),
    (9,200,F(4331,10000)),
    (12,700,F(21651,50000)),
    (17,2000,F(216507,500000)),
    (24,7000,F(43301281,100000000)),
    (270,5_000_000,F(433012701893,10**12)),
)

def A(w,l,r):
    return max(0,(3*w)**2-(3*r-l)**2)**6

def support(w,l):
    c=l//3
    return range(c-w-3,c+w+4)

def p_q(w,l):
    rs=support(w,l)
    p={r:2*A(w,l,r)+A(w,l,r-1) for r in rs}
    q={r:A(w,l-1,r)+2*A(w,l-1,r-1) for r in rs}
    p={r:v for r,v in p.items() if v}
    q={r:v for r,v in q.items() if v}
    return p,q

def check_contraction(w,l):
    p,_=p_q(w,l)
    _,q=p_q(w,l+1)
    # q - N2^T diag(1/(3p)) N2 = L^T diag(2ab/(3p)) L.
    R=defaultdict(F)
    for r,v in q.items():
        R[r,r]=F(v)
    for r,v in p.items():
        a,b=A(w,l,r),A(w,l,r-1)
        assert v==2*a+b and v>0
        n2={r-1:-b,r:2*(a+b),r+1:2*a}
        d=F(2*a*b,3*v)
        assert d>=0
        for j,c in n2.items():
            if c:
                assert q.get(j,0)>0
                for k,e in n2.items():
                    if e:
                        R[j,k]-=F(c*e,3*v)
        if d:
            ls={r-1:1,r:-1,r+1:1}
            for j,c in ls.items():
                assert q.get(j,0)>0
                for k,e in ls.items():
                    R[j,k]-=d*c*e
    assert all(v==0 for v in R.values()),(w,l,"local PSD identity")
    assert sum(p.values())==sum(q.values())
    return len(p)

def profile(w,l):
    p,q=p_q(w,l)
    keys=p.keys()|q.keys()
    D=sum(p.values())
    H=sum((F((p.get(r,0)-q.get(r,0))**2,p.get(r,0)+q.get(r,0))
           for r in keys),F(0))
    return D,H,len(keys)

def count_progression(L,r):
    return (L-r)//3+1 if L>=r else 0

def sum_polynomial(L,r,fn,degree=4):
    # Newton forward differences: sum_{i=0}^{n-1} C(i,j)=C(n,j+1).
    n=count_progression(L,r)
    v=[fn(r+3*i) for i in range(degree+1)]
    ans=0
    for j in range(degree+1):
        ans+=v[0]*comb(n,j+1)
        v=[b-a for a,b in zip(v,v[1:])]
    return ans

def certify(w,L,t):
    assert w>=2 and L>=1 and 0<t<=F(1,2)
    assert 16*t*t>3
    ps=[profile(w,l) for l in range(3)]
    rows=sum(check_contraction(w,l) for l in range(3))
    def h(l): return (l+1)*(L+1-l)
    W=sum(D*sum_polynomial(L,r,lambda l:h(l)**2)
          for r,(D,H,m) in enumerate(ps))
    K=sum(F(ps[r][0]+ps[(r+1)%3][0]-ps[(r+1)%3][1],2)
          *sum_polynomial(L-1,r,lambda l:h(l)*h(l+1)) for r in range(3))
    n=sum(m*count_progression(L,r) for r,(D,H,m) in enumerate(ps))
    if L<=100:
        assert W==sum(ps[l%3][0]*h(l)**2 for l in range(L+1))
        assert K==sum(F(ps[l%3][0]+ps[(l+1)%3][0]-ps[(l+1)%3][1],2)
                      *h(l)*h(l+1) for l in range(L))
    assert 0<K<=W
    assert 16*t*t*K*K>3*W*W,(w,L,t,"insufficient margin")
    for dr,num in ((1,4),(0,6),(-1,9)):
        assert 2**(1+dr)*3**(1-dr)==num
    eps=1-K/W
    e12=(eps*10**12).numerator//(eps*10**12).denominator+1
    print(f"PASS width={w} length={L} indices={n} tau={t} "
          f"exact_local_rows={rows} energy_fraction<{e12}/10^12")
    return n,eps

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--case",type=int,choices=range(1,len(CASES)+1))
    args=parser.parse_args()
    for i,c in enumerate(CASES,1):
        if args.case is None or args.case==i:
            certify(*c)
if __name__=="__main__":
    main()
