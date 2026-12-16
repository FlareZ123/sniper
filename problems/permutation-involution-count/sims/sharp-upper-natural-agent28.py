#!/usr/bin/env python3
"""Exact natural-top fiber and recurrence certificates."""
from fractions import Fraction as F
from math import factorial

def masks(k, kind):
    if kind == "zero":
        return (0,)
    if kind == "const":
        return (0, (1 << k) - 1)
    if kind == "even":
        return tuple(v for v in range(1 << k) if v.bit_count() % 2 == 0)
    if kind == "full":
        return tuple(range(1 << k))
    raise ValueError(kind)

def codes(k):
    return ("zero", "const", "full") if k == 2 else ("zero", "const", "even", "full")

def top(k, kind):
    order = factorial(k) // (1 if kind == "S" else 2)
    counts = tuple((s, factorial(k)//(2**s*factorial(s)*factorial(k-2*s)))
                   for s in range(k//2+1)
                   if kind == "S" or s % 2 == (kind == "odd"))
    return order, counts

def tops(k):
    return ("S", "odd") if k == 2 else ("S", "A", "odd")

def binary(k, kind, s):
    l = len(masks(k, kind))
    d = l.bit_length()-1
    if kind in ("zero", "const"):
        rank = 0
    elif kind == "full":
        rank = s
    else:
        rank = s - int(2*s == k)
    return 2**(d-rank)

def general(k, b, d, e, kind, s):
    L = masks(k, kind)
    best = 0
    for v0 in range(1 << k):
        total = 0
        for w in L:
            v = v0 ^ w
            if any(((v >> (2*j)) ^ (v >> (2*j+1))) & 1 for j in range(s)):
                continue
            t = (v >> (2*s)).bit_count()
            z = 3**min(e,s+t)
            if b == 4:
                z *= 2**min(d,2*k-2*s-t)
            total += z
        best = max(best,total)
    return best

def line(k,b,d,kind,s):
    assert kind in ("zero","const") and d % 2 == 0
    m = d//2
    plus = 2**(2*min(m,k-s))
    minus = 3*2**m
    if b == 3:
        assert d == 0
    return max(plus,minus) if kind == "zero" else plus+minus

def states(k,b):
    for kind in codes(k):
        L = masks(k,kind)
        if b == 2:
            yield kind,0,0
            continue
        es = range(k+1) if kind in ("zero","const") else (0,k)
        for e in es:
            if b == 3:
                ds = (0,)
            elif e == 0:
                ds = range(2*k+1)
            elif e == 1:
                ds = range(0,2*k+1,2)
            else:
                ds = (0,2*k)
            for d in ds:
                yield kind,d,e

def check_small():
    total=0
    for b,cut in ((2,12),(3,5),(4,3)):
        for k in range(2,cut+1):
            worst=F(0)
            equality=[]
            for kind,d,e in states(k,b):
                h = 2**d * 3**e * len(masks(k,kind))
                if b == 2:
                    fun=lambda s:binary(k,kind,s)
                elif e == 1:
                    fun=lambda s:line(k,b,d,kind,s)
                else:
                    fun=lambda s:general(k,b,d,e,kind,s)
                for c in tops(k):
                    q,ms=top(k,c)
                    num=sum(m*fun(s) for s,m in ms)
                    rel=F(num*num,h*q)**4 / F(9,2)**(b*k)
                    assert rel <= 1,(b,k,kind,d,e,c,rel)
                    total+=1
                    worst=max(worst,rel)
                    if rel == 1:
                        equality.append((kind,d,e,c))
            print("small",b,k,"max relative eighth power",worst,"equality",equality)
    return total

def check_large_seeds():
    total=0
    for b,a,z,cut in ((2,F(2),F(71,100),12),
                       (3,F(3),F(58,100),5),
                       (4,F(9,2),F(1,2),3)):
        assert (1-z)**2 * (cut+3)>=1
        for k in (cut+1,cut+2):
            for c in tops(k):
                q,ms=top(k,c)
                num=sum(m*z**s for s,m in ms)
                assert (num*num*a**k/q)**4 < F(9,2)**(b*k)
                total+=1
    return total

def check_primitive():
    P=[1]+[0]*299
    for j in range(1,len(P)):
        for n in range(j,len(P)):
            P[n]+=P[n-j]
    assert all(F(p**4) < F(9,2)**n for n,p in enumerate(P) if n>=10)
    for k in range(2,12):
        for c in tops(k):
            q,ms=top(k,c)
            num=sum(m for s,m in ms)
            assert F(num*num,q)**4 <= F(9,2)**k, (k,c)

if __name__=="__main__":
    print("PASS",check_small(),"small fiber inequalities;",
          check_large_seeds(),"large-top recurrence seeds")
    check_primitive()
    print("PASS partition and unweighted natural seed inequalities")
