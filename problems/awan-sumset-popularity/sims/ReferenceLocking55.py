#!/usr/bin/env python3
"""Finite exact scalar/group checks for A55's reference locking refinements."""
from itertools import product
from random import Random

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def sub(a,b):
    return [(a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]

# Coefficients in ascending powers: tangent condition m^2=A+3X.
for A,B in product(range(-10,11), repeat=2):
    left=mul([B,2*A,3],[B,2*A,3])
    right=mul([0,4*B,4*A,4],[A,3])
    assert sub(right,left)==[-B*B,0,6*B,4*A,3]
counts=[1+sum((y*y-x**3+2*M*x)%5==0 for x,y in product(range(5),repeat=2)) for M in range(1,5)]
assert counts==[10,4,8,2]
assert all((u*u+2*u-1)%5 for u in range(5))
# At v5(X) != 1, the 3-division polynomial has a unique lowest valuation.
for v in range(-20,21):
    if v==1:continue
    vals=[4*v,1+3*v,2+2*v,4]
    assert vals.count(min(vals))==1
    assert vals.index(min(vals))==(0 if v<1 else 3)

# Signed image counts with a zero-dimensional cyclic factor allowed.
for dp,dm in product(range(8),repeat=2):
    N=2**max(dp,dm)
    image={((a+b)%2**dp,(a-b)%2**dm) for a,b in product(range(N),repeat=2)}
    expected=2**(dp+dm-int(dp>0 and dm>0))
    assert len(image)==expected
    if dp and dm: assert all((u-v)%2==0 for u,v in image)

# Arbitrary product of local cyclic groups, including sign ambiguity at order 2.
rng=Random(55)
for _ in range(200):
    ds=[rng.randrange(6) for _ in range(rng.randrange(1,8))]
    signs=[rng.choice([-1,1]) for _ in ds]
    N=2**max(ds)
    image={tuple((a+sg*b)%2**d for d,sg in zip(ds,signs)) for a,b in product(range(N),repeat=2)}
    dp=max((d for d,sg in zip(ds,signs) if sg==1),default=0)
    dm=max((d for d,sg in zip(ds,signs) if sg==-1),default=0)
    assert len(image)==2**(dp+dm-int(dp>0 and dm>0))

# Locking and exact parity-fiber count for every small power-of-two exponent.
for s in range(8):
    e=2**s
    for k0 in range(e+1):
        t=next((v for v in range(s) if (k0//2**v)%2),s)
        candidates=[k for k in range(e+1) if k%2==k0%2 and
                    next((v for v in range(s) if (k//2**v)%2),s)==t]
        if k0 not in (0,e,e//2):
            assert len(candidates)==2**(s-t-1)
        if s and k0==e//2:assert candidates==[k0]
        if k0 in (0,e) and s:assert candidates==[0,e]
        if s:assert all(e-k in candidates for k in candidates)
print('PASS: tangent polynomial, modulo-5 torsion obstruction, 64 signed image counts, 200 product groups, power-of-two locking counts')

# Test both reference sign branches on explicitly generated odd arguments.
from fractions import Fraction
def val(n,p):
    n=abs(n)
    if n==0:return 10000
    k=0
    while n%p==0:n//=p;k+=1
    return k
def modrat(x,p):
    assert x.denominator%p
    return x.numerator*pow(x.denominator,-1,p)%p
rng=Random(5507)
counts=[0,0,0,0]
for p,side in [(41,0),(31,1)]:
    root=next(i for i in range(1,p) if i*i%p==5)
    for branch in range(2):
        for _ in range(1000):
            if side==0: xr,yr=root,(-root if branch==0 else root)%p
            else: xr,yr=(0,root) if branch==0 else (root,0)
            x=xr+p*rng.randrange(2,500);y=yr+p*rng.randrange(2,500)
            x+=p*(x%2==0);y+=p*(y%2==0)
            if x==y:continue
            U=x*x-5;V=y*y-5;A=x*x+y*y-5;P=x*y
            if side==0:
                m=min(val(U,p),val(V,p));e=val(U*U+V*V,p)
                if not (0<2*m<e):continue
                X=Fraction(x*U+y*V,U-V)**2
                assert modrat(X,p)==(5 if branch==0 else -5)%p
            else:
                m=min(val(A,p),val(P,p));e=val(A*A-2*P*P,p)
                if not (0<2*m<e):continue
                X=Fraction(U,y)**2
                assert modrat(X,p)==(5 if branch==0 else 10)%p
            counts[2*side+branch]+=1
assert all(counts)
print('PASS: noncentral reference sign congruences (G+,G-,H+,H-):',counts)
