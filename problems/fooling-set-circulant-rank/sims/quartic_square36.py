#!/usr/bin/env python3
"""Universal odd r*p^4*q^2 rank certificate, exact integer coefficients."""
from fixed_exponent_rank36 import requirements, weights, power, rank, positive, subst
from square_square36 import con, var, add, sub, mul
from subprocess import run
from math import comb
from functools import lru_cache
import sys

EX=(1,4,2)
B,R=requirements(EX)
data=f'{len(B)} {len(R)}\n'+''.join(f'{len(r)} '+' '.join(map(str,r))+'\n' for r in R)
M=list(map(int,run([sys.argv[1]],input=data,text=True,capture_output=True,check=True).stdout.split()))
assert len(B)==30 and len(R)==277 and len(M)==len(set(M))==11576
p,q,z=map(var,range(3))
E=power(p,4);F=power(q,2)
tests_run=0

@lru_cache(None)
def mon(i,j,D,lo,hi):
    """Expand p^i q^j on q=L*(1-t)+U*t, homogenizing to degree D."""
    L=dict(lo);U=dict(hi);P={}
    for h in range(j+1):
        coeff=mul(con(comb(j,h)),power(L,j-h),power(U,h),power(p,i))
        for k in range(D-j+1):
            for e,c in coeff.items():
                ex=(e[0],h+k,0)
                P[ex]=P.get(ex,0)+c*comb(D-j,k)
    return P

def bern(P,D,lo,hi):
    # The second exponent is now a Bernstein index. Shift only p.
    assert all(k==0 for i,j,k in P)
    Q=add(*(mul(con(c),mon(i,j,D,tuple(sorted(lo.items())),tuple(sorted(hi.items()))))
            for (i,j,k),c in P.items()))
    return subst(Q,[add(p,con(3)),q,z])

def check_case(name,tests,transform):
    global tests_run
    for label,rr,tt in tests:
        w=(weights(B,[rr,p,q]) if label!='slope' else
           [sub(a,b) for a,b in zip(weights(B,[con(2),p,q]),weights(B,[con(1),p,q]))])
        D=max(j for P in w+[tt] for i,j,k in P)
        w=[transform(P,D) for P in w];t=transform(tt,D)
        for s in M:
            assert positive(sub(rank(s,w),t)),(name,label,s)
        tests_run+=len(M)
        print(name,label,len(M),'PASS',flush=True)

p0=add(p,con(3))
for region in ['largeq','smallq']:
    V,W=(E,F) if region=='largeq' else (F,E)
    def ts(r):return add(mul(r,V),W,con(-1))
    def tl(r):return add(mul(V,W),r,con(-1))
    tests=[('midlo',add(p,con(2)),ts(add(p,con(2)))),
           ('midhi',add(q,con(-2)),ts(add(q,con(-2)))),
           ('rlo',add(q,con(2)),ts(add(q,con(2)))),
           ('rmi',add(W,con(-2)),ts(add(W,con(-2)))),
           ('rhi',add(W,con(2)),tl(add(W,con(2)))),
           ('slope',con(0),con(1))]
    if region=='largeq':
        transform=lambda P,D:subst(P,[p0,add(power(p0,2),q,con(2)),z])
    else:
        transform=lambda P,D:bern(P,D,add(p,con(2)),add(power(p,2),con(-2)))
    check_case(region,tests,transform)

# q<p, hence E>F. The middle ordering is direct; the largest r
# case is again handled by affine interpolation.
def ts(r):return add(mul(r,F),E,con(-1))
def tl(r):return add(mul(E,F),r,con(-1))
x,y,z=map(var,range(3))
q0=add(x,con(3));r0=add(q0,y,con(2));p0=add(r0,z,con(2))
w=weights(B,[r0,p0,q0]);t=add(mul(r0,power(q0,2)),power(p0,4),con(-1))
for s in M:assert positive(sub(rank(s,w),t)),('q<r<p',s)
tests_run+=len(M)
print('q<r<p',len(M),'PASS',flush=True)
p0=add(q0,y,con(2))
tests=[('rlo',add(p,con(2)),ts(add(p,con(2)))),
       ('rmi',add(E,con(-2)),ts(add(E,con(-2)))),
       ('rhi',add(E,con(2)),tl(add(E,con(2)))),
       ('slope',con(0),con(1))]
check_case('q<p',tests,lambda P,D:subst(P,[p0,q0,z]))
assert tests_run==196792
print('ALL 196792 universal coefficient checks PASS; no exceptional masks')
