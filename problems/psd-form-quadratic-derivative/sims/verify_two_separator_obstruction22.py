#!/usr/bin/env python3
"""Exact rational replay of the two-bag, dimension-18 obstruction."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import prod, factorial

T=9; M=T+1; Y=T
E=F(1,10**8); A=F(1,25); C=F(416); B=C/(24*(1+E)*A)

def mon(*pairs):
    p=[0]*M
    for i,k in pairs: p[i]+=k
    return tuple(p)

def add(*ps):
    out=defaultdict(F)
    for p in ps:
        for k,v in p.items(): out[k]+=v
    return {k:v for k,v in out.items() if v}

def scale(p,c): return {k:c*v for k,v in p.items() if c*v}

def mul(p,q):
    out=defaultdict(F)
    for a,v in p.items():
        for b,w in q.items(): out[tuple(x+y for x,y in zip(a,b))]+=v*w
    return {k:v for k,v in out.items() if v}

def sq(p): return mul(p,p)

def op(p,d):
    out=defaultdict(F)
    for a,v in p.items():
        for b,w in d.items():
            if all(x>=y for x,y in zip(a,b)):
                c=tuple(x-y for x,y in zip(a,b))
                out[c]+=v*w*prod(factorial(x)//factorial(z) for x,z in zip(a,c))
    return {k:v for k,v in out.items() if v}

Q0={mon((i,4)):F(1 if i<T else T) for i in range(M)}
L={mon((i,2)):F(1 if i<T else T) for i in range(M)}
Q=add(Q0,scale(sq(L),E))
base=add(*(sq({mon((i,3)):F(1),**{mon((i,1),(j,2)):F(-1) for j in range(M) if j!=i}}) for i in range(T)))
base_expected={**{mon((i,2)):F(384)+4512*E for i in range(T)},mon((Y,2)):F(-432)+4608*E}
assert op(base,Q)==base_expected
pairs=[]; n=[0]*T; m=[0]*T
for i,j in combinations(range(T),2):
    k=next(k for k in range(T) if k not in (i,j))
    n[k]+=1
    for l in (i,j,k):m[l]+=1
    H=sq({mon((k,3)):A,mon((k,1),(i,1),(j,1)):B})
    expected=add({mon((k,2)):360*(1+E)*A*A},
                 {mon((i,1),(j,1)):2*C},
                 {mon((l,2)):8*E*B*B for l in (i,j,k)})
    assert op(H,Q)==expected
    pairs.append(H)
coeff=[(C-384-4512*E-360*(1+E)*A*A*n[i]-8*E*B*B*m[i])/(360*(1+E)) for i in range(T)]
cy=(432-4608*E-C)/(360*(T+T*T*E))
assert all(c>0 for c in coeff) and cy>0
P=add(base,*pairs,{mon((i,6)):c for i,c in enumerate(coeff+[cy])})
S={mon((i,1)):F(1) for i in range(T)}
target=scale(add(sq(S),{mon((Y,2)):F(-1)}),C)
assert op(P,Q)==target
# Conservative positivity proof uses only 0<=n_i,m_i<=36.
assert C-384-4512*E-36*360*(1+E)*A*A-36*8*E*B*B>0
# Global coordinate substitution: verify Q=(sum Dz^4+Dw^4)+eps Delta^2
# maps both lifted polynomials to opposite separator quadratics.  Expand in 18 vars.
G=2*T

def mul_g(p,q):
    out=defaultdict(F)
    for a,v in p.items():
        for b,w in q.items():out[tuple(x+y for x,y in zip(a,b))]+=v*w
    return {k:v for k,v in out.items() if v}

def pow_g(p,k):
    out={(0,)*G:F(1)}
    for _ in range(k):out=mul_g(out,p)
    return out

def gm(i,p=1):return tuple(p if j==i else 0 for j in range(G))

def lift(poly,swap=False):
    loc=[{gm(i+(T if swap else 0)):F(1)} for i in range(T)]
    loc.append({gm(i+(0 if swap else T)):F(1) for i in range(T)})
    cache=[[pow_g(u,k) for k in range(7)] for u in loc]
    result=defaultdict(F)
    for a,c in poly.items():
        z={(0,)*G:c}
        for i,k in enumerate(a):
            if k:z=mul_g(z,cache[i][k])
        for k,v in z.items():result[k]+=v
    return {k:v for k,v in result.items() if v}

Lglob={gm(i,2):F(1) for i in range(G)}
Qglob=add({gm(i,4):F(1) for i in range(G)},scale(sq(Lglob),E))
P1=lift(P);P2=lift(P,True)
assert op(P1,Qglob)==lift(target)
assert op(P2,Qglob)==lift(target,True)
assert not add(op(P1,Qglob),op(P2,Qglob))
print('PASS',len(base),'base monomials;',len(pairs),'off-diagonal squares;',len(P),'local terms;',len(P1)+len(P2),'lifted terms;')
print('positive coefficient bounds:',float(min(coeff)),float(cy),'counts',n,m)
print('strict global Q annihilates P, exact rational arithmetic')
