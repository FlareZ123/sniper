#!/usr/bin/env python3
"""Finite certificates for the all-order coprime-sum ten-term root relation.
Run with Python 3 and sympy. No randomization or floating arithmetic.
"""
from collections import Counter
from fractions import Fraction
from math import gcd
import sympy as sp

FORMS = ((3,1,2),(3,1,1),(2,1,1),(2,1,0),(2,0,1),
         (1,1,1),(1,0,2),(1,0,1),(0,0,1),(0,0,0))
PAIRS = {(-2,2),(-1,-1),(-1,0),(-1,1),
         (Fraction(-1,2),1),(Fraction(-1,2),Fraction(3,2)),
         (0,0),(1,-3),(1,-2)}


def partitions(seq):
    if not seq:
        yield ()
        return
    a, *rest = seq
    for p in partitions(rest):
        yield ((a,),)+p
        for k,b in enumerate(p):
            yield p[:k]+((a,)+b,)+p[k+1:]


def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))


def det2(a,b):
    return a[0]*b[1]-a[1]*b[0]


def det3(a,b,c):
    return det2(a,b)*c[2]-det2(a,c)*b[2]+det2(b,c)*a[2]


def partition_certificate():
    counts=Counter(); found=set()
    for p in partitions(list(range(10))):
        if any(len(block)<2 for block in p):
            continue
        rows=[sub(FORMS[b],FORMS[block[0]]) for block in p for b in block[1:]]
        pair=next(((a,b) for k,a in enumerate(rows) for b in rows[k+1:] if det2(a,b)),None)
        if pair is None:
            # k>8 cannot divide a nonzero constant or augmented 2-minor <=8.
            small=[abs(c) for a,b,c in rows if a==b==0 and 0<abs(c)<=8]
            small += [abs(a[j]*b[2]-a[2]*b[j]) for k,a in enumerate(rows)
                      for b in rows[k+1:] for j in (0,1)
                      if 0<abs(a[j]*b[2]-a[2]*b[j])<=8]
            assert small, p
            counts['rank1_obstructed']+=1
            continue
        a,b=pair;D=det2(a,b)
        assert 0<abs(D)<=4
        bad=[abs(det3(a,b,c)) for c in rows if det3(a,b,c)]
        if bad:
            # A modular solution would force k to divide every such minor.
            assert 0<gcd(*bad)<=8, (p,bad)
            counts['rank2_obstructed']+=1
            continue
        A=a[1]*b[2]-a[2]*b[1];B=a[2]*b[0]-a[0]*b[2]
        pair=(Fraction(A,D),Fraction(B,D))
        assert pair in PAIRS, (p,pair)
        found.add(pair)
        vals=[u*A+v*B+w*D for u,v,w in FORMS]
        assert max(vals)-min(vals)<=8, (p,vals)
        counts['rank2_consistent']+=1
    assert found==PAIRS
    assert counts=={'rank1_obstructed':127,'rank2_obstructed':17543,'rank2_consistent':52}
    print('PASS 17722 no-singleton partitions:', dict(counts))


def evaluate(coeffs,r,p):
    v=0
    for c in reversed(coeffs):
        v=(v*r+c)%p
    return v


def finite_orders():
    x=sp.Symbol('x'); tested=0; survivors=0; extra=[]; exact=0
    orders=[n for n in range(2,1681) if n//gcd(n,210)<=8]
    for n in orders:
        phi=sp.Poly(sp.cyclotomic_poly(n,x),x)
        coeffs=[int(phi.nth(j)) for j in range(phi.degree()+1)]
        # Prime and primitive-root search is only a way to find an evaluator.
        # The two verified identities below suffice for sound rejection even
        # if the search procedure is replaced by any other one.
        k=max(1,10**8//n)
        while not sp.isprime(k*n+1):
            k+=1
        p=k*n+1
        root=None
        for a in range(2,10000):
            r=pow(a,k,p)
            if pow(r,n,p)==1 and evaluate(coeffs,r,p)==0:
                root=r;break
        assert root is not None, n
        powr=[1]
        for j in range(1,n):powr.append(powr[-1]*root%p)
        assert powr[-1]*root%p==1
        for i in range(n):
            for h in range(n):
                if gcd(i+h,n)!=1:continue
                tested+=1
                e0=3*i+h+2;e1=3*i+h+1;e2=2*i+h+1;e3=2*i+h;e4=2*i+1
                e5=i+h+1;e6=i+2;e7=i+1
                s=(powr[e0%n]+powr[e1%n]+powr[e2%n]+powr[e3%n]+powr[e4%n]
                   -powr[e5%n]-powr[e6%n]-powr[e7%n]-powr[1]-1)%p
                if s:continue
                survivors+=1
                f=sp.Poly(sum(x**(j%n) for j in (e0,e1,e2,e3,e4))
                         -sum(x**(j%n) for j in (e5,e6,e7,1,0)),x)
                if not f.rem(phi).is_zero:continue
                exact+=1
                generic=((i-1)%n==0 and (h+3)%n==0) or ((2*i+1)%n==0 and (2*h-3)%n==0)
                if not generic:extra.append((n,i,h))
    assert extra==[(3,0,1),(3,0,2),(3,1,1),(3,2,2),(24,21,8),(42,23,30)],extra
    print(f'PASS {len(orders)} bounded orders; {tested} coprime pairs; {survivors} modular survivors; {exact} exact equalities')
    print('Exceptional nongeneric residues:',extra)


if __name__=='__main__':
    partition_certificate()
    finite_orders()
