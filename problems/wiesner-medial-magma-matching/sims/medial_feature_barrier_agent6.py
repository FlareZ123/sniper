#!/usr/bin/env python3
"""Exact finite diagnostics for the fixed-feature lower barrier.
Standard library only. The analytic proof covers every feature dimension.
"""
from fractions import Fraction as F
from itertools import product
from math import comb
import random

def orientations(k):
    n=1<<k
    for bits in product(range(2),repeat=n//2):
        H={2*i+b for i,b in enumerate(bits)}
        alpha=F(sum((2*i+bits[i])^(2*j+bits[j]) in H
                    for i in range(n//2) for j in range(n//2)),(n//2)**2)
        yield H,alpha

def mass(k,H):
    n=1<<k
    total=F(0)
    # lambda nonzero represented by coordinate mask 1; domain basis
    # changes preserve the set of possible score maxima.
    for j,lam,wt in [(1,0,F(7,12)),(2,0,F(1,8)),
                     (2,1,F(1,4)),(3,1,F(1,24))]:
        s=0
        for cols in product(range(n),repeat=j):
            best=0
            for v in range(1,1<<j):
                x=0
                for i,c in enumerate(cols):
                    if v>>i&1: x^=c
                y=x^(lam*(v&1))
                best=max(best,int(x in H)+int(y in H))
            s+=best
        total+=wt*F(s,2*n**j)
    return total

def worst(w):
    n=len(w); lo=[min(w[i],w[i^1]) for i in range(n)]
    return max(w[x]+w[y]+w[x^y]+sum(lo[z^u] for u in (0,x,y,x^y))
               for x,y,z in product(range(n),repeat=3))

def feature_checks():
    for k in (1,2,3):
        n=1<<k
        for H,a in orientations(k):
            assert mass(k,H)==F(39,64)+F(7,192)*a
        w=[F(39,32) if x&1 else F(25,32) for x in range(n)]
        assert worst(w)==F(203,32)
        print("feature bits",k,"transversals",2**(n//2),
              "exact active mass identity and equality example PASS")
    rng=random.Random(61013)
    accepted=0
    for k in (2,3):
        n=1<<k
        for _ in range(300):
            nums=[rng.randint(2,20) for _ in range(n)]
            w=[F(x*n,sum(nums)) for x in nums]
            H={i if w[i]>=w[i^1] else i^1 for i in range(0,n,2)}
            D=F(2,n)*sum(w[i] for i in H)-1
            a=F(sum(x^y in H for x in H for y in H),len(H)**2)
            if D>F(7,32)+F(7,96)*a:
                continue
            assert worst(w)>=F(203,32)
            accepted+=1
    print("rational weight diagnostics",accepted,"PASS")

def convolve(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

def scalar():
    cutoff=F(609,200)
    a=convolve(convolve([203,0,-64,64],[203,0,-64,64]),[203,0,-64,64])
    b=convolve([139,64],[1,0,-2,0,1])+[0]*4
    assert a==[8365427,0,-7912128,7912128,2494464,-4988928,2232320,
               786432,-786432,262144]
    assert b==[139,64,-278,-128,139,64,0,0,0,0]
    c=[x-2048*cutoff**3*y for x,y in zip(a,b)]
    vals=[]
    for i in range(16):
        lo=F(i,16); h=F(1,16)
        power=[sum(c[r]*comb(r,j)*lo**(r-j)*h**j
                   for r in range(j,10)) for j in range(10)]
        bern=[sum(power[j]*F(comb(k,j),comb(9,j))
                  for j in range(k+1)) for k in range(10)]
        assert all(x>0 for x in bern)
        vals.extend((x,i,k) for k,x in enumerate(bern))
    assert min(vals)==(F(16684469716589,10752000000),2,5)
    print("160 positive Bernstein coefficients, minimum",min(vals))

if __name__=="__main__":
    feature_checks()
    scalar()
