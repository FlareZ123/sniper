#!/usr/bin/env python3
"""Exact certificate for the rational sharp P3 retained-prefix dual.

Standard-library rational arithmetic only.  The analytic manuscript proves
the unbounded statements; this checks its identities and finite witnesses.
"""

from fractions import Fraction as F
from itertools import product

ARCS = ((0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1))
WEIGHTS = (30, 35, 0, 0, 40, 56)
UNIT = [tuple(F(i == j) for i in range(8)) for j in range(8)]


def lin(*terms):
    return tuple(sum(F(scale)*row[i] for scale, row in terms) for i in range(8))


GU = lin((1, UNIT[2]), (-1, UNIT[0]))
GV = lin((1, UNIT[3]), (1, UNIT[0]))
GR = lin((1, UNIT[4]), (-1, UNIT[1]))
GS = lin((1, UNIT[5]), (1, UNIT[1]))
GP = lin((1, UNIT[6]), (1, UNIT[0]), (-1, UNIT[1]))
GQ = lin((1, UNIT[7]), (-1, UNIT[0]), (1, UNIT[1]))
T1 = lin((1, UNIT[5]), (1, UNIT[6]), (-1, UNIT[3]))
T2 = lin((1, UNIT[3]), (1, UNIT[7]), (-1, UNIT[5]))
COSTS = ((5, 0, 0, 0, 0, 0, 56, 40),
         (-11, 16, 0, 0, 0, 0, 0, 0),
         (-16, 16, 35, 30, 0, 0, 0, 0))
HESSIAN = [[F(0)]*8 for _ in range(8)]
for i, j, v in ((0, 0, 41), (0, 1, -16), (0, 2, -20), (0, 7, -32),
                (1, 1, 16), (1, 2, 20), (1, 3, 30), (3, 3, 50),
                (3, 5, -20), (5, 5, 20), (5, 7, -12), (7, 7, 12)):
    HESSIAN[i][j] = HESSIAN[j][i] = F(v)


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def potential(z):
    x, y, u, v, r, s, p, q = z
    return (F(41, 2)*x*x - 16*x*y + 8*y*y - 20*x*u - 32*x*q
            + 20*y*u + 30*y*v + (5*v-2*s)**2 + 6*(s-q)**2)


def verify_residuals():
    count = 0
    for owner in range(3):
        for first, second in product((0, 1), repeat=2):
            v = [F(0)]*8
            if owner == 0:
                v[0] = v[1] = -1
                v[3], v[5] = first, second
                if (first, second) == (0, 0):
                    residual = lin((30, GV), (8, UNIT[7]), (56, UNIT[6]))
                elif (first, second) == (0, 1):
                    residual = lin((30, GV), (20, T2), (56, UNIT[6]))
                elif (first, second) == (1, 0):
                    residual = lin((30, GP), (6, UNIT[6]), (8, UNIT[7]), (20, T1))
                else:
                    residual = lin((30, GP), (26, UNIT[6]), (20, UNIT[7]))
                correction = {(0, 0): F(25, 2), (0, 1): F(45, 2),
                              (1, 0): F(15, 2), (1, 1): F(-5, 2)}[first, second]
            elif owner == 1:
                v[0] = 1
                v[2], v[7] = first, second
                if (first, second) == (0, 0):
                    residual = lin((20, GU), (32, GQ))
                elif (first, second) == (0, 1):
                    residual = lin((20, UNIT[2]), (12, GS), (20, GQ))
                elif (first, second) == (1, 0):
                    residual = lin((20, GU), (12, GQ), (20, UNIT[7]))
                else:
                    residual = lin((20, UNIT[2]), (20, UNIT[7]), (12, GS))
                correction = {(0, 0): F(41, 2), (0, 1): F(-11, 2),
                              (1, 0): F(1, 2), (1, 1): F(-51, 2)}[first, second]
            else:
                v[1] = 1
                v[4], v[6] = first, second
                residual = lin((15, UNIT[2]))
                correction = F(8)
            derivative = tuple(dot(row, v) for row in HESSIAN)
            assert lin((1, COSTS[owner]), (-1, derivative)) == residual
            assert dot(v, derivative)/2 == correction
            count += 1
    return count


