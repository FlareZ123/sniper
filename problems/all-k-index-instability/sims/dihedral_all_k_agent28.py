#!/usr/bin/env python3
"""Finite certificates for the generalized-dihedral all-k theorem.
No external libraries. Encode r^a s^b as a+m*b.
"""
from itertools import combinations
from math import comb


def mul(a,b,m):
    return (a%m + (-1 if a>=m else 1)*(b%m))%m + m*((a>=m) != (b>=m))


def inv(a,m):
    return a if a>=m else (-a)%m


def maximal(A,B,m):
    products={mul(a,b,m) for a in A for b in B}
    return len(products)==len(A)*len(B) and all(
        any(mul(a,b,m) in products for a in A) for b in range(2*m))


LOW = [
    (6,3,(0,1,6),(0,2,4),(0,3,7,10)),
    (6,4,(0,1,6,7),(0,3),(0,2,4)),
    (8,3,(0,1,8),(0,2,4,6),(0,2,5,9,12)),
    (8,4,(0,1,2,8),(0,11),(0,4,9,13)),
    (8,5,(0,1,2,8,9),(0,4),(0,3,10)),
    (9,3,(0,1,2),(0,4,9,13),(0,3,6,9,12,15)),
    (9,4,(0,1,2,9),(0,3,6),(0,4,10,15)),
    (9,5,(0,1,2,3,9),(0,11),(0,4,10)),
    (9,6,(0,1,2,9,10,11),(0,4),(0,3,6)),
    (10,3,(0,1,2),(0,5,10,15),(0,3,6,10,13,16)),
    (10,4,(0,1,2,10),(0,3,12),(0,3,6,11)),
    (10,5,(0,1,2,3,10),(0,13),(0,5,11,16)),
    (10,6,(0,1,2,3,10,11),(0,5),(0,4,12)),
    (11,3,(0,1,11),(0,2,4,6,13),(0,2,5,8,12,15,18)),
    (11,4,(0,1,2,11),(0,3,14),(0,3,7,12,16)),
    (11,5,(0,1,2,3,11),(0,15),(0,5,12,18)),
    (11,6,(0,1,2,3,4,11),(0,13),(0,5,12)),
    (11,7,(0,1,2,3,11,12,13),(0,5),(0,4,14)),
]
assert {(m,k) for m,k,*_ in LOW} == {
    (m,k) for m in (6,8,9,10,11) for k in range(3,2*m//3+1)}
for m,k,A,B,C in LOW:
    assert len(set(A))==k and len(B)<len(C)
    assert maximal(A,B,m) and maximal(A,C,m)
print('small right witnesses:',len(LOW))

# Above the one-third threshold every packing has at most two members.
# Full stability then is equivalent to equality of the two full-D tests.
for m in (6,8,10):
    k=2*m//3+1; count=0
    for a in combinations(range(1,2*m),k-1):
        A=(0,)+a
        R={mul(inv(x,m),y,m) for x in A for y in A}
        L={mul(x,inv(y,m),m) for x in A for y in A}
        assert (len(R)==2*m)==(len(L)==2*m)
        count+=1
    assert count==comb(2*m-1,k-1)
    print('full stability exception:',m,k,count)

# Check S,T conditions directly in H=C_m x C_p, with p=1 permitted.
def high(m,p,k,Urows):
    H={(a,i) for a in range(m) for i in range(p)}
    S={(0,0),(1,0),(3,0)}
    U={(a,i) for i,row in enumerate(Urows) for a in row}
    T=H-U
    assert S<=U and len(S)+len(T)==k
    plus=lambda X,Y:{((a+b)%m,(i+j)%p) for a,i in X for b,j in Y}
    diff=lambda X:{((a-b)%m,(i-j)%p) for a,i in X for b,j in X}
    assert plus(S,T)==H and diff(S)|diff(T)==H

Trows={
    9:(2,4,6,7),11:(2,4,5,8,9),12:(2,4,5,6,9,10),
    13:(2,4,5,6,10,11),14:(2,4,5,6,7,11,12),
    15:(2,4,5,6,7,8,12,13),16:(2,4,5,6,7,11,13,14),
    17:(2,4,5,6,7,8,12,14,15),18:(2,4,5,6,7,8,9,13,15,16),
    19:(2,4,5,6,7,8,11,12,16,17),
}
assert set(Trows)=={9,*range(11,20)}
for m,T in Trows.items():high(m,1,2*m//3+1,[set(range(m))-set(T)])
print('small high witnesses:',len(Trows))

BASE=[
    (6,2,[[0,1,3],[0,1,2]]),
    (6,3,[[0,1,3],[0,1],[0,1,2]]),
    (8,2,[[0,1,3,5],[0,1,2,4]]),
    (10,2,[[0,1,3,5],[0,1,2,5,6,7]]),
    (10,5,[[0,1,3],[0,1,2,4,6],[0,1,2,4,6],[0,1,2,4],[0,1,2,4,6]]),
]
assert {(m,p) for m,p,U in BASE}=={(6,2),(6,3),(8,2),(10,2),(10,5)}
for m,p,U in BASE:high(m,p,p*(2*m//3)+1,U)
print('noncyclic exceptional-exponent bases:',len(BASE))
print('ALL PASS')
