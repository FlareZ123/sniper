"""Exact coefficient construction and Bernstein replay for A36 feedback bound.

Only the Python standard library is needed. All operations are rational.
Run from any directory: python3 verify_palette_feedback36.py
"""
from fractions import Fraction as Q
from math import comb, factorial, lcm

def poly(a):
    return [Q(a)]

def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]

def scale(a,c):
    return [v*c for v in a]

def sub(a,b):
    return add(a,scale(b,-1))

def mul(a,b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):
            out[i+j]+=u*v
    return out

def prod(*args):
    out=poly(1)
    for a in args:
        out=mul(out,a)
    return out

x=Q(2499,1000); d=x*x; c=Q(131,1000); eps=Q(1,100000)
l=[Q(0),Q(1)]; r=mul(l,l); s=sub(poly(1),r); t=sub(poly(Q(2,3)),r)
f0=sub(add(poly(4/d),scale(r,2)),scale(mul(r,r),d/4))
f1=add(poly(Q(9,2)/d),scale(r,Q(3,2)))
b0=add(poly(1-x),scale(f0,x))
N0=sub(scale(b0,4),scale(prod(add(l,poly(eps-c/16)),s,s),d))
N1=sub(add(scale(prod(t,sub(f1,f0)),4*x),scale(prod(s,s,b0),3)),
       scale(prod(add(l,poly(eps+15*c/16)),s,s,t),d))
expected=[
    (999600000000000,[457446468279229,-6242502999600000,
     19881907063441542,12485005999200000,-15548966927721171,
     -6242502999600000]),
    (2998800000000000,[980956750663258,-12485005999200000,
     36110251572678597,43697520997200000,-84059377946347068,
     -49940023996800000,70664189168005713,18727508998800000,
     -35100033741000900])
]
assert d==Q(6245001,1000000) and 1-x+4/x>0 and 4*(1-2/x)<1
count=0
for P,(den,p) in zip((N0,N1),expected):
    assert lcm(*(v.denominator for v in P))==den
    assert [v*den for v in P]==p
    k=len(p)-1; minimum=None
    for i in range(20):
        qs=[sum(p[h]*comb(h,j)*i**(h-j)*40**(k-h)
                for h in range(j,k+1)) for j in range(k+1)]
        for a in range(k+1):
            B=sum(qs[j]*comb(a,j)*factorial(j)*factorial(k-j)
                  for j in range(a+1))
            assert B>0
            v=Q(B,den*40**k*factorial(k))
            minimum=v if minimum is None else min(minimum,v)
            count+=1
    print("minimum exact Bernstein coefficient:",minimum)
assert count==300
print("PASS: exact endpoint, coefficients, all 300 Bernstein coefficients.")
