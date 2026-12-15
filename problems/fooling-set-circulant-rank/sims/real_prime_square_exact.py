"""Check every residual orientation from real_support_screen.cpp exactly.
Run ./real_support_screen | python real_prime_square_exact.py.
The modular DFS prunes only full column rank, which is sound in char 0
by reduction Z[zeta_25] -> F_101, zeta_25 -> 16.
"""
import sys
from sympy.polys.domains import QQ
from collections import Counter
from math import gcd


def rank(rows,K):
    a=[list(r) for r in rows]; n=len(a); d=len(a[0]); k=0
    for j in range(d):
        i=next((i for i in range(k,n) if a[i][j]!=K.zero),None)
        if i is None: continue
        a[i],a[k]=a[k],a[i]
        v=a[k][j]; a[k]=[x/v for x in a[k]]
        for i in range(k+1,n):
            v=a[i][j]
            if v!=K.zero: a[i]=[x-v*y for x,y in zip(a[i],a[k])]
        k+=1
        if k==n: break
    return k

K=QQ.cyclotomic_field(25); z=K.unit; powers=[z**i for i in range(25)]
counts=Counter()
seen=set()
U=[u for u in range(25) if gcd(u,25)==1]
cache={}
for line in sys.stdin:
    tag,r,mask,modr,modaug,*S=line.split(); assert tag=='D'
    r,mask,modr,modaug=map(int,(r,mask,modr,modaug)); S=tuple(map(int,S))
    assert len(S)==r and (r,mask,S) not in seen; seen.add((r,mask,S))
    Z=[25-i if mask>>(i-1)&1 else i for i in range(1,13)]
    # Multiplication of either set by a unit is a Galois automorphism
    # of the full Fourier matrix (including the all-ones row).
    cs=min(tuple(sorted(u*s%25 for s in S)) for u in U)
    cz=min(tuple(sorted(u*z%25 for z in Z)) for u in U)
    if (cs,cz) not in cache:
        rows=[[powers[(i*j)%25] for j in cs] for i in cz]
        cache[cs,cz]=rank(rows,K),rank(rows+[[K.one]*r],K)
    k,k0=cache[cs,cz]
    assert k>=modr and k0>=modaug
    assert k0==k, ('FEASIBLE', S, Z,k,k0)
    counts[(r,k,k0)]+=1
assert len(seen)==160 and len(cache)==4, (len(seen),len(cache))
print('PASS: all modular-deficient leaves impossible exactly:', dict(counts))
