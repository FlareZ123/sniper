#!/usr/bin/env python3
"""Exact rational certificate for the one-profile House rectangle bound.
No external libraries or floating-point arithmetic enter the proof.
"""
from fractions import Fraction as F

C = F(19397,5000)
L = C*(C-2)/(C-1)
U = L/(L-1)

def f(x):
    return C if x <= 1 else min(C, x/(x-1))

def bound(l1,u1,l2,u2):
    # Upper bound on chord weight and each height.
    w = (u2-L)/(u2-u1)
    A, B = f(l1), f(l2)
    a, b = max(F(0),l1-1), l2-1
    d = b-a
    assert 0 <= w <= 1 and d > 0
    # Fractional knapsack: maximize w*y1+(1-w)*y2
    # with a*y1+d*y2<=C and 0<=y1<=A, 0<=y2<=B.
    if w*d >= (1-w)*a:
        y1 = A if not a else min(A,C/a)
        y2 = min(B,(C-a*y1)/d)
    else:
        y2 = min(B,C/d)
        assert a > 0
        y1 = min(A,(C-d*y2)/a)
    return w*y1+(1-w)*y2

def verify():
    assert 1 < U < L < C
    todo=[(F(0),U,L,C,0)]
    leaves=nodes=depth=0
    largest=F(0)
    while todo:
        l1,u1,l2,u2,k=todo.pop()
        nodes+=1
        v=bound(l1,u1,l2,u2)
        if v < L:
            leaves+=1
            depth=max(depth,k)
            largest=max(largest,v)
            continue
        assert k < 40, (l1,u1,l2,u2,v)
        if u1-l1 >= u2-l2:
            s=(l1+u1)/2
            todo.extend(((l1,s,l2,u2,k+1),(s,u1,l2,u2,k+1)))
        else:
            s=(l2+u2)/2
            todo.extend(((l1,u1,l2,s,k+1),(l1,u1,s,u2,k+1)))
    assert nodes == 2*leaves-1
    print('PASS', 'C',C,'L',L,'U',U,'nodes',nodes,'leaves',leaves,'depth',depth,'max_bound',largest,'strict_margin',L-largest)

if __name__=='__main__':
    verify()
