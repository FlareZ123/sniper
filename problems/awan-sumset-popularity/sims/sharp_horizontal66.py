"""Exact diagnostics for sharp horizontal assembly (integer dyadic exponents)."""
from itertools import product, permutations
from fractions import Fraction
from random import Random

checks=0
for L in range(13):
    for A,B,M in product(range(L+1),repeat=3):
        D=min(A,B); N=max(A,B); C=min(B,M); E=min(D,C); F=max(D,C)
        # n=6 weight-band terms (the estimates also hold for n=5).
        assert L+3*A+3*B-2*D <= 5*L
        assert 3*L+3*A+3*B-D-5*N <= 3*L
        assert 2*L+3*A+2*B-2*D <= 5*L
        assert 4*L+3*A+2*B-D-5*N <= 4*L
        assert L+3*A+3*B+M-2*E-2*F <= 5*L
        assert 3*L+3*A+3*B+M-2*E-F-5*N <= 4*L
        # n=5 slope-fixed exact section terms.
        assert L+3*A+2*B-2*D <= 4*L
        assert 2*L+3*A+B-2*D+min(0,B-A) <= 4*L
        if M<=L+min(0,B-A):
            assert L+3*A+2*B+M-2*D-2*C <= 4*L
        if M<=B:
            assert L+3*A+2*B+M-2*D-2*C <= 4*L
        assert L+3*A+M-2*min(A,M) <= 4*L
        checks+=11
# The two short pivots on the square, with anchor in one opposite pair.
vertices=[(0,0),(1,1),(0,1),(1,0)]
for a in vertices:
    b=(1-a[0],1-a[1])
    for c in vertices:
        if c in (a,b): continue
        det=(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
        assert abs(det)==1
        checks+=1
# Convex samples, with t the omitted incoming diagonal suffix.
rng=Random(661215)
for _ in range(15000):
    r=rng.randint(1,32); U=rng.randint(1,100); V=rng.randint(U,4*U)
    slopes=sorted(rng.randrange(U+1) for _ in range(r+1))
    w=[V]
    for g in slopes: w.append(w[-1]+g)
    h=rng.randint(w[r],w[r+1])
    t=sum(U+w[j]>h for j in range(r))
    if t:
        assert w[r-t]>h-U
        assert t*(h-V-U)<=r*U
    if 0<t<r and w[r+1]>h:
        assert (t+2)*slopes[-1]>U
    checks+=3
print("PASS",checks,"exact scalar checks")
