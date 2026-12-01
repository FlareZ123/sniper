#!/usr/bin/env python3
"""Check all fixed C++ sphere constants and extremizers with rational arithmetic."""
from fractions import Fraction as F
from math import lcm, prod, floor, ceil
from pathlib import Path
import re
import sympy as s
src=Path(__file__).with_name("exact_coin_degree6_agent49.cpp").read_text()
def nums(name):
    body=re.search(r"\b"+name+r"\[[^=]*=([^;]*);",src).group(1)
    body=body.replace("uint256_t","")
    return [int(z) for z in re.findall(r"-?\d+",body)]
def flatten(a):
    if isinstance(a,(list,tuple)):return [v for u in a for v in flatten(u)]
    return [a]
def dot(a,b):return sum(u*v for u,v in zip(a,b))
L=13; m=6; Q=L**m
T=s.Matrix(5,5,nums("T"));assert abs(T.det())==1
raw=s.Matrix([[k**(i+1)*(L-k)*L**(m-i-2) for k in range(1,L)] for i in range(5)])
B=(T*raw).tolist();assert flatten(B)==nums("B")
star=[];mu=[];norm=[]
for b in B:
    c=[F(dot(b,v),n) for v,n in zip(star,norm)]
    w=[F(a)-sum(cj*v[k] for cj,v in zip(c,star)) for k,a in enumerate(b)]
    star.append(w);mu.append(c);norm.append(dot(w,w))
ds=[];cs=[];mus=[];ws=[];rs=[]
for e in [0,1]:
    center=[F(Q,2)-e*k*L**(m-1) for k in range(1,L)]
    target=[dot(center,w)/n for w,n in zip(star,norm)]
    rem=F((L-1)*Q**2,4)-dot(center,center)+sum(t*t*n for t,n in zip(target,norm))
    D=[lcm(target[i].denominator,*[mu[j][i].denominator for j in range(i+1,5)]) for i in range(5)]
    coeff=[norm[i]/D[i]**2 for i in range(5)]
    S=lcm(rem.denominator,*[c.denominator for c in coeff[1:]])
    ds+=D
    cs += [int(t*D[i]) for i,t in enumerate(target)]
    mus += [int(mu[j][i]*D[i]) if j>i else 0 for i in range(5) for j in range(5)]
    ws += [int(S*c) if i else 0 for i,c in enumerate(coeff)]
    rs += [int(S*rem)]
assert ds==nums("D") and cs==nums("C0") and mus==nums("MU")
assert ws==nums("W") and rs==nums("REM")
print("Exact sphere constants and unimodularity verified")
x=s.symbols('x')
P=[0,25,-227,859,-1587,1408,-478]
R=[0,28,-262,969,-1717,1460,-478]
N=1438194508
def poly(a):return s.Poly(sum(c*x**i for i,c in enumerate(a)),x)
assert s.Poly(poly(P).as_expr().subs(x,1-x),x)==poly(R)
def check(a,n):
    p=poly(a);d=p.degree()
    H=s.Poly(sum(int(p.nth(i))*prod(x-j for j in range(i))*prod(n-j for j in range(i,d)) for i in range(d+1)),x)
    candidates={0,n}
    for (lo,hi),mult in H.diff().intervals(eps=s.Rational(1,10)):
        candidates.update(j for j in range(floor(lo)-1,ceil(hi)+2) if 0<=j<=n)
    v,j=min((int(H.eval(j)),j) for j in candidates)
    return v>=0,j,v
for a in [P,R]:
    p=poly(a);q=p.exquo(s.Poly(x*(1-x),x))
    assert q.eval(0)>0 and q.eval(1)>0 and q.count_roots(0,1)==0
    assert (1-p.as_expr()).subs(x,0)>0 and s.Poly(1-p.as_expr(),x).count_roots(0,1)==0
    for n in [N-1,N]:
        c=[1-a[0]]+[-v for v in a[1:]]
        pp=check(a,n);qq=check(c,n)
        print(a,n,pp,qq)
        assert (pp[0] and qq[0]) if n==N else not(pp[0] and qq[0])
