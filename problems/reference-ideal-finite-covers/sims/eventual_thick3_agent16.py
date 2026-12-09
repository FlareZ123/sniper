#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the thickness-three eventual envelope."""
from itertools import product
from collections import defaultdict

def poly(a):
    a=sorted(a)
    if not a:return {0:1,3:1}
    costs=[sum(3-b for b in a)]
    for b in a:costs.append(costs[-1]+2*b-3)
    p=defaultdict(int)
    for j,c in enumerate(costs):
        p[c]+=1
        if 0<j<len(a):p[c+3]-=1
    return p

def coeff(A,B,r):
    return sum(u*v*((r-i-j)//3+1)*((r-i-j)//3+2)//2
               for i,u in poly(A).items() for j,v in poly(B).items() if r>=i+j)

def qpoly2(A,B,r,c=0):
    # twice the cumulative coefficient as a polynomial in q, R=3q+r-c;
    # valid once all monomials have been reached (q>=4 in checked cases).
    C=[0,0,0]
    for i,u in poly(A).items():
        for j,v in poly(B).items():
            d=(r-c-i-j)//3
            C[0]+=u*v*(d+1)*(d+2)
            C[1]+=u*v*(2*d+3)
            C[2]+=u*v
    return C

cases=[((),()),((),(1,)),((1,),(1,)),((),(1,1)),((),(1,2))]
expect=[(2,-1),(1,-1),(1,-2),(1,-1),(2,-2)]
checked=0
for (A,B),want in zip(cases,expect):
    rows=[]
    for a,c,r in product((1,2),(1,2),(0,2)):
        f=qpoly2(A+(a,),B,r);g=qpoly2(A,B,r,c)
        z=[x-y for x,y in zip(f,g)]
        assert z[2]==0 and z[0]%2==z[1]%2==0
        intercept,slope=z[0]//2,z[1]//2
        for q in (4,5,20):
            assert coeff(A+(a,),B,3*q+r)-coeff(A,B,3*q+r-c)==slope*q+intercept
            checked+=1
        rows.append((slope,intercept))
    got=min(x[0] for x in rows),min(x[1] for x in rows)
    assert got==want
    print(A,B,got)

# All four possible phase maps of the free label give the same total;
# compare to direct band count at each small radius.
def band(R):
    return sum(2*(R-abs(x)-abs(y))+1
               for x in range(-R,R+1)
               for y in range(-R+abs(x),R-abs(x)+1) if -2<=x-y<=3)
for R in range(31):
    expected=band(R)
    for m in product((0,1),repeat=2):
        s=0
        for a,b,h in product(range(3),repeat=3):
            A=[a] if a else [];B=[b] if b else []
            if h:(A if m[h-1]==0 else B).append(h)
            s+=coeff(A,B,R)
        assert s==expected,(R,m,s,expected)
        checked+=1

# Detect any nonzero sorting defect (at least two) at the required
# endpoint residue: the opposite-group profile has a cost L or L-1.
def costs(A,M):
    A=sorted(A)
    if not A:return {3*j for j in range(M+1)}
    c=[sum(3-a for a in A)]
    for a in A:c.append(c[-1]+2*a-3)
    return set(c)|{c[0]+3*j for j in range(M+1)}|{c[-1]+3*j for j in range(M+1)}
for A in [(1,),(2,)]:
    S=costs(A,100)
    for L in range(6,100):assert L in S or L-1 in S;checked+=1
for A in [(1,1),(1,2),(2,2)]:
    S=costs(A,100)
    for L in range(6,100):
        if L%3 in (0,1):assert L in S or L-1 in S;checked+=1
print('PASS',checked,'exact polynomial, phase-map, and endpoint-cost checks')
