#!/usr/bin/env python3
"""Exact arithmetic and parity regression for the prime-local split obstruction.
The universal arguments are in the manuscript; the finite checks do not prove
existence/nonexistence of the six remaining projection graph cases.
"""
from itertools import product
from math import prod

def chi(x,p):
    z=pow(x%p,(p-1)//2,p)
    assert z in (1,p-1)
    return 1 if z==1 else -1

EXPECTED={
    11:(-1,-1,1,-1,-1),13:(1,-1,1,-1,-1),
    17:(1,1,1,-1,-1),19:(-1,-1,1,1,1),
    23:(-1,1,1,1,-1),37:(1,-1,1,-1,1),
    47:(-1,1,1,1,1),
}
for p,expected in EXPECTED.items():
    assert tuple(chi(x,p) for x in (-1,2,4,6,7))==expected
    for a,b,c in product(range(8),repeat=3):
        r=1+a+b+c
        if r%2: continue
        necessary=chi((-1)**(r//2)*7*2**a*4**b*6**c,p)==1
        exponents={11:r//2+a+c+1,13:a+c+1,17:c+1,
                   19:r//2+a,23:r//2+1,37:a+c,47:r//2}
        assert necessary==(exponents[p]%2==0)

old=[h for h in range(330) if (1692+h)%24==0]
new=[h for h in old if (1692+h)%48==0 and 41*(329-h)>=329]
assert old==list(range(12,325,24))
assert new==[36,84,132,180,228,276]
assert [(1692+h)//12 for h in new]==[144,148,152,156,160,164]
assert [329-h for h in new]==[293,245,197,149,101,53]
assert all((1517+h)%24==0 for h in range(19,260,24))

# Check diag(S^3)=S diag(S) mod 2 for all symmetric binary S up to size 5,
# using row bitsets and an independent two-stage matrix product over F2.
checked=0
for n in range(1,6):
    pairs=[(i,j) for i in range(n) for j in range(i,n)]
    for mask in range(1<<len(pairs)):
        rows=[0]*n
        for bit,(i,j) in enumerate(pairs):
            if mask>>bit&1:
                rows[i]|=1<<j
                rows[j]|=1<<i
        d=sum(((rows[i]>>i)&1)<<i for i in range(n))
        square=[sum(((row&rows[j]).bit_count()&1)<<j
                    for j in range(n)) for row in rows]
        for i in range(n):
            cube_diag=(square[i]&rows[i]).bit_count()&1
            assert cube_diag==((rows[i]&d).bit_count()&1)
        checked+=1

# Test the split determinant criterion for binary and quaternary diagonal
# forms over small odd fields, by independently finding maximal isotropic
# subspaces among normalized one-dimensional lines.
form_count=0
for p in (3,5,7):
    for n in (2,4):
        vectors=[v for v in product(range(p),repeat=n)
                 if any(v) and next(x for x in v if x)==1]
        for diagonal in product((1,next(x for x in range(2,p) if chi(x,p)==-1)),repeat=n):
            def dot(v,w):
                return sum(a*b*c for a,b,c in zip(diagonal,v,w))%p
            iso=[v for v in vectors if dot(v,v)==0]
            if n==2: split=bool(iso)
            else: split=any(dot(v,w)==0 for i,v in enumerate(iso) for w in iso[i+1:])
            assert split==(chi((-1)**(n//2)*prod(diagonal),p)==1)
            form_count+=1
print("PASS: seven prime character rows; 7*8^3 multiplicity checks")
print("PASS: exact high-label/rank/loop list",new)
print("PASS: diagonal-cube parity, matrices",checked)
print("PASS: finite-field maximal-isotropic determinant tests",form_count)
