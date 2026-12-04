"""Exact finite evaluator for source Theorem 3(i), b2<c.

See case_i_complete_finite_formula.md for the complete marker, seed, return,
and all-index maximum proofs. Uses only Python's standard library.

CLI: python case_i_exact_exponents.py c A B a b
The finite language cover can be large; no arbitrary depth/length cutoff is
used. Every stopping condition is justified in the companion proof.
"""

from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction as F
from functools import total_ordering
from math import isqrt
import json


@total_ordering
@dataclass(frozen=True, eq=False)
class Quad:
    a: F
    b: F
    disc: int

    def __post_init__(self):
        object.__setattr__(self, "a", F(self.a))
        object.__setattr__(self, "b", F(self.b))
        root = isqrt(self.disc)
        if root * root == self.disc:
            object.__setattr__(self, "a", self.a + self.b * root)
            object.__setattr__(self, "b", F(0))

    def cast(self, value):
        if isinstance(value, Quad):
            assert value.disc == self.disc
            return value
        return Quad(value, 0, self.disc)

    def __add__(self, value):
        value = self.cast(value)
        return Quad(self.a + value.a, self.b + value.b, self.disc)

    __radd__ = __add__

    def __neg__(self):
        return Quad(-self.a, -self.b, self.disc)

    def __sub__(self, value):
        return self + -self.cast(value)

    def __rsub__(self, value):
        return self.cast(value) + -self

    def __mul__(self, value):
        value = self.cast(value)
        return Quad(self.a * value.a + self.b * value.b * self.disc,
                    self.a * value.b + self.b * value.a, self.disc)

    __rmul__ = __mul__

    def __truediv__(self, value):
        value = self.cast(value)
        norm = value.a ** 2 - value.b ** 2 * self.disc
        if not norm:
            raise ZeroDivisionError
        return self * Quad(value.a / norm, -value.b / norm, self.disc)

    def __rtruediv__(self, value):
        return self.cast(value) / self

    def sign(self):
        a, b = self.a, self.b
        if not b:
            return (a > 0) - (a < 0)
        if not a:
            return (b > 0) - (b < 0)
        if (a > 0) == (b > 0):
            return 1 if a > 0 else -1
        difference = a * a - b * b * self.disc
        if not difference:
            return 0
        winner = a if difference > 0 else b
        return 1 if winner > 0 else -1

    def __eq__(self, value):
        return (self - self.cast(value)).sign() == 0

    def __lt__(self, value):
        return (self - self.cast(value)).sign() < 0

    def __str__(self):
        if not self.b:
            return str(self.a)
        return f"{self.a} + ({self.b})*sqrt({self.disc})"


def substitute(word, images):
    return "".join(images[int(letter)] for letter in word)


def parikh(word):
    return word.count("0"), word.count("1")


def multiply(matrix, vector):
    return tuple(sum(matrix[i][j] * vector[j] for j in range(2))
                 for i in range(2))


def legal_pairs(images):
    pairs = {word[i:i + 2] for word in images
             for i in range(len(word) - 1)}
    while True:
        enlarged = pairs | {images[int(pair[0])][-1]
                            + images[int(pair[1])][0] for pair in pairs}
        if enlarged == pairs:
            return pairs
        pairs = enlarged


def complete_cover(images, pairs, length):
    powers = ["0", "1"]
    while min(map(len, powers)) < length:
        powers = [substitute(word, images) for word in powers]
    return [powers[int(pair[0])] + powers[int(pair[1])]
            for pair in sorted(pairs)]


def occurrences(word, factor):
    result = []
    at = word.find(factor)
    while at >= 0:
        result.append(at)
        at = word.find(factor, at + 1)
    return result


def seed_set(images, pairs, marker, bound):
    cover = complete_cover(images, pairs, bound + 2)
    seeds = set()
    for length in range(1, bound + 1):
        contexts = defaultdict(lambda: [set(), set()])
        for word in cover:
            for at in range(1, len(word) - length):
                factor = word[at:at + length]
                if marker in factor:
                    continue
                contexts[factor][0].add(word[at - 1])
                contexts[factor][1].add(word[at + length])
        seeds.update(factor for factor, (left, right) in contexts.items()
                     if len(left) == len(right) == 2)
    return sorted(seeds, key=lambda word: (len(word), word))


def return_vectors(seed, images, pairs):
    powers = ["0", "1"]
    while not all(seed in word for word in powers):
        powers = [substitute(word, images) for word in powers]
    bound = 2 * max(map(len, powers))
    cover = complete_cover(images, pairs, bound + len(seed))
    vectors = set()
    for word in cover:
        positions = occurrences(word, seed)
        vectors.update(parikh(word[a:b])
                       for a, b in zip(positions, positions[1:]))
    assert vectors
    return sorted(vectors)


