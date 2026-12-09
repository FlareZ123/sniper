#!/usr/bin/env python3
"""Exact GF(49) projective polarity and greedy arithmetic checks.
Not an enumeration of orientations; uniform orientation bound is analytic.
Field elements a+bi (a,b mod 7) encoded a+7*b, i^2=-1.
"""
from itertools import product

Q = 49
N = Q*Q+Q+1


def mul(x, y):
    a,b = x%7,x//7
    c,d = y%7,y//7
    return (a*c-b*d)%7 + 7*((a*d+b*c)%7)


def add(x, y):
    return (x%7+y%7)%7 + 7*((x//7+y//7)%7)


def dot(x, y):
    return add(add(mul(x[0], y[0]), mul(x[1], y[1])),mul(x[2], y[2]))


def main():
    assert all(any(mul(a,b)==1 for b in range(1,Q)) for a in range(1,Q))
    points = [(1,a,b) for a,b in product(range(Q),repeat=2)] + [(0,1,a) for a in range(Q)] + [(0,0,1)]
    assert len(set(points))==N==2451
    rows = [0]*N
    for i,x in enumerate(points):
        for j in range(i,N):
            if dot(x,points[j])==0:
                rows[i] |= 1<<j
                rows[j] |= 1<<i
    assert all(row.bit_count()==50 for row in rows)
    loops=sum((row>>i)&1 for i,row in enumerate(rows))
    assert loops==50
    count=0
    for i,x in enumerate(rows):
        for j in range(i+1,N):
            assert (x & rows[j]).bit_count()==1
            count+=1
    t=N;k=0
    while t>344:
        t -= (t-258+85)//86
        k+=1
    assert (k,t)==(243,343)
    assert 2*(k+344)==1174< (N+1)//2 ==1226
    print(f'PASS field GF(49), {N} projective points, {loops} loops, {count} distinct row pairs, each intersection one; recurrence {k} steps, remainder {t}.')

if __name__=='__main__':
    main()
