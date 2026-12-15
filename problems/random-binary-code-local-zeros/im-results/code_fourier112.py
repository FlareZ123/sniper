#!/usr/bin/env python3
"""Exact finite checks for the modular-Fourier triple-multiplicity bound.
The script does not use samples as evidence for the asymptotic probability estimate.
"""
from itertools import product
from math import isqrt
from random import Random
from collections import Counter


def qafter(a, b):
    q = (sum(a) + 2*sum(b[i][j] for i in range(6) for j in range(i+1, 6))) % 4
    return [(a[i]+q+2*(a[i]+sum(b[i][j] for j in range(6) if j != i)))%4 for i in range(6)]


def phase(z):
    return ((1,0),(0,-1),(-1,0),(0,1))[z%4]


def add(a,b): return (a[0]+b[0], a[1]+b[1])
def sub(a,b): return (a[0]-b[0], a[1]-b[1])
def scale(a,m): return (a[0]*m, a[1]*m)


def cross(M,a,b,imag):
    total=(0,0)
    for i,j in product(range(6),repeat=2):
        # Literal matrix multiplication by I + aJ and I + bJ.
        z=sum((int(i==u)+a)*M[u][v]*(int(v==j)+b)
              for u,v in product(range(6),repeat=2))%2
        total=add(total,phase(imag+2*z))
    return total


assert qafter([1]*6,[[0]*6 for _ in range(6)])==[1]*6
assert all(phase(1+2*b)==(0,-phase(2*b)[0]) for b in range(2))
print('PASS: new neutral imaginary block and cross-axis rotation')

# Three groups with 2 real-left, 2 imaginary-left and 3 right blocks.
# Direct cross-pair phase evaluation versus the exact Boolean bilinear expansion.
# Equal radical-restriction pairs contribute zero, as formalized in Lean.
rng=Random(112513650)
checks=0
for _ in range(24):
    values={}
    for i,j in product(range(4),range(3)):
        M=[[rng.randrange(2) for _ in range(6)] for _ in range(6)]
        values[i,j]=[cross(M,a,b,i>=2) for a,b in product(range(2),repeat=2)]
    for X in product(range(2),repeat=4):
        for Y in product(range(2),repeat=3):
            direct=(0,0)
            bilinear=(0,0)
            for i,j in values:
                c,cy,cx,cxy=values[i,j]
                T=add(sub(sub(cxy,cx),cy),c)
                assert T[1 if i<2 else 0]==0
                direct=add(direct,values[i,j][2*X[i]+Y[j]])
                term=add(add(c,scale(sub(cx,c),X[i])),scale(sub(cy,c),Y[j]))
                bilinear=add(bilinear,add(term,scale(T,X[i]*Y[j])))
            assert direct==bilinear
            checks+=1
print(f'PASS: {checks} exact three-group mixed-coefficient identities')

# Verify the integer-frequency multiplier and shell counting geometry
# on small odd moduli. All inequalities are exact integers (no float tolerance).
checks=0
for P in range(3,128,2):
    freq=Counter(max(min(32*a%P,(-32*a)%P), min(32*b%P,(-32*b)%P))
                 for a,b in product(range(P),repeat=2))
    assert freq[0]==1
    assert all(freq[r]==8*r for r in range(1,P//2+1))
    for t in range(1,129):
        for r in range(1,P//2+1):
            ell=isqrt(P*P//(16*r*r*t))
            if ell<2: ell=1
            assert 1<=ell and 2*ell*r<=P
            assert 64*t*(ell*r)**2>=P*P
            # P/ell >= min(P, r sqrt(t)).
            assert ell==1 or P*P>=ell*ell*r*r*t
            checks+=1
print(f'PASS: {checks} exact multiplier inequalities and all odd-modulus frequency shells through 127')
