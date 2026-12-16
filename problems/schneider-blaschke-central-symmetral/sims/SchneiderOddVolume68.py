#!/usr/bin/env python3
"""Exact volume/brightness polynomial for the certified orbit polytope.
Run next to SchneiderOdd68.py; uses only the Python standard library.
"""
from SchneiderOdd68 import G,P,REPS,act,mul,dot,canonical,det
from fractions import Fraction as F
from functools import lru_cache
from math import lcm,factorial

# For each vertex, the unique shift has the same active normal equations.
V={}
for x,w,d in REPS:
    for g in G:
        for e in (1,-1):
            X=tuple(F(z,d) for z in mul(e,act(x,g)))
            W=tuple(F(z,d) for z in act(w,g))
            if X in V: assert V[X]==W
            V[X]=W
assert len(V)==312
X=list(V);W=[V[x] for x in X]
# Work in 5 coordinates y_i=x_i-x_5; the Jacobian is constant and cancels.
def y(a):return tuple(z-a[-1] for z in a[:-1])
Y=list(map(y,X));Z=list(map(y,W))
facets={frozenset(i for i,x in enumerate(X) if dot(a,x)==1) for a,s in P}
assert len(facets)==120
facet=frozenset(i for i,x in enumerate(X) if dot(P[0][0],x)==1)

@lru_cache(None)
def children(face):
    if len(face)==1:return ()
    fs={face&f for f in facets};fs.discard(frozenset());fs.discard(face)
    return tuple(sorted((f for f in fs if not any(f<g for g in fs)),key=lambda f:tuple(sorted(f))))

@lru_cache(None)
def chains(face):
    if len(face)==1:return ((face,),)
    return tuple((face,)+c for f in children(face) for c in chains(f))

@lru_cache(None)
def center(face):
    return tuple(sum(Y[i][j] for i in face)/len(face) for j in range(5)),tuple(sum(Z[i][j] for i in face)/len(face) for j in range(5))

# Compute a rational determinant by clearing the denominator of each row.
def detq(rows):
    den=[lcm(*(z.denominator for z in r)) for r in rows]
    num=[[int(z*d) for z in r] for r,d in zip(rows,den)]
    prod=1
    for d in den:prod*=d
    return F(det(num),prod)

C=chains(facet)
assert all(len(c)==5 for c in C)
print('positive facet vertices',len(facet),'barycentric simplices',len(C))

def positive_cone(t):
    total=F(0)
    for chain in C:
        rows=[tuple(x+t*w for x,w in zip(*center(f))) for f in chain]
        d=detq(rows)
        assert d
        total+=abs(d)
    return total/factorial(5)

# The face lattice is unchanged for |t|<1/5, hence each simplex determinant
# has constant sign and degree <=5 in t. Negation makes total volume even.
def volume(t):return 60*(positive_cone(t)+positive_cone(-t))
V0=volume(F(0))
t1=F(1,20);t2=F(1,10)
v1=volume(t1)/V0;v2=volume(t2)/V0
# v(t)=1+c2*t^2+c4*t^4.
c4=((v2-1)/(t2*t2)-(v1-1)/(t1*t1))/(t2*t2-t1*t1)
c2=(v1-1)/(t1*t1)-c4*t1*t1
print('V_y(0)=',V0,'v coefficients',c2,c4)
# An independent third evaluation validates interpolation.
t3=F(3,20)
assert volume(t3)/V0==1+c2*t3*t3+c4*t3**4
# Uniform support displacement gives beta(t) = v(t)-t*v'(t)/5.
beta=1+F(3,5)*c2*t1*t1+F(1,5)*c4*t1**4
print('t=1/20: v=',v1,'beta=',beta,'alpha=',1/beta)
delta2=(1-v1/beta)/3
assert 0<delta2<F(1,9)
print('matching planar delta^2=',delta2,'v2=',v1/beta)
print('EXACT VOLUME PASS')
