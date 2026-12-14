#!/usr/bin/env python3
"""Exact Bernstein phase-energy certificate for 9-hit IRDCS rows.
All arithmetic is Fraction; standard library only.
"""
from fractions import Fraction as F
from math import comb

COEFFS = [-13711, 29172, -27711, 14677, -5497, 1198, -353]
W = {0: F(1)}
for j, c in enumerate(COEFFS, 1):
    m = 2*j
    for h in range(m+1):
        W[h] = W.get(h, F(0)) + F(c*(-1)**(m-h)*comb(m,h)*comb(m+h,h), 1000)

def add(p,q):
    r=p.copy()
    for key,value in q.items(): r[key]=r.get(key,F(0))+value
    return {key:value for key,value in r.items() if value}

def scale(p,c):
    return {key:value*c for key,value in p.items() if value*c}

def multiply(p,q):
    r={}
    for (i,j),a in p.items():
        for (k,l),b in q.items():
            key=(i+k,j+l)
            r[key]=r.get(key,F(0))+a*b
    return {key:value for key,value in r.items() if value}

def power(p,e):
    r={(0,0):F(1)}
    for _ in range(e):
        r=multiply(r,p)
    return r

def row_sum(t,u):
    r={}
    for j in range(9):
        x=add(u,scale(t,F(j)))
        for e,c in W.items():
            r=add(r,scale(power(x,e),c))
    return r

def bernstein(poly):
    dt=max(i for i,j in poly)
    dv=max(j for i,j in poly)
    assert (dt,dv)==(14,14)
    out=[]
    for r in range(15):
        row=[]
        for s in range(15):
            row.append(sum(
                c*F(comb(r,i),comb(14,i))*F(comb(s,j),comb(14,j))
                for (i,j),c in poly.items() if i<=r and j<=s
            ))
        out.append(row)
    return out

# A: t=1/10+T/90; u=1/10-T/10+TV/9.
tA={(0,0):F(1,10),(1,0):F(1,90)}
uA={(0,0):F(1,10),(1,0):F(-1,10),(1,1):F(1,9)}
# B: t=1/9+T/72; u=V/9-TV/9.
tB={(0,0):F(1,9),(1,0):F(1,72)}
uB={(0,1):F(1,9),(1,1):F(-1,9)}
BA=bernstein(row_sum(tA,uA))
BB=bernstein(row_sum(tB,uB))
C=F(25713,2500)
MA=max(max(row) for row in BA)
MB=max(max(row) for row in BB)
deltaA=min((C-v)*14/r for r,row in enumerate(BA) for v in row if r>0)
deltaB=min((MB-v)*14/r for r,row in enumerate(BB) for v in row if r>0)
DeltaB=C-MB

assert MA==F(5142598042720197,500000000000000)
assert MB==F(2612910767052171601,282711966017481000)
assert deltaA==F(6592193887485421,6648135591240000)
assert deltaB==F(6442663572339772634191,7392514037119960320000)
assert DeltaB==F(1474191729154119901,1413559830087405000)

# Check all 450 tensor Bernstein coefficients against the affine envelopes.
for r,row in enumerate(BA):
    for s,v in enumerate(row):
        assert v <= C-F(99,100)*F(r,14)
for r,row in enumerate(BB):
    for s,v in enumerate(row):
        assert v <= C-F(26,25)-F(87,100)*F(r,14)

assert F(11722957,6171120)+F(2600,25713)>2
assert F(619283,26730)<24
print("A maximum:",MA,"delta_A:",deltaA)
print("B maximum:",MB,"Delta_B:",DeltaB,"delta_B:",deltaB)
print("n=2000 base:",F(11722957,6171120),
      "one B-row penalty:",F(2600,25713))
print("PASS: exact 450-coefficient phase-energy certificate")
