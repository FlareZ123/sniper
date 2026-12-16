#!/usr/bin/env python3
"""Independent integer diagnostic for the two-bad/one-good external-repair proof.
Small exhaustive box instances only; the mathematical proof has no finite cutoff.
Run: python3 good_pair_external_agent72.py [--max-x 8]
"""
from collections import Counter
from itertools import product
from math import gcd, isqrt, prod
import argparse


def divisors(n):
    return sorted({x for d in range(1, isqrt(n)+1) if n%d == 0
                   for x in (d,n//d)})


def audit(x, n, m, stats):
    T = prod(x)
    d = T//n
    C = T+d
    a = tuple(T//t for t in x)
    ns = tuple(gcd(n,t) for t in x)
    assert ns[0]>1 and ns[1]>1 and ns[2]==1 and ns[0]*ns[1]==n
    v = tuple(C//t for t in m)
    assert all(2*w<C and C%w==0 for w in v)
    assert all((C-v[i])%x[i]==0 and (m[i]-1)%ns[i]==0 for i in range(2))
    B2 = sum((ns[i]-1)*v[i] for i in range(2))
    M2 = 4*T+2*d-2*sum(a)+B2
    M = M2//2
    inv = tuple(pow(T//t,-1,t) for t in x)

    # Independent canonical exponent recovery: residue labels are integers.
    def canon(p):
        r = tuple(p*inv[i]%x[i] for i in range(3))
        H = (sum(r[i]*a[i] for i in range(3))-p)//T
        assert sum(r[i]*a[i] for i in range(3))-p == H*T
        return r,H

    def level_change(c,u):
        r,H=c
        return H-sum(u[i]<r[i] for i in range(3))

    # Enumerate the unshifted zero-selection factors literally, not by the
    # reservoir estimate used in the proof.
    Z=Counter()
    for t in range(n):
        for rr in product(*(range(1,i) for i in x)):
            r,H=canon(t*d+sum(rr[i]*a[i] for i in range(3)))
            Z[(r,-H)] += 1
    p2=canon(d)
    assert p2[1]==1 and p2[0][2]==0
    udata=[(u,sum(u[i]*a[i] for i in range(3)))
           for u in product(*(range(i) for i in x))]
    local=[0]*(M+1)
    for e in product(*(range(k) for k in ns[:2])):
        ell=sum(e[i]*v[i] for i in range(2))
        p=[d-v[i]+(ns[i]*v[i] if e[i]==0 else 0) for i in range(2)]
        pc=[canon(t) for t in p]+[p2]
        p01=canon(sum(p))
        for u,base in udata:
            hs=[level_change(c,u) for c in pc]
            h01=level_change(p01,u)
            assert h01>=hs[0]+hs[1]-1
            for l in range(-2,3):
                degree=ell-sum(a)+base+l*T
                if not 0<=degree<=M: continue
                z=Z.get((u,l),0)
                singles=(3 if all(u) else 1 if sum(t==0 for t in u)==1 else 0) if l==1 else 0
                pairs=[int(u[i]>0)*(int(l>=2)-int(l-2+hs[i]>=0)) for i in range(3)]
                k=max(l-2,0)-max(l-2+hs[0],0)-max(l-2+hs[1],0)+max(l-2+h01,0)
                assert z+singles+sum(pairs)+k>=0, (x,n,m,e,u,l,hs,h01,z,singles,pairs,k)
                local[degree]+=z+singles+sum(pairs)+k
                stats['local coefficients']+=1
                if l==2 and k+pairs[0]+pairs[1]<0:
                    stats['l=2 deficit before good pair']+=1
                    assert 2*u[2]>x[2]
                    if pairs[2]>0: stats['l=2 covered by good pair']+=1
                    else:
                        assert z>=1
                        stats['l=2 covered by zero reservoir']+=1
                if l==1 and u[2]==0 and pairs[0]+pairs[1]==-2:
                    assert k>=1
                    stats['l=1 double negative at u2=0']+=1
    # Independent direct formal-series expansion of the shortened quotient.
    co=[0]*(M+1)
    co[0]=1
    for w in (d,)+a+v:
        for j in range(w,M+1): co[j]+=co[j-w]
    for b in (T,)+tuple(C-w for w in a)+tuple(ns[i]*v[i] for i in range(2)):
        for j in range(M,b-1,-1): co[j]-=co[j-b]
    assert local==co, (x,n,m)
    stats['instances']+=1
    stats['midpoint coefficients']+=M+1


def main(max_x):
    stats=Counter()
    for x in product(range(2,max_x+1),repeat=3):
        if x[0]>x[1] or any(gcd(x[i],x[j])>1 for i in range(3) for j in range(i)):continue
        T=prod(x)
        for n in divisors(x[0]*x[1]):
            if any(gcd(n,i)<=1 for i in x[:2]): continue
            C=T+T//n
            ms=[[m for m in divisors(C) if m>2 and (C-C//m)%x[i]==0] for i in range(2)]
            for m in product(*ms): audit(x,n,m,stats)
    print('PASS', dict(stats))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-x',type=int,default=8)
    main(p.parse_args().max_x)
