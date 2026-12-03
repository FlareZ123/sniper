#!/usr/bin/env python3
"""Exact recurrence and literal replay for Callan-Jelinek-Mansour Conj. 2(1)."""
from collections import Counter
from itertools import product
from math import comb
import sys


def avoid(e, cls):
    for i,x in enumerate(e):
        for j,y in enumerate(e[i+1:],i+1):
            for z in e[j+1:]:
                if cls == 'A': bad = (x == z > y or x == y > z or y < x < z)
                elif cls == 'B': bad = (x == z > y or x == y > z or x < z < y)
                else: bad = (x == z > y or x > y == z or x < z < y)
                if bad: return False
    return True


def label(e, cls):
    k = e.count(0)
    if cls == 'A':
        h = next((i for i,x in enumerate(reversed(e)) if x),len(e))
        return k-h,h
    b = next((i for i,x in enumerate(e) if x),len(e))
    return b,k-b


def step_a(w):
    a,h = w
    k = a+h
    yield (a+1,h) if a else (0,h+1)
    for i in range(1,k+1): yield i,0
    for i in range(max(a,1),k): yield i,k-i


def step_b(w):
    b,l = w
    k = b+l
    yield b+1,l
    if l == 0:
        for i in range(1,b+1): yield i,0
        for i in range(1,b): yield i,b-i
    else:
        for i in range(1,b+1): yield i,k-i


def advance(c,rule):
    r = Counter()
    for w,v in c.items():
        for x in rule(w): r[x] += v
    return r


def main(N=60, brute_n=8):
    A = Counter({(0,0):1})
    B = A.copy()
    for n in range(N+1):
        target = comb(2*n-2,n-1) if n else 1
        assert sum(A.values()) == target == sum(B.values())
        if n <= brute_n:
            ca,cb,cc = Counter(),Counter(),0
            for e in product(*(range(i) for i in range(1,n+1))):
                if avoid(e,'A'): ca[label(e,'A')] += 1
                if avoid(e,'B'): cb[label(e,'B')] += 1
                if avoid(e,'C'): cc += 1
            assert ca == A and cb == B and cc == target
        print(n,target,len(A),len(B),flush=True)
        if n<N: A,B = advance(A,step_a),advance(B,step_b)


if __name__ == '__main__':
    main(*(int(x) for x in sys.argv[1:]))
