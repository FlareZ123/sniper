#!/usr/bin/env python3
"""Independent exact checks for the Agent57 complement-derivative corollary.

No external algebra library is used. This is finite supporting evidence;
the accompanying argument proves the statement for every finite field.
"""

from collections import Counter
from itertools import product
import json


class Field:
    def __init__(self, p, modulus):
        self.p = p
        self.modulus = modulus
        self.m = len(modulus) - 1
        self.Q = p ** self.m
        self.digits = [self.decode(a) for a in range(self.Q)]
        self.add_table = [[self.raw_add(a, b) for b in range(self.Q)]
                          for a in range(self.Q)]
        self.mul_table = [[self.raw_mul(a, b) for b in range(self.Q)]
                          for a in range(self.Q)]
        self.neg_table = [self.encode([(-x) % p for x in self.digits[a]])
                          for a in range(self.Q)]
        for a in range(1, self.Q):
            assert self.pow(a, self.Q - 1) == 1

    def decode(self, a):
        out = []
        for _ in range(self.m):
            out.append(a % self.p)
            a //= self.p
        return out

    def encode(self, v):
        return sum(x * self.p ** i for i, x in enumerate(v))

    def raw_add(self, a, b):
        return self.encode([(x + y) % self.p
                            for x, y in zip(self.digits[a], self.digits[b])])

    def raw_mul(self, a, b):
        out = [0] * (2 * self.m - 1)
        for i, x in enumerate(self.digits[a]):
            for j, y in enumerate(self.digits[b]):
                out[i + j] = (out[i + j] + x * y) % self.p
        for i in range(len(out) - 1, self.m - 1, -1):
            lead = out[i]
            for j in range(self.m):
                out[i - self.m + j] = (
                    out[i - self.m + j] - lead * self.modulus[j]
                ) % self.p
        return self.encode(out[:self.m])

    def add(self, a, b):
        return self.add_table[a][b]

    def mul(self, a, b):
        return self.mul_table[a][b]

    def neg(self, a):
        return self.neg_table[a]

    def sub(self, a, b):
        return self.add(a, self.neg(b))

    def pow(self, a, exponent):
        out = 1
        while exponent:
            if exponent & 1:
                out = self.mul(out, a)
            a = self.mul(a, a)
            exponent >>= 1
        return out

    def inv(self, a):
        assert a
        return self.pow(a, self.Q - 2)


def trim(poly):
    while len(poly) > 1 and not poly[-1]:
        poly.pop()
    return poly


def multiply(F, left, right):
    out = [0] * (len(left) + len(right) - 1)
    for i, x in enumerate(left):
        for j, y in enumerate(right):
            out[i + j] = F.add(out[i + j], F.mul(x, y))
    return trim(out)


def root_product(F, roots):
    out = [1]
    for root in roots:
        out = multiply(F, out, [F.neg(root), 1])
    return out


def derivative(F, poly):
    return trim([F.mul(i % F.p, poly[i]) for i in range(1, len(poly))] or [0])


def evaluate(F, poly, x):
    out = 0
    for c in reversed(poly):
        out = F.add(F.mul(out, x), c)
    return out


def root_order(F, poly, root):
    assert poly != [0]
    order = 0
    work = poly[:]
    while len(work) > 1 and not evaluate(F, work, root):
        quotient = [0] * (len(work) - 1)
        quotient[-1] = work[-1]
        for i in range(len(work) - 2, 0, -1):
            quotient[i - 1] = F.add(work[i], F.mul(root, quotient[i]))
        assert not F.add(work[0], F.mul(root, quotient[0]))
        work = trim(quotient)
        order += 1
    return order


def check_field(F, q, n):
    assert q ** n == F.Q
    Q = F.Q
    frobenius_powers = [[F.pow(x, q ** j) for j in range(n)] for x in range(Q)]
    maps = 0
    support_points = 0
    k_zero_examples = 0
    for coefficients in product(range(Q), repeat=n):
        values = []
        for powers in frobenius_powers:
            value = 0
            for c, power in zip(coefficients, powers):
                value = F.add(value, F.mul(c, power))
            values.append(value)
        slopes = [F.mul(values[x], F.inv(x)) for x in range(1, Q)]
        counts = Counter(slopes)
        S = set(counts)
        V = set(range(Q)) - S
        dims = [0] * Q
        for a in S:
            matches = [d for d in range(1, n + 1) if q ** d - 1 == counts[a]]
            assert len(matches) == 1
            dims[a] = matches[0]

        P = root_product(F, slopes)
        Gs = root_product(F, sorted(S))
        Gv = root_product(F, sorted(V))
        minus_derivative = [F.neg(c) for c in derivative(F, Gv)]
        assert P == multiply(F, Gs, minus_derivative)
        assert len(minus_derivative) == len(V)
        assert minus_derivative[-1] == 1
        for a in S:
            assert root_order(F, minus_derivative, a) == q ** dims[a] - 2
            first_nonzero = None
            for j in range(1, n + 1):
                total = 0
                for b in V:
                    total = F.add(total, F.pow(F.inv(F.sub(a, b)), q ** j - 1))
                if total:
                    first_nonzero = j
                    break
            assert first_nonzero == dims[a]
            support_points += 1

        predicted = Counter()
        for c, multiplicity in counts.items():
            d = dims[F.neg(c)]
            predicted[q ** d] += (Q // q ** d) * multiplicity
        predicted[0] = Q * (Q - 1) - sum(predicted.values())
        observed = Counter()
        f = [F.mul(x, values[x]) for x in range(Q)]
        for a in range(1, Q):
            fibres = Counter(F.sub(f[F.add(x, a)], f[x]) for x in range(Q))
            observed.update(fibres.values())
            observed[0] += Q - len(fibres)
        assert predicted == observed
        k_zero_examples += bool(observed[1])
        maps += 1
    return {"q": q, "n": n, "field_size": Q, "maps": maps,
            "slope_dimensions_reconstructed": support_points,
            "maps_with_fibres_of_size_one": k_zero_examples}


def main():
    specifications = [
        (2, [1, 1, 0, 1], 2, 3),
        (3, [1, 0, 1], 3, 2),
        (2, [1, 1, 0, 0, 1], 4, 2),
        (5, [2, 0, 1], 5, 2),
    ]
    results = [check_field(Field(p, modulus), q, n)
               for p, modulus, q, n in specifications]
    print(json.dumps({"status": "PASS", "checks": results,
                      "total_maps": sum(r["maps"] for r in results)}, indent=2))


if __name__ == "__main__":
    main()
