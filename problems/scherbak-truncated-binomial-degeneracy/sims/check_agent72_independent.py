"""Independent exact reconstruction of Scherbak's N=4 witness and lift."""
from fractions import Fraction
from math import comb, factorial

def trim(p):
    p = list(p)
    while p and p[-1] == 0:
        p.pop()
    return p

def add(a, b):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a): out[i] += x
    for i, x in enumerate(b): out[i] += x
    return trim(out)

def scale(c, p):
    return trim([c * x for x in p])

def mul(a, b):
    if not a or not b: return []
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] += x * y
    return trim(out)

def derivative(p):
    return trim([i * p[i] for i in range(1, len(p))])

def derivative_n(p, n):
    for _ in range(n): p = derivative(p)
    return p

def truncated(d, m):
    return [comb(d, j) for j in range(m + 1)]

def determinant(matrix):
    """Laplace expansion over Z[x], independent of the author's permutation code."""
    if not matrix: return [1]
    total = []
    for j, entry in enumerate(matrix[0]):
        minor = [row[:j] + row[j + 1:] for row in matrix[1:]]
        total = add(total, scale(-1 if j & 1 else 1,
                                 mul(entry, determinant(minor))))
    return total

def wronskian(d, degrees):
    polys = [truncated(d, m) for m in degrees]
    matrix = [[derivative_n(p, r) for p in polys]
              for r in range(len(polys))]
    return determinant(matrix)

def evaluate(p, x):
    value = Fraction(0)
    for c in reversed(p): value = value * x + c
    return value

def multiplicity(p, x):
    order = 0
    while p and evaluate(p, x) == 0:
        p = derivative(p)
        order += 1
    return order

def proportional(a, b):
    return bool(a and b) and len(a) == len(b) and all(
        x * b[-1] == y * a[-1] for x, y in zip(a, b)
    )

w3 = wronskian(9, [1, 2, 3])
w4 = wronskian(9, [1, 2, 3, 5])
w5 = wronskian(9, [1, 2, 3, 5, 9])
assert w3 == [0, 0, 18144, 54432]
assert w4 == [0, 0, 0, 18289152, 109734912, 164602368]
assert w5 == [0] * 5 + [221225582592 * comb(5, j) for j in range(6)]

t2, t1 = w3[2:], w4[3:]  # Z_3=x^2, Z_4=x^3
root = Fraction(-1, 3)
assert multiplicity(t2, root) == 1
assert multiplicity(t1, root) == 2
assert multiplicity(w5, root) == 0
assert multiplicity(w5, Fraction(0)) == 5
assert multiplicity(w5, Fraction(-1)) == 5
assert all(evaluate(t, z) != 0 for t in (t1, t2)
           for z in (Fraction(0), Fraction(-1)))
assert t1 == [18289152, 109734912, 164602368]
assert t2 == [18144, 54432]
print("N=4 exact Wronskians:", w3, w4, w5)
print("T1,T2 share -1/3; multiplicities:",
      multiplicity(t1, root), multiplicity(t2, root))

for q in range(13):
    d = 9 + q
    factor = factorial(d) // factorial(9)
    for m in (1, 2, 3, 5, 9):
        lhs = derivative_n(truncated(d, m + q), q)
        rhs = scale(factor, truncated(9, m))
        assert lhs == rhs, (q, m, lhs, rhs)
    n = q + 4
    a = [2, 1, 1, 1] + [0] * q
    b = [5] + [0] * (n - 1)
    assert len(a) == len(b) == n
    assert (sum(a[2:]), sum(b[2:])) == (2, 0)
    assert (sum(a[1:]), sum(b[1:])) == (3, 0)
    degrees = list(range(q)) + [q + 1, q + 2, q + 3, q + 5]
    assert len(degrees) == n and degrees == sorted(set(degrees))
    assert degrees[-1] < d

for q in (1, 2, 3):
    d = 9 + q
    degrees = list(range(q)) + [q + 1, q + 2, q + 3, q + 5, q + 9]
    for k, base in ((3, w3), (4, w4), (5, w5)):
        lifted = wronskian(d, degrees[:q + k])
        assert proportional(lifted, base), (q, k, lifted, base)
    print("q=", q, "direct lifted Wronskians agree up to nonzero scalars")

print("All exact independent Scherbak checks passed (q=0..12; direct lifts q=1..3).")
