#!/usr/bin/env python3
"""Finite diagnostics for the late-discrepancy and signed-shift proof.
Analytic concentration, limit laws, and Fourier arguments are in the manuscript.
"""
from itertools import product, permutations
from fractions import Fraction as F
from math import comb


def step(q,a):
    return max(q+a-1,0)


def bracket_checks():
    # Restart at arbitrary actual/comparator queue values. Verify preservation,
    # the exact idle-service consumption charge, and mismatch inclusion.
    count=0
    for a,b,lo,hi in product(range(8),repeat=4):
        if not lo<=min(a,b)<=max(a,b)<=hi:
            continue
        for x,y in product(range(3),(0,2)):
            ap,bp=step(a,x),step(b,y)
            lp,hp=step(lo,min(x,y)),step(hi,max(x,y))
            assert lp<=min(ap,bp)<=max(ap,bp)<=hp
            charge=int(lo==0 and hi>0 and y==0)
            assert hp-lp<=hi-lo+abs(x-y)-charge
            if (a==0)!=(b==0):
                assert lo==0 and hi>0
            count+=1
    return count


def run_queue(order,initial=()):
    q=list(initial);k=0
    for u in order:
        k+=not q or u<q[0]
        q=sorted(q+[u,u])[1:]
    return k,q


def reset_checks(N=7):
    count=0
    for n in range(1,N+1):
        for order in permutations(range(n)):
            full,_=run_queue(order)
            for m in range(n+1):
                prefix,q=run_queue(order[:m])
                rest,_=run_queue(order[m:],q)
                independent,_=run_queue(order[m:])
                assert full==prefix+rest
                assert rest<=independent
                count+=1
    return count


def shift_checks():
    # Exact first-order discrete translation: telescoping isolates the
    # signed displacement and its quadratic residual in higher differences.
    count=0
    for f in range(4,17):
        def mass(k):
            return F(comb(f,k),2**f) if 0<=k<=f else F(0)
        def delta(k,r):
            return sum((-1)**(r-j)*comb(r,j)*mass(k+j) for j in range(r+1))
        for r in range(3):
            b=max(abs(delta(k,r+2)) for k in range(-r-3,f+2))
            for s in range(-4,5):
                for k in range(-7,f+8):
                    # For s>0 use backward difference at k-1; the symmetric
                    # error bound |s|(|s|+1)/2 works for both signs.
                    residual=delta(k-s,r)-delta(k,r)+s*delta(k,r+1)
                    assert abs(residual)<=F(abs(s)*(abs(s)+1),2)*b
                    count+=1
    return count


if __name__=='__main__':
    print(f'PASS: {bracket_checks()} arbitrary restart bracket transitions; '
          f'{reset_checks()} comparator prefix-reset comparisons; '
          f'{shift_checks()} signed binomial translation residuals')
