#!/usr/bin/env python3
"""Exact rational identities for the final small size-gap cases."""
from functools import lru_cache
import sympy as sp

def row(a,b,j,s,C):
    @lru_cache(None)
    def red(l,h,k):
        if l==0:return 1
        if l<h:return 0
        return sp.expand(sum(c*red(l-r,h,k) for r,c in enumerate(C[k]) if 0<r<=l))
    N=a+b-1-j;i=a-1-s;y=b-j+s
    def W(l,k):
        return sp.rf(N,l)*(i-y+(l if k==0 else -l))/sp.rf((i if k==0 else y)+1,l)
    return sp.expand((i-y)*C[2][j]+sum(C[2][j-l]*W(l,k)*red(l,h,k)
        for l in range(1,j+1) for k,h in enumerate((s+1,j-s)) if l>=h))

def solve(a,b,j,C):
    sides=[];xs=[]
    for side in range(3):
        if len(C[side])<=j and (side!=0 or j<=a) and (side!=1 or j<=b):
            x=sp.Symbol(f'x{side}{j}');C[side].append(x);xs.append(x);sides.append(side)
    rows=range(max(0,j-b),min(j,a))
    r=[row(a,b,j,s,C) for s in rows]
    M,d=sp.linear_eq_to_matrix(r,xs);n=len(xs)
    pivot=sp.factor(M[:n,:].det());assert pivot
    sol=sp.solve(r[:n],xs)
    for side,x in zip(sides,xs):C[side][j]=sp.factor(sol[x])
    return pivot,[sp.factor(x.subs(sol)) for x in r]

h,v,D,e,U=sp.symbols('h v D e U')
C=[[0,0,10*h],[0,v],[1]]
for j in range(1,4):
    p,r=solve(4,3,j,C);assert not any(r)
assert C==[[0,0,10*h,0],[0,v,10*h-v*v,-v*(10*h-v*v)],[1,0,-20*h,0]] or all(
    sp.expand(x-y)==0 for a,b in zip(C,[[0,0,10*h,0],[0,v,10*h-v*v,-v*(10*h-v*v)],[1,0,-20*h,0]]) for x,y in zip(a,b))
C[0].append(-9*h*h+D);C[2].append(64*h*h+e)
expected=[-2*(-D-e+45*h*h-50*h*v*v+5*v**4),
          -4*(-D+9*h*h-10*h*v*v+v**4),
          -2*(-5*D+e+9*h*h-10*h*v*v+v**4)]
assert all(sp.expand(row(4,3,4,s,C)-r)==0 for s,r in zip(range(1,4),expected))
X=sp.Symbol('X')
sol=sp.solve(expected[:2],[D,e])
assert sp.expand(sol[D]-(9*h*h-10*h*v*v+v**4))==0
assert sp.expand((X**4-10*h*X*X-C[0][4]).subs(sol)-(X*X-v*v)*(X*X-(10*h-v*v)))==0
assert sp.expand(X**3-v*X*X-C[1][2]*X-C[1][3]-(X-v)*(X*X-(10*h-v*v)))==0

C=[[0,0,U],[0,v],[1]]
for j,p0 in [(1,2),(2,sp.Rational(25,2)),(3,288)]:
    p,r=solve(5,3,j,C);assert p==p0 and not any(r)
p,r=solve(5,3,4,C)
assert p==-12 and r[:2]==[0,0]
assert sp.expand(r[2]+sp.Rational(7,125)*(-9*U+5*v*v)*(-4*U+5*v*v))==0
print("PASS: exact small gap-one and gap-two identities")
