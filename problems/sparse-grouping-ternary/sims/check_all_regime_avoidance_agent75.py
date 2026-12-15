#!/usr/bin/env python3
"""Finite exact regressions for the all-m, all-e quantitative bounds.

The analytic proof, not these tests, establishes the unbounded theorem.
"""
from fractions import Fraction as F
from itertools import accumulate
from random import Random


class DigitMass:
    def __init__(self, base, depth, low, high, h):
        assert 1 <= h <= base-2 and 0 < low < high
        self.b, self.d = base, depth
        self.w = [low**2] + [high**2]*h + [low**2]*(base-h-1)
        self.pref = [0, *accumulate(self.w)]
        self.W = self.pref[-1]
        self.n = base**depth
        self.S = self.W**depth

    def prefix(self, s, r=None):
        if r is None:
            r = self.d
        assert 0 <= s <= self.b**r
        if s == self.b**r:
            return self.W**r
        total, mult = 0, 1
        while r:
            r -= 1
            j, s = divmod(s,self.b**r)
            total += mult*self.pref[j]*self.W**r
            mult *= self.w[j]
        return total

    def mass(self, lo, hi):
        return self.prefix(hi)-self.prefix(lo)


def ceilfrac(x):
    return -(-x.numerator//x.denominator)


def rho(base, h, A, C):
    p=F(h,base)
    return ((1-p)*A+p*C)**2/((1-p)*A*A+p*C*C)


def check_prefix_and_groups():
    rng=Random(751215)
    prefixes=groups=0
    for m in range(2,11):
        for t in (F(1,2),F(1,30),F(1,10000)):
            B=m+3
            A=ceilfrac(400/t)
            q=F((A+1)**2,A*A)
            eta=q-1
            assert eta<=t/100
            assert 1-rho(B,B//2,A,A+1)>=t*t/(6*402**2)
            obj=DigitMass(B,2,A,A+1,B//2)
            for r in range(4):
                for s in range(B**r+1):
                    assert abs(F(obj.prefix(s,r),obj.W**r)-F(s,B**r))<=2*eta
                    prefixes+=1
            p=[obj.prefix(i) for i in range(obj.n+1)]
            for k in range(1,obj.n//m+1):
                for j in range(obj.n-m*k+1):
                    v=[p[j+(i+1)*k]-p[j+i*k] for i in range(m)]
                    assert max(v)<F(1,1-t)*min(v)
                    groups+=1
            obj=DigitMass(B,9,A,A+1,B//2)
            for _ in range(100):
                k=rng.randrange(1,obj.n//m+1)
                j=rng.randrange(obj.n-m*k+1)
                v=[obj.mass(j+i*k,j+(i+1)*k) for i in range(m)]
                assert max(v)<= (1+16*eta)*min(v)
                groups+=1
    return prefixes,groups


def check_large_bias():
    rng=Random(751216)
    groups=parameters=0
    for m in range(2,15):
        B=6*m+3
        for C in (2,3,m+1):
            h=B//(C+1)
            assert B>=2*(C+1)
            R=rho(B,h,1,C)
            assert R<=F(8,C+1)
            obj=DigitMass(B,5,1,C,h)
            for _ in range(100):
                k=rng.randrange(1,obj.n//m+1)
                j=rng.randrange(obj.n-m*k+1)
                v=[obj.mass(j+i*k,j+(i+1)*k) for i in range(m)]
                assert max(v)<=2*C**6*min(v)
                groups+=1
    # The genuinely small-e parameter range has enormous m: certify its
    # algebra directly, without allocating the exponentially large vector.
    for j in range(60,301):
        e=F(1,2**j)
        lo,hi=0,2**((j+5)//6)
        while hi-lo>1:
            mid=(lo+hi)//2
            if 4*e*mid**6<=1:
                lo=mid
            else:
                hi=mid
        C=lo
        assert 4*e*C**6<=1<4*e*(C+1)**6
        for m in (2**j,2**(j+4)+1):
            B=6*m+3;h=B//(C+1)
            assert B>=2*(C+1) and 1<=h<=B-2
            assert rho(B,h,1,C)**12<=e
            parameters+=1
    return groups,parameters


def check_cover_and_alignment():
    rng=Random(751217)
    covers=alignments=0
    for m in range(2,101):
        b=1<<(m-1).bit_length()
        assert m<=b<2*m
        starts=(0,(b-m)//2,b-m)
        for l,h in zip(starts,starts[1:]):
            assert 2*(m-(h-l))>=m
        assert set().union(*(set(range(h,h+m)) for h in starts))==set(range(b))
        for _ in range(30):
            # Include outlying heavy cells, rather than only flat vectors.
            t=rng.choice((F(1,100),F(1,10),F(1,3)))
            x=[F(rng.randrange(100,103)) for i in range(b)]
            for i in range(rng.randrange(1,4)):
                x[rng.randrange(b)]*=rng.choice((F(1,2),F(2),F(3)))
            S=sum(x)
            if not all(sum(abs(a-sum(x[h:h+m])/m) for a in x[h:h+m])
                       <=4*t*sum(x[h:h+m]) for h in starts):
                continue
            assert sum(abs(a-S/b) for a in x)<=120*t*S
            covers+=1
            # Coarse aggregation exactly preserves the normalized mean.
            r=1
            while r<=b:
                y=[sum(x[i*b//r:(i+1)*b//r]) for i in range(r)]
                assert sum(abs(a-S/r) for a in y)<=120*t*S
                r*=2
        for d in range(6):
            for q in (m,m*b-1):
                for tail in (0,b**d-1):
                    n=q*b**d+tail
                    assert n//b**d==q
                    assert 2*q*b**d>=n
                    leaf=q*b if d>=1 else q
                    assert m<=leaf<4*m**3
                    for j in range(max(0,d-1)):
                        L=q*b**(d-j-1)
                        r=1
                        while r<=b:
                            k=r*L//b
                            assert b*k==r*L and k>0 and L%k==0
                            r*=2;alignments+=1
    return covers,alignments


if __name__=='__main__':
    p,g=check_prefix_and_groups()
    v,r=check_large_bias()
    c,a=check_cover_and_alignment()
    print(f'PASS: {p} prefixes, {g} near-one groupings, {v} high-bias groupings, '
          f'{r} huge-parameter exact checks, {c} overlap covers, {a} exact alignments')
