#!/usr/bin/env python3
"""Scalar certificate for the all-binary-rank>=3 collision-free theorem.

No group enumeration, floating-point arithmetic, or prior rank cutoff.
The manuscript proves the unbounded tail m>=200 analytically.
"""
def F(m):
    return 1 + (m+1)**2//4


def greedy(m, b):
    z = 1
    for i in range(b):
        x = m-i
        assert x > 0
        olson = min((z+2)//2, (x+5)//4)
        avg = (z*max(0, x+1-z)+x-1)//x
        z += max(olson, avg)
    return z


def main():
    rows = []
    for m in range(27, 200):
        b = m//4 + int(m in (27, 31))
        z = greedy(m, b)
        payment = (m-b)**2 - 2*F(m)
        growth = 7*z - (F(m)-1)
        assert 0 <= b < m and payment >= 0 and growth > 0, (m,b,z,payment,growth)
        rows.append((growth, m, b, z, payment))
    print('PASS:', len(rows), 'scalar cardinalities, minimum growth slack', min(rows),
          'minimum payment slack', min(x[4] for x in rows))


if __name__ == '__main__':
    main()