def next_state(z, owner):
    x, y, u, v, r, s, p, q = z
    if owner == 0:
        x -= 1
        y -= 1
    elif owner == 1:
        x += 1
    else:
        y += 1
    return (x, y, max(u, x), max(v, -x), max(r, y), max(s, -y),
            max(p, y-x), max(q, x-y))


def reverse_data(word):
    z = (0,)*8
    value = 0
    ending_b = bool(word) and word[-1] == 1
    for owner in reversed(word):
        cost = dot(COSTS[owner], z)
        new = next_state(z, owner)
        assert all(dot(row, z) >= 0 for row in (GU, GV, GR, GS, GP, GQ, T1, T2))
        excess = cost - (potential(new)-potential(z))
        if ending_b:
            if owner == 0:
                record = new[3] > z[3] or new[5] > z[5]
                assert excess >= (F(-45, 2) if record else F(51, 2))
            elif owner == 1:
                record = new[2] > z[2] or new[7] > z[7]
                assert excess >= (F(-1, 2) if record else F(63, 2))
            else:
                assert excess >= 7
        value += cost
        z = new
    if ending_b:
        a, b, c = (word.count(i) for i in range(3))
        bound = (potential(z)+F(51, 2)*a+F(63, 2)*b+7*c
                 -48*(z[3]+z[5])-32*(z[2]+z[7]))
        assert value >= bound
    return value, z


def defect(word, observer, target):
    height = 0
    values = []
    for owner in word:
        height += int(owner == target)-int(owner == observer)
        values.append(height)
    future = -10**30
    answer = 0
    for owner, height in zip(reversed(word), reversed(values)):
        future = max(future, height)
        answer += height if owner in (observer, target) else future
    return answer


def balanced_words(n):
    def generate(prefix, counts):
        if len(prefix) == 3*n:
            yield tuple(prefix)
        else:
            for i in range(3):
                if counts[i] < n:
                    counts[i] += 1
                    prefix.append(i)
                    yield from generate(prefix, counts)
                    prefix.pop()
                    counts[i] -= 1
    yield from generate([], [0, 0, 0])


def verify_finite_prefixes():
    total = 0
    for length in range(1, 9):
        for first in product(range(3), repeat=length-1):
            word = first+(1,)
            reverse, state = reverse_data(word)
            actual = sum(w*defect(word, i, j) for w, (i, j) in zip(WEIGHTS, ARCS))
            a, b, c = (word.count(i) for i in range(3))
            assert actual == reverse+len(word)*(5*a+11*b-16*c)
            total += 1
    return total


def verify_balanced_heads():
    total = dilations = 0
    for n in (1, 2, 3):
        for word in balanced_words(n):
            reverse, state = reverse_data(word)
            actual = sum(w*defect(word, i, j) for w, (i, j) in zip(WEIGHTS, ARCS))
            assert actual == reverse
            assert actual >= potential(state)
            assert potential(state) == (5*state[3]-2*state[5])**2+6*(state[5]-state[7])**2
            if n <= 2:
                for d in (2, 3):
                    expanded = tuple(i for i in word for _ in range(d))
                    _, enlarged_state = reverse_data(expanded)
                    assert enlarged_state == tuple(d*z for z in state)
                    for i, j in ARCS:
                        assert defect(expanded, i, j) == d*d*defect(word, i, j)
                        dilations += 1
            total += 1
    families = 0
    for n in range(1, 21):
        for a in range(1, n+1):
            word = [2]*n+[1]*a+[0, 1]*(n-a)+[0]*a
            actual, state = reverse_data(word)
            assert state[3] == a and state[5] == state[7] == n
            assert actual == (5*a-2*n)**2+25*(n-a)
            families += 1
    return total, dilations, families


if __name__ == '__main__':
    identities = verify_residuals()
    prefixes = verify_finite_prefixes()
    heads, dilations, families = verify_balanced_heads()
    print('PASS exact residual identities and quadratic corrections:', identities)
    print('PASS finite retained-prefix inequalities and translations:', prefixes)
    print('PASS balanced-head inequalities:', heads,
          'exact dilation arc identities:', dilations,
          'coupled-head formulas:', families)
