#!/usr/bin/env python3
"""Exact finite digit-score variance bound and optional numerical triple-family check."""
from itertools import combinations_with_replacement
from math import comb, log

def check(shifts, d):
    r = len(shifts)
    L = 1 << d
    # r^2 L times sum of per-bit energies. Formula follows from
    # E[f_b(X-c_i)f_b(X-c_j)] = 1 - 4*cyclic_distance/P.
    z = 0
    for b in range(d):
        P = 1 << (b+1)
        dist = 0
        for i in shifts:
            for j in shifts:
                t = (i-j) % P
                dist += min(t, P-t)
        z += r*r*L - 4*(L//P)*dist
    # sum E_b >= d/r^2 - (1-1/r^2)/3
    assert 3*z >= (3*d-r*r+1)*L, (shifts,d,z)

def center(m):
    L = 1 << m
    a = (L-1)//3
    b = L-a
    n = m+2
    cnt = [0]*(2*L)
    sm = [0]*(2*L)
    ss = [0]*(2*L)
    for shift,k in [(0,0),(a,1),(b,1),(L,2)]:
        for x in range(L):
            y = 2*(x.bit_count()+k)-n
            s = x+shift
            cnt[s] += 1
            sm[s] += y
            ss[s] += y*y
    num = sum(sm[i]**2/(n*cnt[i]) - (cnt[i]-ss[i]/n)*log(cnt[i])
              for i in range(2*L) if cnt[i])
    return num/(4*L), [r*cnt.count(r)/(4*L) for r in (1,2,3,4)]

if __name__ == "__main__":
    total = 0
    for r in range(1,7):
        for d in range(1,7):
            L=1<<d
            if comb(L+r-1,r)>100000:
                continue
            for shifts in combinations_with_replacement(range(L),r):
                check(shifts,d)
                total+=1
    print("PASS exact variance inequalities:",total)
    for m in range(4,17,2):
        print(m,center(m))