def branch_maximum(matrix, uv, rv, lam, mu):
    u0, r0 = sum(uv), sum(rv)
    u1, r1 = sum(multiply(matrix, uv)), sum(multiply(matrix, rv))
    alpha = (r1 - mu * r0) / (lam - mu)
    beta = (lam * r0 - r1) / (lam - mu)
    gamma = (u1 - mu * u0) / (lam - mu)
    delta = (lam * u0 - u1) / (lam - mu)
    assert alpha > 0 and beta / alpha > -1
    limit = gamma / alpha
    H = delta - limit * beta
    first = F(u0 - 1, r0)
    if mu <= 1:
        if first >= limit:
            return lam.cast(first), limit, 0, False
        return limit, limit, "limit", False
    if H <= 0:
        return limit, limit, "limit", False

    # The proof gives a positive-deviation entry followed by a single
    # change of consecutive-difference sign. Both loops terminate.
    n = 0
    numerator, denominator = uv, rv
    value = first
    while value <= limit:
        numerator = multiply(matrix, numerator)
        denominator = multiply(matrix, denominator)
        n += 1
        value = F(sum(numerator) - 1, sum(denominator))
    while True:
        next_numerator = multiply(matrix, numerator)
        next_denominator = multiply(matrix, denominator)
        next_value = F(sum(next_numerator) - 1, sum(next_denominator))
        if next_value <= value:
            return lam.cast(value), limit, n, next_value == value
        numerator, denominator = next_numerator, next_denominator
        value = next_value
        n += 1


def exact_exponents(c, A, B, a, b):
    if not (c >= 1 and A >= max(1, B) and B >= 0
            and 0 <= a < c and 0 <= b < c
            and (A, a) > (B, b) and B + b > 0):
        raise ValueError("Parameters outside the admissible b2<c case (i).")
    W = "0" * c + "1"
    images = (W * A + "0" * (a + 1), W * B + "0" * b + "1")
    P = W * B + "0" * b
    matrix = ((c * A + a + 1, c * B + b), (A, B + 1))
    assert tuple(parikh(image) for image in images) == (
        (matrix[0][0], matrix[1][0]), (matrix[0][1], matrix[1][1]))
    assert images[1] == P + "1" and images[0].startswith(P + "0")
    K = c + a + 1
    if B:
        marker, trigger = "1" + "0" * b + "1", "1"
        bound = K * len(images[0]) + 2 * len(images[1])
    else:
        marker, trigger = "1" + "0" * K + "1", "00"
        bound = 4 * len(images[0]) + 2
    pairs = legal_pairs(images)
    seeds = seed_set(images, pairs, marker, bound)
    tau = matrix[0][0] + matrix[1][1]
    det = matrix[0][0] * matrix[1][1] - matrix[0][1] * matrix[1][0]
    disc = tau * tau - 4 * det
    lam, mu = Quad(F(tau, 2), F(1, 2), disc), Quad(F(tau, 2), F(-1, 2), disc)
    assert lam > 1 and mu > 0
    assert (mu - 1).sign() == (a * B > A * b) - (a * B < A * b)

    best = lam.cast(0)
    asymptotic = lam.cast(0)
    winner = None
    details = []
    for seed in seeds:
        returns = return_vectors(seed, images, pairs)
        finite = max(F(len(seed), sum(rv)) for rv in returns)
        if finite > best:
            best, winner = lam.cast(finite), (seed, "finite_seed")
        branches = []
        if trigger in seed:
            vz = parikh(seed)
            uv = (vz[0], vz[1] + 1)
            for rv in returns:
                maximum, limit, depth, tie = branch_maximum(matrix, uv, rv, lam, mu)
                if maximum > best:
                    best, winner = maximum, (seed, rv, depth, tie)
                if limit > asymptotic:
                    asymptotic = limit
                branches.append({"return_vector": rv, "sup_ratio": str(maximum),
                                 "limit_ratio": str(limit), "depth": depth,
                                 "adjacent_tie": tie})
        details.append({"seed": seed, "returns": returns, "branches": branches})
    assert asymptotic > 0
    result = {"parameters": {"c": c, "A": A, "B": B, "a": a, "b": b},
              "images": images, "marker": marker, "trigger": trigger,
              "seed_bound": bound, "seed_count": len(seeds),
              "lambda": str(lam), "mu": str(mu),
              "E": str(best + 1), "E_star": str(asymptotic + 1),
              "equality": best == asymptotic, "winner": winner,
              "seeds": details}
    return result, best + 1, asymptotic + 1


def examples():
    parameters = [(2, 1, 1, 1, 0), (2, 2, 1, 1, 0),
                  (2, 1, 0, 0, 1), (1, 2, 1, 0, 0),
                  (3, 2, 0, 2, 1)]
    results = [exact_exponents(*args) for args in parameters]
    assert results[0][1] == F(8177, 1728)
    assert results[0][2] == Quad(3, F(1, 2), 12)
    assert results[1][1] == F(11583, 2624)
    for result, _, _ in results:
        summary = {k: v for k, v in result.items() if k != "seeds"}
        print(json.dumps(summary, sort_keys=True))
    print("PASS: exact non-Pisot, B=0, and rational-eigenvalue cases.")


if __name__ == "__main__":
    import sys
    if len(sys.argv) == 6:
        result, _, _ = exact_exponents(*map(int, sys.argv[1:]))
        print(json.dumps(result, indent=2))
    else:
        examples()
