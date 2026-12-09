#!/usr/bin/env python3
"""Exact first-defect counting via marked symmetric plane partitions.

No dependency on the monoid enumeration. Each generated upper triangular
array is coordinatewise nondecreasing. The formulas count complete labeled
chain operations, not just codewords. See first-defect-prefactor-agent22.md.
"""
from fractions import Fraction
from math import prod
import sys


def spp(g, p):
    if g == 0:
        yield ()
        return
    a = [[0] * g for _ in range(g)]
    cells = [(i, j) for i in range(g) for j in range(i, g)]
    def go(t):
        if t == len(cells):
            yield tuple(tuple(r) for r in a)
            return
        i, j = cells[t]
        lo = max(a[i-1][j] if i else 0, a[i][j-1] if j > i else 0)
        for h in range(lo, p+1):
            a[i][j] = a[j][i] = h
            yield from go(t+1)
    yield from go(0)


def product_count(g, p):
    return int(prod(Fraction(i+j+p-1, i+j-1)
                    for i in range(1, g+1) for j in range(i, g+1)))


def arch_type(n):
    total = generic = prefix = marked = arrays = 0
    for g in range(1, n-2):
        p = n-g-1
        H = p-1
        count = 0
        for W in spp(g, H):
            count += 1
            is_generic = all(len(set(row)) > 2 for row in W)
            for a in range(1, g+1):
                j = W[a-1][a-1]
                if a<g and W[0][a]<j: continue
                V = tuple(tuple(W[i][l]+int(i >= a or l >= a)
                                for l in range(g)) for i in range(g))
                if W[0][0] == 0:
                    marked += H-W[a-1][-1]
                if not set(range(p)).issubset({z for row in V for z in row}):
                    continue
                for k in range(j+1, p):
                    L = (k,)*a+(p,)*(g-a)
                    if not all(all(x<=y for x,y in zip(row,L)) or
                               all(x>=y for x,y in zip(row,L)) for row in V):
                        continue
                    m = V.count(L)
                    I = all(x==p for x in V[-1])
                    w = (1+(j+1)*m)*(1+(p-j-1)*I)
                    total += w
                    if all(all(x<=y for x,y in zip(row,L)) for row in V):
                        prefix += 1
                    if is_generic:
                        assert w == 1
                        generic += 1
        assert count == product_count(g, H)
        arrays += count
    return total, generic, prefix, marked, arrays


def fixed_two_type(n):
    # With no B below e, e=1, p=0, and g<=1; otherwise use the formula.
    total = int(n in (2,3))
    generic = 0
    for g in range(1, n-1):
        p = n-g-2
        for V in spp(g,p):
            is_generic=all(len(set(row)) > 2 for row in V)
            for a in range(1,g+1):
                for j in range(p+1):
                    low = {V[i][l] for i in range(a) for l in range(a)}
                    out = {V[i][l] for i in range(g) for l in range(g)
                           if i>=a or l>=a}
                    if max(low)>j or (out and min(out)<j):
                        continue
                    if not set(range(j)).issubset(low) or not set(range(j,p)).issubset(out):
                        continue
                    if a<g and V[a][a]!=p:
                        continue
                    low_flat = V[a-1] == (j,)*a+(p,)*(g-a)
                    high_flat = a<g and V[-1]==(p,)*g
                    w=(1+j*low_flat)*(1+(p-j)*high_flat)
                    total+=w
                    if is_generic:
                        assert w==1
                        generic+=1
    return total,generic


if __name__ == '__main__':
    # Independent triangular associative enumeration in first_defect_agent22.cpp.
    expected={1:(0,0),2:(0,1),3:(0,2),4:(0,3),5:(3,9),6:(19,28),
              7:(107,99),8:(624,409),9:(3994,2024),10:(29387,12142)}
    for n in range(1,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 11):
        a=arch_type(n);b=fixed_two_type(n)
        if n in expected: assert (a[0],b[0])==expected[n],(n,a,b)
        print(n,'arch D1',a,'fixed2 D1',b,flush=True)
