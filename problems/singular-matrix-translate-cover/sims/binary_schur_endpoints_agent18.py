#!/usr/bin/env python3
"""Exact GF(2) evaluation-code checks for the two-row endpoint theorem."""
from itertools import combinations


def data(r):
    n = 1 << (2*r)
    one = (1 << n)-1
    e = [sum(1 << x for x in range(n) if (x >> i) & 1)
         for i in range(2*r)]
    m = [one] + e + [(e[i] & e[r+j]) ^ (e[j] & e[r+i])
                     for i,j in combinations(range(r), 2)]
    return n,one,e,m


def insert(b, x):
    while x:
        i = x.bit_length()-1
        if i not in b:
            b[i] = x
            return
        x ^= b[i]


def powers(r):
    n,one,e,m = data(r)
    b = {n-1: one}
    out = [b]
    for _ in range(r+1):
        c = dict(b)
        for a in b.values():
            for z in m:
                insert(c, a & z)
        out.append(c)
        b = c
    return out


def odd_dot(a,b):
    return (a & b).bit_count() & 1


def projection_dual(r):
    n,one,e,_ = data(r)
    b = {}
    for a in range(1 << r):
        for row in (0,1,2):
            w = 0
            for X in range(n):
                x,y = X & ((1 << r)-1), X >> r
                u = (x,y,x^y)[row]
                if u == a:
                    w |= 1 << X
            insert(b,w)
    for i in range(r):
        insert(b,e[i] & e[r+i])
    return b


def exception3():
    _,_,e,_ = data(3)
    w = 0
    for i,j in combinations(range(3),2):
        w ^= e[i] & e[3+j]
    for i in range(3):
        a = e[3+i]
        for j in range(3):
            if i != j:
                a &= e[j]
        w ^= a
    return w


def gl2_support(r):
    n,_,_,_ = data(r)
    w = 0
    for X in range(n):
        x,y = X & ((1 << r)-1), X >> r
        if 0 < x < 4 and 0 < y < 4 and x != y:
            w |= 1 << X
    assert w.bit_count() == 6
    return w


expected = {2:[1,6,15,16],3:[1,10,41,63,64],4:[1,15,91,210,255,256],
            5:[1,21,176,585,930,1023,1024],6:[1,28,309,1408,2975,3906,4095,4096]}
for r, dims in expected.items():
    pp = powers(r)
    got = [len(b) for b in pp]
    assert got == dims, (r,got,dims)
    c = pp[r-1]
    D = projection_dual(r)
    assert len(D) == 3*(1 << r)-2
    assert all(not odd_dot(a,b) for a in c.values() for b in D.values())
    g = gl2_support(r)
    assert all(not odd_dot(g,b) for b in D.values())
    if r == 3:
        exc = exception3()
        assert all(not odd_dot(a,exc) for a in c.values())
        assert odd_dot(g,exc)
        insert(D,exc)
    assert len(c)+len(D) == 1 << (2*r)
    print(f'r={r}: dimensions {got}; endpoint codim {len(D)} PASS')
