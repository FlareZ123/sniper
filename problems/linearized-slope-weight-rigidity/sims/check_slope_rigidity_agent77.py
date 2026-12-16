#!/usr/bin/env python3
"""Exact support-to-fibre checks over small finite fields.

Supporting checks only: the all-q/all-n proof has no computational premise.
No third-party packages, network, floating point, or random source are used.
"""
from collections import Counter
from itertools import product
import json


class Field:
    def __init__(self, p, modulus):
        assert p in (2, 3)
        assert modulus[-1] == 1
        self.p = p
        self.n = len(modulus) - 1
        self.Q = p ** self.n
        self.digits = [
            tuple((a // p ** i) % p for i in range(self.n))
            for a in range(self.Q)
        ]
        def encode(v):
            return sum(c * p ** i for i, c in enumerate(v))
        def times(a, b):
            c = [0] * (2 * self.n - 1)
            for i, x in enumerate(self.digits[a]):
                for j, y in enumerate(self.digits[b]):
                    c[i+j] = (c[i+j] + x*y) % p
            for k in range(len(c)-1, self.n-1, -1):
                z = c[k]
                for j in range(self.n+1):
                    c[k-self.n+j] = (c[k-self.n+j]-z*modulus[j]) % p
            return encode(c[:self.n])
        self.add = [
            [encode([(x+y) % p for x, y in zip(va, vb)])
             for vb in self.digits] for va in self.digits
        ]
        self.neg = [encode([(-x) % p for x in va]) for va in self.digits]
        self.mul = [[times(a, b) for b in range(self.Q)] for a in range(self.Q)]
        self.inv = [0] + [self.mul[a].index(1) for a in range(1, self.Q)]
        # A monic polynomial quotient with every nonzero element invertible is a field.
        assert all(self.mul[a][self.inv[a]] == 1 for a in range(1, self.Q))
        self.modulus = modulus

    def sub(self, a, b):
        return self.add[a][self.neg[b]]

    def polynomial(self, roots):
        v = [1]
        for root in roots:
            w = [0] * (len(v)+1)
            for i, c in enumerate(v):
                w[i] = self.sub(w[i], self.mul[root][c])
                w[i+1] = self.add[w[i+1]][c]
            v = w
        return tuple(v)

    def evaluate(self, coeffs, a):
        value = 0
        for c in reversed(coeffs):
            value = self.add[self.mul[value][a]][c]
        return value

    def linear_map(self, columns):
        values = []
        for v in self.digits:
            y = 0
            for c, a in zip(v, columns):
                y = self.add[y][self.mul[c][a]]
            values.append(y)
        return values


def slope_data(F, values):
    slopes = [F.mul[values[x]][F.inv[x]] for x in range(1, F.Q)]
    counts = tuple(slopes.count(c) for c in range(F.Q))
    support = tuple(c for c, count in enumerate(counts) if count)
    return slopes, counts, support


def check_one(F, columns, seen):
    values = F.linear_map(columns)
    slopes, counts, support = slope_data(F, values)
    poly = F.polynomial(slopes)
    assert len(poly) == F.Q and poly[-1] == 1
    for a in range(F.Q):
        assert F.evaluate(poly, a) == int(counts[a] == 0)
    if support in seen:
        assert seen[support] == (counts, poly)
    else:
        seen[support] = (counts, poly)
        # Reconstruct P from the support using sum_b [1-(T-b)^(Q-1)].
        recon = [0] * F.Q
        for b in range(F.Q):
            if counts[b]:
                continue
            term = F.polynomial([b] * (F.Q-1))
            recon[0] = F.add[recon[0]][1]
            for i, c in enumerate(term):
                recon[i] = F.sub(recon[i], c)
        assert tuple(recon) == poly

    # A fibre has p^k points after restoring x=0, including zero-dimensional ones.
    powers = {F.p ** k: k for k in range(F.n+1)}
    assert all(c+1 in powers for c in counts)

    # Direct differential table and formula (5), including k=0.
    f = [F.mul[x][values[x]] for x in range(F.Q)]
    actual = Counter()
    for a in range(1, F.Q):
        row = Counter(F.sub(f[F.add[x][a]], f[x]) for x in range(F.Q))
        actual.update(row.values())
        actual[0] += F.Q-len(row)
    expected = Counter()
    for c in support:
        kernel_size = counts[F.neg[c]]+1
        expected[kernel_size] += (F.Q // kernel_size)*counts[c]
    expected[0] = F.Q*(F.Q-1)-sum(expected.values())
    assert actual == expected


def run():
    report = []
    for p, modulus in [
        (2, [1, 1, 1]),       # F4: x^2+x+1
        (2, [1, 1, 0, 1]),    # F8: x^3+x+1
        (3, [1, 0, 1]),       # F9: x^2+1
    ]:
        F = Field(p, modulus)
        seen = {}
        tested = 0
        for columns in product(range(F.Q), repeat=F.n):
            check_one(F, columns, seen)
            tested += 1
        assert tested == p ** (F.n ** 2)
        report.append({
            "p": p, "n": F.n, "modulus_low_to_high": modulus,
            "mode": "all prime-field-linear maps",
            "maps": tested, "distinct_supports": len(seen),
        })
    for p, modulus in [
        (2, [1, 1, 0, 0, 0, 0, 1]),     # F64: x^6+x+1
        (2, [1, 1, 0, 0, 0, 0, 0, 1]),  # F128: x^7+x+1
    ]:
        F = Field(p, modulus)
        # Scalar maps include n-dimensional kernels. Additional deterministic
        # columns cover non-scalar maps without claiming exhaustive large n.
        columns_list = [
            tuple(F.mul[a][p ** i] for i in range(F.n))
            for a in (0, 1, F.Q-1)
        ]
        columns_list += [
            tuple((17*s*s+11*s*i+5*i*i+3*i+s) % F.Q for i in range(F.n))
            for s in range(12)
        ]
        seen = {}
        for columns in columns_list:
            check_one(F, columns, seen)
        report.append({
            "p": p, "n": F.n, "modulus_low_to_high": modulus,
            "mode": "deterministic supporting examples",
            "maps": len(columns_list), "distinct_supports": len(seen),
        })
    print(json.dumps({"status": "PASS", "cases": report}, indent=2))


if __name__ == "__main__":
    run()
