"""Finite diagnostics of the dependency closure; analytic proof is unbounded.
Run: python3 check_metered_closure_agent18.py
"""
from collections import Counter
from fractions import Fraction
from math import comb, factorial
from random import Random


def trace(a, n, t):
    x = []
    for p in a:
        occupied = set(x[max(0, len(x)-t):])
        while p in occupied:
            p += 1
        if p > n:
            return None
        x.append(p)
    return x


def check(a, x, n, t):
    m = len(a)
    r = 0
    occupied = set(x[max(0, m-t):])
    while n-r in occupied:
        r += 1
    assert r <= t
    if not r:
        return
    selected = {i for i in range(max(0, m-t), m) if x[i] > n-r}
    assert len(selected) == r
    Q = 2*t+1
    while True:
        q = len(selected)
        assert min(x[i] for i in selected) >= n-q+1
        assert min(selected) >= m-q*t
        if q == Q:
            assert all(a[i] >= n-Q-t+1 for i in selected)
            break
        frontier = {j for i in selected for j in range(max(0, i-t), i)
                    if a[i] <= x[j] < x[i]} - selected
        if not frontier:
            assert all(a[i] >= n-q+1 for i in selected)
            break
        selected.add(max(frontier, key=lambda j: x[j]))
    J = a[max(0,m-t):].count(n)
    C = sum(k*(sum(p >= n-k+1 for p in a[max(0,m-k*t):]) >= k)
            for k in range(2,Q))
    D = t*(sum(p >= n-Q-t+1 for p in a[max(0,m-Q*t):]) >= Q)
    assert r <= J+C+D


def exhaustive():
    checked = 0
    def descend(a, x, n, t):
        nonlocal checked
        check(a, x, n, t)
        checked += 1
        if len(a) == 7:
            return
        occupied = set(x[max(0,len(x)-t):])
        for p in range(1,n+1):
            v = p
            while v in occupied:
                v += 1
            if v <= n:
                descend(a+[p], x+[v], n,t)
    for n in range(1,6):
        for t in range(1,n+1):
            descend([], [], n,t)
    return checked


def random_cases():
    rng = Random(1807)
    checked = 0
    for _ in range(10000):
        t = rng.randint(1,15)
        n = rng.randint(t+1,60)
        a, x = [], []
        for _ in range(rng.randint(1,120)):
            occupied = set(x[max(0,len(x)-t):])
            # Uniform among preferences that succeed at this arrival.
            r = 0
            while n-r in occupied:
                r += 1
            p = rng.randint(1,n-r)
            v = p
            while v in occupied:
                v += 1
            a.append(p); x.append(v)
        assert trace(a,n,t) == x
        check(a,x,n,t)
        checked += 1
    return checked


def scalar_diagnostics():
    # Check conservative estimates at their worst n=64t^2. The proof uses
    # analytic inequalities, not this finite range.
    checked = 0
    for t in range(1,201):
        n = 64*t*t
        c = Fraction(17,16)
        B = t*c/n
        Q = 2*t+1
        F = sum(q*(q*q*B)**q/factorial(q) for q in range(2,Q))
        D = t*(3*t*(Q+t)*c/n)**Q
        assert F + D <= 54*Fraction(t*t,n*n)
        checked += 1
    return checked

if __name__ == '__main__':
    print('exhaustive successful prefixes:', exhaustive())
    print('random successful traces:', random_cases())
    print('scalar parameter checks:', scalar_diagnostics())
