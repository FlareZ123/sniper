#!/usr/bin/env python3
"""Exact certificate for mass 204, PG(2,17), e=15 (J<=12) and e=14 (J=0).
No LP solver or third-party package is used in verification.
"""
from math import comb
from itertools import combinations_with_replacement


def histograms(e, jmax):
    W, Ebase = 216 + 17*e, 1812 - 119*e
    Emax = Ebase + 17*jmax
    def rec(i, w, E, h):
        if i == 10:
            if w % 10 == 0 and (E-Ebase) % 34 == 0:
                yield h, w//10, E
            return
        c = i*(10-i)
        for n in range(min(w//i, (Emax-E)//c)+1):
            yield from rec(i+1, w-i*n, E+c*n, h+(n,))
    yield from rec(1, W, 0, ())


def point_ok(h, F, E, e, jmax):
    d = (E-(1812-119*e))//17
    return any(J-d >= 0 and (J == 0 or sum(h)+F+(J-d)//2 >= 46+e)
               for J in range(0, jmax+1, 2))


# Unique full-point counts on tangent lines, indexed by intermediate weight.
NS = tuple(12*(12-i) % 17 for i in range(1, 10))
TS = tuple((i+10*n-12)//17 for i, n in enumerate(NS, 1))


def star_ok(h, F, E, e):
    I = sum(h)
    # These cases only have I<27; the blocking set theorem applies.
    assert I < 27
    line = I >= 18 and sum(a for a,n in zip(h,NS) if (35-I)*n <= F) >= 18
    if line:
        return True
    V = e*(e-1)+(1812-119*e-E)//17
    cap = [a*(F//n) for a,n in zip(h,NS)]
    for C in range(max(1,34-I), min(comb(F,2)//28,V//12)+1):
        L = max(0,2*(307-C)-18*I)
        if L > sum(cap):
            continue
        def lb(cost):
            todo, s = L, 0
            for i in sorted(range(9),key=lambda j:cost[j]):
                z=min(todo,cap[i]); s+=z*cost[i]; todo-=z
            assert todo == 0
            return s
        if lb([t*(t-1) for t in TS])+12*C > V:
            continue
        if lb(TS)+4*C > 12+18*e:
            continue
        if lb([comb(n,2) for n in NS])+28*C > comb(F,2):
            continue
        return True
    return False


# For each surviving (h,F), coefficients on line count, point incidences,
# and lexicographically ordered pairs of nonzero weight types.
CERT = {
    ((9, 6, 0, 1, 0, 0, 1, 0, 1), 43): (0, 19, 36, -73, 0, 61, -36, -3, -2, 2, 19, 0, 1, -8, -3, 39, 0, 0, 0, 33, 0, 30, 0, 35, -7, 0, 0, 11),
    ((10, 5, 0, 0, 1, 0, 0, 0, 4), 41): (-118, 93, 189, 255, 228, -20, 0, 0, 0, -10, -9, 0, 19, 0, -21, 0, 67, -38, 11, -26, 11),
    ((10, 6, 1, 0, 0, 1, 0, 0, 0), 44): (-86, 50, 101, -21, 0, -2, 0, 1, 0, 0, -6, 10, -29, -56, -12, 0, 50, 11, 0, 18, 4),
    ((11, 4, 0, 0, 0, 0, 0, 2, 4), 40): (-18, 10, 21, 12, 16, 0, 0, 0, 0, -2, -1, 0, -1, 1, -2, -1, 0, -1, -8, 1, 1),
    ((12, 2, 1, 0, 0, 0, 0, 1, 6), 39): (-240, 132, 277, 0, 124, 288, 0, 0, 0, 0, 0, 0, -12, 34, 0, 0, 0, -37, 0, 0, 0, 19, 0, 0, 0, 0, -28, 9),
    ((12, 6, 0, 0, 0, 0, 0, 0, 3), 42): (-10, 28, 56, 115, -46, 0, 0, 0, 0, 0, -19, 0, -7, -13, 14),
    ((13, 3, 0, 0, 0, 0, 1, 0, 5), 40): (-4, 6, 12, 0, 22, -6, 0, 0, 3, 0, -1, 1, 5, 0, -2, 0, 5, 0, 6, -4, 3),
    ((14, 0, 0, 0, 0, 1, 0, 0, 9), 37): (1, -7, 211, 130, -77, 116, -103, 0, -12, 0, 0, -12, 0, 0, 24),
    ((14, 5, 0, 0, 0, 0, 0, 1, 1), 43): (-133, 72, 148, 99, 128, 0, 10, 0, 0, 0, -10, 0, -13, 0, -14, 0, 0, -11, 0, 0, 5),
    ((15, 0, 0, 1, 0, 0, 0, 0, 8), 38): (-37, 19, 0, 42, 0, 51, 34, -61, -10, 0, -29, -6, 73, 12, 2),
    ((15, 3, 1, 0, 0, 0, 0, 0, 3), 42): (-24, 18, 75, 173, 113, -28, 64, 0, -23, 0, -14, 25, 5, -34, -2, 0, 39, -29, -4, -13, 14),
}


def vector(a, first, mult):
    return (first,)+tuple(mult*x for x in a)+tuple(
        comb(a[i],2) if i == j else a[i]*a[j]
        for i,j in combinations_with_replacement(range(len(a)),2))


def dot(x,y):
    assert len(x)==len(y)
    return sum(a*b for a,b in zip(x,y))


def verify_farkas(h,F,y):
    vals,H=zip(*((i,n) for i,n in enumerate(h+(F,),1) if n))
    def rec(j,m,w,a):
        if j==len(vals):
            if w>=12 and (w-12)%17==0:
                yield a
            return
        for n in range(min(m,H[j])+1):
            yield from rec(j+1,m-n,w+vals[j]*n,a+(n,))
    count=0
    for a in rec(0,18,0,()):
        assert dot(y,vector(a,1,1))>=0
        count+=1
    value=dot(y,vector(H,307,18))
    assert value<0 and count>0
    return count,value


def run(e,jmax):
    total=point=0; survivors=set()
    for h,F,E in histograms(e,jmax):
        total+=1
        if not point_ok(h,F,E,e,jmax):
            continue
        point+=1
        if star_ok(h,F,E,e):
            survivors.add((h,F))
    print(e,jmax,'histograms',total,'point screen',point,'star screen',len(survivors))
    if e==15:
        assert survivors==set(CERT)
        for h,F in sorted(survivors):
            print(h,F,verify_farkas(h,F,CERT[h,F]))
    else:
        assert not survivors


if __name__ == '__main__':
    run(15,12)
    run(14,0)
