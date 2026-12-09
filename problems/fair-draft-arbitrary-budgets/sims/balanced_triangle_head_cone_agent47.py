#!/usr/bin/env python3
"""Exact certificate for the sharp balanced triangle-head inequality.

All arithmetic is integral or rational.  No optimizer is required.
The manuscript gives the unbounded proof; these are finite diagnostics.
"""

from fractions import Fraction as F
from itertools import permutations, product

ARCS = ((0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1))
WEIGHTS = (2, 3, 4, 5, 4, 7)
# Coordinates: x,y,U,V,R,S,P,Q.
UNIT = [tuple(F(i == j) for i in range(8)) for j in range(8)]


def lin(*terms):
    return tuple(sum(F(scale) * row[i] for scale, row in terms) for i in range(8))


GU = lin((1, UNIT[2]), (-1, UNIT[0]))
GV = lin((1, UNIT[3]), (1, UNIT[0]))
GR = lin((1, UNIT[4]), (-1, UNIT[1]))
GS = lin((1, UNIT[5]), (1, UNIT[1]))
GP = lin((1, UNIT[6]), (1, UNIT[0]), (-1, UNIT[1]))
GQ = lin((1, UNIT[7]), (-1, UNIT[0]), (1, UNIT[1]))

HESSIAN = [[F(0) for _ in range(8)] for _ in range(8)]
for i, j, value in ((0, 0, F(3, 2)), (0, 1, -3), (0, 2, F(-3, 2)),
                    (0, 3, F(-1, 2)), (0, 7, -2), (1, 1, 4),
                    (1, 2, 3), (1, 3, 2)):
    HESSIAN[i][j] = HESSIAN[j][i] = F(value)
COSTS = ((1, 1, 0, 0, 0, 0, 7, 4),
         (-2, 3, 0, 0, 5, 4, 0, 0),
         (-3, 4, 3, 2, 0, 0, 0, 0))


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def potential(z):
    x, y, u, v, r, s, p, q = z
    return (F(3, 4) * x*x - 3*x*y + 2*y*y - F(3, 2)*x*u
            - F(1, 2)*x*v - 2*x*q + 3*y*u + 2*y*v)


def verify_residual_identities():
    count = 0
    for owner in range(3):
        for first, second in product((0, 1), repeat=2):
            v = [F(0)] * 8
            equality = lin()
            if owner == 0:
                v[0] = v[1] = -1
                v[3], v[5] = first, second
                if first:
                    residual = lin((F(3, 2), UNIT[2]), (F(3, 2), UNIT[3]),
                                   (2, UNIT[7]), (7, UNIT[6]))
                else:
                    residual = lin((F(3, 2), UNIT[2]), (F(3, 2), GV),
                                   (2, GQ), (7, UNIT[6]))
                correction = F(-1, 4) - F(3, 2) * first
            elif owner == 1:
                v[0] = 1
                v[2], v[7] = first, second
                if (first, second) == (0, 0):
                    residual = lin((F(3, 2), GU), (F(1, 2), UNIT[3]),
                                   (2, GQ), (5, UNIT[4]), (4, GS))
                elif (first, second) == (0, 1):
                    residual = lin((F(3, 2), UNIT[2]), (F(1, 2), GV),
                                   (5, UNIT[4]), (4, GS))
                    equality = lin((2, GQ))
                elif (first, second) == (1, 0):
                    residual = lin((F(3, 2), UNIT[2]), (F(1, 2), UNIT[3]),
                                   (2, GQ), (5, UNIT[4]), (3, UNIT[5]), (1, GS))
                else:
                    residual = lin((F(7, 2), UNIT[2]), (F(1, 2), UNIT[3]),
                                   (5, UNIT[4]), (3, UNIT[5]), (1, GS))
                    equality = lin((2, GQ), (-2, GU))
                correction = F(3, 4) - F(3, 2) * first - 2 * second
            else:
                v[1] = 1
                v[4], v[6] = first, second
                residual = lin()
                correction = F(2)
            derivative = tuple(dot(row, v) for row in HESSIAN)
            assert lin((1, COSTS[owner]), (-1, derivative)) == lin((1, residual), (1, equality))
            assert dot(v, derivative) / 2 == correction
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


def reverse_cost(word, initial=(0, 0, 0, 0, 0, 0)):
    z = (0, 0, *initial)
    total = 0
    start = potential(z)
    for owner in reversed(word):
        cost = dot(COSTS[owner], z)
        new = next_state(z, owner)
        excess = cost - (potential(new) - potential(z))
        assert excess >= (F(7, 4), F(5, 4), F(-2))[owner]
        if owner == 2:
            assert excess == -2
        total += cost
        z = new
    a, b, c = (word.count(i) for i in range(3))
    assert total >= potential(z) - start + F(7, 4)*a + F(5, 4)*b - 2*c
    return total


def defect(word, observer, target):
    height = 0
    values = []
    for owner in word:
        height += int(owner == target) - int(owner == observer)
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
            return
        for i in range(3):
            if counts[i] < n:
                counts[i] += 1
                prefix.append(i)
                yield from generate(prefix, counts)
                prefix.pop()
                counts[i] -= 1
    yield from generate([], [0, 0, 0])


def verify_balanced_words():
    count = 0
    for n in (1, 2, 3):
        for word in balanced_words(n):
            actual = sum(weight * defect(word, i, j)
                         for weight, (i, j) in zip(WEIGHTS, ARCS))
            assert actual == reverse_cost(word)
            assert actual >= n
            count += 1
    for n in range(1, 26):
        word = [2]*n + [1, 0]*n
        expected = (2*n, -n, (3*n*n+n)//2, -n*n, (3*n*n-n)//2, -n*n)
        actual = tuple(defect(word, i, j) for i, j in ARCS)
        assert actual == expected and dot(WEIGHTS, actual) == n
    return count


def verify_unbalanced_words():
    count = 0
    initial_states = ((0, 0, 0, 0, 0, 0), (1, 1, 1, 1, 1, 1), (2, 1, 0, 3, 2, 1))
    for length in range(7):
        for word in product(range(3), repeat=length):
            for initial in initial_states:
                reverse_cost(word, initial)
                count += 1
    return count


def verify_prefix_dual():
    states = (frozenset(), frozenset(((0, 2),)),
              frozenset(((0, 2), (1, 2))),
              frozenset(((0, 1), (0, 2), (1, 2))))
    columns = 0
    for state in states:
        for sigma in permutations(range(3)):
            pos = {v: i for i, v in enumerate(sigma)}
            if any(pos[i] > pos[j] for i, j in state):
                continue
            rates = []
            for i, j in ARCS:
                edge = 1 if pos[j] < pos[i] else -1
                future = i > j or (i, j) not in state
                rates.append(edge + int(future))
            assert dot(WEIGHTS, rates) >= 20
            columns += 1
    return columns


if __name__ == '__main__':
    identities = verify_residual_identities()
    balanced = verify_balanced_words()
    unbalanced = verify_unbalanced_words()
    columns = verify_prefix_dual()
    print('PASS exact residual identities and quadratic corrections:', identities)
    print('PASS balanced exact-defect words:', balanced, 'equality family N=1..25')
    print('PASS finite potential words and initial-envelope states:', unbalanced)
    print('PASS exact prefix-dual columns:', columns)
