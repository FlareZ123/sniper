#!/usr/bin/env python3
"""Independent exact finite certificate for direct-density-agent66.md."""
from fractions import Fraction
from itertools import product

B=128
L=0x9d8c14d5c9d961184676f1126987d62c
R=0x1481f491594406255ca689dbbe439728
U=set(range(B))
def bits(x):
    assert 0<=x<1<<B
    return {i for i in U if (x>>i)&1}
def sums(a,b):
    return {x+y for x,y in product(a,b)}
l,r=bits(L),bits(R)
for a,b,expected,early in [
    (l,r,([0,1,2,3,9],[0,1,2,3,4,5,7,9],[0,1,2,3,4,9,16]),(31,34)),
    (U-l,U-r,([3],[],[16]),(34,31))]:
    aa,bb,ab=sums(a,a),sums(b,b),sums(a,b)
    missing=tuple(sorted(U-z) for z in (aa,bb,ab))
    assert missing==expected,(missing,expected)
    assert 2*len(missing[2])-len(missing[0])-len(missing[1])==1
    assert set(range(128,193))<=aa and set(range(128,193))<=bb
    assert (len(a&set(range(65))),len(b&set(range(65))))==early
    print("seed",missing,"early counts",early)

base=4*(384*Fraction(1,2)**31+8*Fraction(3,4)**64)
assert base<Fraction(1,100)
print("exact base failure bound:",base)

# Literal single-colour small seed; the analytic argument extends every M>=14.
for m in range(14,101):
    a={0,1,2,4}|set(range(7,m))
    b={0,1,3}|set(range(7,m))
    assert set(range(2*m-1))-sums(a,a)==set()
    assert set(range(2*m-1))-sums(b,b)=={5}
    assert set(range(7))-sums(a,b)=={6}

# Independent finite diagnostic of the general matching-survival lemma.
# Analytic proof and Lean cover all parameters; this is not an exhaustive
# proof of the unbounded probability argument.
cases=0
for m in range(1,31):
    for spacing in (8*m,9*m,12*m):
        for a in (m,2*m):
            for s in range(max(spacing,3*a),max(spacing,3*a)+10*m):
                blocked=lambda x:x>=spacing and x%spacing<m
                pairs=[(x,s-x) for x in range(a,(s+1)//2)]
                survived=sum(not blocked(x) and not blocked(y) for x,y in pairs)
                assert 4*survived>=s-2*a,(m,spacing,a,s,survived)
                cases+=1
print("PASS: literal masks, rational inequality, dense seeds, matching diagnostics",cases)
