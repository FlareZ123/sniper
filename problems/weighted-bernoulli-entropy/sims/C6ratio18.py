#!/usr/bin/env python3
"""Exact sharp length-18 omitted-pair ratio certificate. Python 3, stdlib only.
On the closed odds interval [1/15,1/3], set t=(1+5X)/(15+15X), X>=0.
All operations below are exact integers, no probability sampling or logarithms.
"""
from math import comb, gcd

N = 18
D = (15, 15)
P = (1, 5)


def mul1(a, factor):
    l, h = factor
    return [l*a[0]] + [l*a[j]+h*a[j-1] for j in range(1,len(a))] + [h*a[-1]]


def mul(a, factor, n):
    for _ in range(n):
        a = mul1(a, factor)
    return a


def add(a,b):
    return [x+y for x,y in zip(a,b)]


def run():
    counts = [0]*5
    full = proper = skipped = tests = nodes = 0
    expected = [comb(N,j)*16**(N-j)*20**j for j in range(N+1)]

    def visit(f,k,last,g):
        nonlocal full, proper, skipped, tests, nodes
        nodes += 1
        if k == N:
            assert sum(counts) == N
            assert [sum(col) for col in zip(*f)] == expected
            assert all(not any(f[z]) for z in range(6) if z % g)
            if g == 1 and N-counts[2] < 3:
                skipped += 1
                return
            d = 2 if g == 1 else 1
            if g == 1:
                full += 1
            else:
                proper += 1
            lhs = [mul(f[z],D,d) for z in range(0,6,g)]
            rhs = [mul(f[z],P,d) for z in range(0,6,g)]
            assert all(len(a)==N+d+1 for a in lhs+rhs)
            for L,R in zip(zip(*lhs),zip(*rhs)):
                # Simultaneously proves every ordered comparison in J.
                assert min(L) >= 2*max(R), (tuple(counts), g, L, R)
                tests += 1
            return
        for a in range(last,6):
            counts[a-1] += 1
            child = [add(mul1(f[z],D),mul1(f[(z-a)%6],P)) for z in range(6)]
            visit(child,k+1,a,gcd(g,a))
            counts[a-1] -= 1

    visit([[1]]+[[0] for _ in range(5)],0,1,6)
    assert nodes == comb(N+5,5)
    assert (full,proper,skipped)==(7281,20,14)
    assert full+proper+skipped==comb(N+4,4)
    assert tests == 21*full+20*proper
    # Sharpness: at p=1/16, 17 copies of +1 violate the full-support gate.
    raw = [sum(comb(17,k)*15**(17-k) for k in range(z,18,6)) for z in range(6)]
    difference = 225*raw[5]-2*raw[1]
    assert difference == -42702455524621443525 < 0
    print(f'PASS length={N} nodes={nodes} full={full} proper={proper} skipped={skipped} coefficient_columns={tests} sharpness_difference={difference}')

if __name__ == '__main__':
    run()
