#!/usr/bin/env python3
"""Exact arithmetic certificate for rank <=9 obstruction and shell bounds."""
from fractions import Fraction as F
from math import comb, ceil

def increments(n,r):
    return sorted({(19-d)*2**h for d in (7,9,13,15) for h in range(r+1)
                   if 2**h >= n-d+1 and (19-d)*2**h <= 20*(2**(r-4)-1)-2**r})

for n in (19,20):
    for r in range(5,10):
        low=ceil(F(2**r,20)); high=2**(r-4)-1
        inc=increments(n,r)
        profiles=[]
        def go(rem,i,chosen):
            if rem==0:
                yield tuple(chosen)
            elif i<len(inc) and rem>=inc[i]:
                yield from go(rem-inc[i],i,chosen+[inc[i]])
                yield from go(rem,i+1,chosen)
        for s in range(low,high+1):
            profiles.extend((s,p) for p in go(20*s-2**r,0,[]))
        assert profiles==([(28,(48,))] if r==9 else []), (n,r,profiles)
print('Rank profiles: sole candidate r=9, |S|=28, one eight-vertex gap-six component.')

weights=(2,4,6,7,8,9,12,13)
coeff={w:-F(8*(7-w),10-w) for w in range(1,14) if w!=10}
assert tuple(w for w,x in coeff.items() if x.denominator==1 and abs(x)<=20)==weights
p=[coeff[w] for w in weights]
sol=[]
for a in range(9):
    for b in range(2):
        for c in range(2):
            x=(64-8*a-64*b-56*c,F(63*a+450*b+385*c-420,2),400-70*a-400*b-330*c,
               63*a+288*b+231*c-256,F(130-35*a-100*b-77*c,2),a,b,c)
            if any(y<0 or F(y).denominator!=1 for y in x):continue
            assert sum(x)==63
            assert sum(w*v for w,v in zip(weights,x))==416
            assert sum(w*(w-1)*v for w,v in zip(weights,x))==2496
            assert sum(q*v for q,v in zip(p,x))==-20
            assert sum(q*q*v for q,v in zip(p,x))==880
            sol.append(tuple(map(int,x)))
assert sorted(sol)==[(0,14,0,38,9,1,0,1),(0,15,0,32,15,0,1,0)]
print('Two weight distributions; one excluded by all-ones symmetry, the other by K5 edge colors.')

certs=[(7,(7,9,13,15,19),65,[0,0,39,0,-13,10,0,5],F(161,2080)),
       (9,(9,13,15,19),12720,[0,0,2330,0,955,443,768,538,713,573],F(60603,1085440)),
       (13,(13,15,19),1260,[0,0,420,0,0,140,35,25,140,16,-28,376,-532,-2720],F(1549,30720)),
       (15,(15,19),1505,[0,0,365,82,0,107,97,42,77,112,42,35,217,0,-658,2163],F(1105,22016))]
for d,ds,D,L,expect in certs:
    assert len(L)==d+1 and L[:2]==[0,0]
    for e in ds:
        for k in range(3,d+1):
            v=(e+1-d)*L[k]+(d-k)*(L[k+1] if k<d else 0)+k*L[k-1]
            assert v<=D,(d,e,k,v,D)
    rho=F(D+sum(comb(d,k)*L[k] for k in range(d+1)),D*2**d)
    assert rho==expect,(d,rho,expect)
    print('Shell',d,'density >=',rho,'Q19 normalized mass >=',16*ceil(rho*2**19/16))
print('All exact arithmetic checks passed.')
