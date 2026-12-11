#!/usr/bin/env python3
"""Exact elimination of the exceptional Jacobian-rank locus. Requires SymPy.
No finite prime cutoff is used. See accompanying proof for the Krylov rank reduction.
"""
from itertools import permutations,combinations
from math import gcd,lcm
import sympy as s
from sympy.polys.rings import ring

X,u=s.symbols('X u')
D=s.QQ.poly_ring(u)
T=s.Poly(X**8+X**7+u*X+s.Rational(1287,1280)*u,X,domain=D)
Y=s.Poly(X,X,domain=D)
for _ in range(5):Y=(Y*Y).rem(T)
M=(-s.Poly(u*(X+s.Rational(1287,1280)),X,domain=D)*Y).rem(T)
R,U=ring('u',s.QQ)
Q=s.Poly(1,X,domain=D);cols=[]
for j in range(5):
    Q=(Q*M).rem(T)
    cols.append([R.from_expr(Q.nth(i)) for i in range(1,8)])

rows_list=[(0,1,2,3,4),(0,1,2,3,5),(0,1,2,3,6),(0,1,2,4,5),(0,1,2,4,6),(0,1,2,5,6),(0,1,3,4,5)]
ps=[]
for rows in rows_list:
    det=R.zero
    for perm in permutations(range(5)):
        sign=(-1)**sum(perm[i]>perm[j] for i in range(5) for j in range(i+1,5));prod=R.one
        for j in range(5):prod*=cols[j][rows[perm[j]]]
        det+=sign*prod
    assert det
    q=s.Poly(det.as_expr(),u,domain=s.QQ)
    scale=lcm(*(int(c.q) for c in q.all_coeffs()))
    z=scale
    for p in (2,5):
        while z%p==0:z//=p
    assert z==1
    co={i[0]:int(c*scale) for i,c in q.terms()};low=min(co)
    content=gcd(*co.values());z=content
    for p in (2,5):
        while z%p==0:z//=p
    strip=content//z
    P=s.Poly.from_dict({(i-low,):c//strip for i,c in co.items()},u,domain=s.ZZ)
    assert low==60 and P.degree() in (22,23)
    print('minor',rows,'degree',P.degree(),'content',P.content(),flush=True)
    ps.append(P)
B=0
for i,j in combinations(range(len(ps)),2):
    B=gcd(B,int(s.resultant(ps[i],ps[j])))
assert B
fac={}
for p in (2,3,5,7,11,13):
    fac[p]=0
    while B%p==0:B//=p;fac[p]+=1
assert B==1, B
assert fac=={2:4535,3:794,5:769,7:128,11:403,13:403},fac
print('exact gcd of 21 Sylvester resultants:',fac,flush=True)
# p=2,5 impossible since determinant condition forces u=0. The polynomial
# gcd of all seven reduced minors gives a condition over the algebraic closure,
# not just the prime field. The independent small prime-field scan is auxiliary.
for p in (3,7,11,13):
    g=s.Poly(0,u,modulus=p)
    for P in ps:
        g=s.gcd(g,s.Poly(P.as_expr(),u,modulus=p))
    expect={3:u**9,7:u**21*(u+2)**2,11:u**12,13:u**9}[p]
    assert g.monic()==s.Poly(expect,u,modulus=p),(p,g)
    print('residual minor gcd',p,g.monic().as_expr(),flush=True)
x=s.symbols('x')
for p in (3,7,11,13):
    count=0
    for uu in range(1,p):
        vv=1287*uu*pow(1280,-1,p)%p
        t=s.Poly(x**8+x**7+uu*x+vv,x,modulus=p)
        for ww in range(1,p):
            g=s.gcd(t,s.Poly(x**40+x**39-ww,x,modulus=p))
            assert g.degree()<4,(p,uu,vv,ww,g)
            count+=1
    print('residual prime',p,'cases',count,flush=True)
print('PASS: residual prime-field cross-check; see proof for all extensions',flush=True)
