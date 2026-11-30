#!/usr/bin/env python3
"""Exact replay of the universal weighted Schatten-6 inequality at lambda=49/50.

Only Python's standard library is used. Reconstructs the cleared polynomial,
checks all weight-permutation orbits and all cyclic/reversal trace classes,
and verifies each rational Gram by exact fraction-free positive minors.
No numerical SDP solver, floating-point tolerance, or sampled weights enter
acceptance. The JSON matrices were proposed numerically and reconstructed
rationally before this independent exact replay.
"""

import argparse
import itertools
import json
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path


ZERO = (0, 0, 0)
ONE = {ZERO: 1}
WORDS3 = list(itertools.product(range(3), repeat=3))
WORDS6 = list(itertools.product(range(3), repeat=6))


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


@lru_cache(maxsize=None)
def trace_class(word):
    return min(v[s:] + v[:s] for v in (word, word[::-1]) for s in range(len(word)))


CLASSES = sorted({trace_class(w) for w in WORDS6})
CLASS_INDEX = {w: i for i, w in enumerate(CLASSES)}
CLASS_SIZE = Counter(trace_class(w) for w in WORDS6)
CLASS_COUNTS = [tuple(w.count(i) for i in range(3)) for w in CLASSES]
GRAM_CLASS = [[CLASS_INDEX[trace_class(u[::-1] + v)] for v in WORDS3] for u in WORDS3]


def add(p, q, scale=1):
    out = dict(p)
    for monomial, coefficient in q.items():
        out[monomial] = out.get(monomial, 0) + scale * coefficient
    return {m: c for m, c in out.items() if c}


def multiply(p, q):
    out = defaultdict(int)
    for a, ca in p.items():
        for b, cb in q.items():
            out[tuple(x + y for x, y in zip(a, b))] += ca * cb
    return {m: c for m, c in out.items() if c}


def power(p, exponent):
    out = ONE
    for _ in range(exponent):
        out = multiply(out, p)
    return out


def shift(p, exponent):
    return {tuple(x + y for x, y in zip(m, exponent)): c for m, c in p.items()}


def coefficient_polynomials():
    variables = [{tuple(int(i == j) for i in range(3)): 1} for j in range(3)]
    total = {}
    for variable in variables:
        total = add(total, variable)
    total5 = power(total, 5)
    pairs = list(itertools.combinations(range(3), 2))
    sums5 = [power(add(variables[i], variables[j]), 5) for i, j in pairs]
    product = ONE
    for pair5 in sums5:
        product = multiply(product, pair5)
    pure = multiply(total5, product)
    negative = []
    for omit in range(3):
        other = ONE
        for j in range(3):
            if j != omit:
                other = multiply(other, sums5[j])
        negative.append(multiply(total5, other))
    result = {}
    for n0 in range(7):
        for n1 in range(7 - n0):
            counts = (n0, n1, 6 - n0 - n1)
            # 51 W^5 R sum_i w_i X_i^6 + 49 R (sum_i w_i X_i)^6
            # - 50 W^5 sum_{i<j} R/(w_i+w_j)^5 (w_i X_i+w_j X_j)^6.
            p = add({}, shift(product, counts), 49)
            if 6 in counts:
                i = counts.index(6)
                unit = tuple(int(j == i) for j in range(3))
                p = add(p, shift(pure, unit), 51)
            for j, pair in enumerate(pairs):
                if all(counts[i] == 0 or i in pair for i in range(3)):
                    p = add(p, shift(negative[j], counts), -50)
            require(all(sum(alpha) == 21 for alpha in p), "weight homogeneity")
            result[counts] = p
    return result


def target(alpha, polynomials):
    # Every individual word with the same letter counts has the same coefficient.
    # Multiplying by the orbit size sums every one of the 729 ordered words.
    return [CLASS_SIZE[word] * polynomials[counts].get(alpha, 0)
            for word, counts in zip(CLASSES, CLASS_COUNTS)]


def positive_definite(matrix):
    """Sylvester's criterion via fraction-free Bareiss leading minors."""
    a = [row[:] for row in matrix]
    previous = 1
    for k in range(len(a)):
        pivot = a[k][k]
        require(pivot > 0, f"nonpositive leading principal minor at size {k + 1}")
        for i in range(k + 1, len(a)):
            for j in range(k + 1, len(a)):
                numerator = pivot * a[i][j] - a[i][k] * a[k][j]
                quotient, remainder = divmod(numerator, previous)
                require(remainder == 0, "nonintegral Bareiss step")
                a[i][j] = quotient
        previous = pivot


def check_record(record, expected):
    active = record["active_letters"]
    require(active in (2, 3), "invalid active alphabet")
    allowed = [i for i, w in enumerate(WORDS3) if all(x < active for x in w)]
    kept, reference = allowed[:-1], allowed[-1]
    n = len(kept)
    upper = [int(x) for x in record["gram_upper"]]
    require(len(upper) == n * (n + 1) // 2, "incorrect triangular matrix size")
    denominator = int(record["denominator"])
    require(denominator > 0, "nonpositive Gram denominator")
    h = [[0] * n for _ in range(n)]
    pos = 0
    for i in range(n):
        for j in range(i, n):
            h[i][j] = h[j][i] = upper[pos]
            pos += 1
    positive_definite(h)

    # G = B H B^T / denominator, B_i = e_kept[i] - e_reference.
    # Such a positive H gives a PSD full Gram; no inferred nullspace is used.
    g = [[0] * 27 for _ in range(27)]
    for i in range(n):
        for j in range(n):
            value = h[i][j]
            g[kept[i]][kept[j]] += value
            g[kept[i]][reference] -= value
            g[reference][kept[j]] -= value
            g[reference][reference] += value
    actual = [0] * len(CLASSES)
    for i in range(27):
        for j in range(27):
            actual[GRAM_CLASS[i][j]] += g[i][j]
    require(actual == [denominator * x for x in expected], "exact trace identity mismatch")
    return n


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", nargs="?", type=Path,
                        default=Path(__file__).resolve().parents[1] / "im-results" /
                        "weighted-sextic-popoviciu-agent45-certificate.json")
    args = parser.parse_args()
    data = json.loads(args.certificate.read_text())
    require(data["format"] == "weighted-sextic-popoviciu-trace-gram-v1", "format")
    require(data["lambda"] == "49/50" and data["weight_degree"] == 21, "theorem parameters")
    require(data["word_length"] == 3 and data["alphabet"] == [0, 1, 2], "word parameters")
    require(data["word_order"] == "lexicographic", "word order")
    require(data["basis"] == "e_word - e_last on words over active_letters", "Gram basis")
    require(len(CLASSES) == 92 and sum(CLASS_SIZE.values()) == 729, "trace class census")
    polynomials = coefficient_polynomials()
    representatives = [(a, b, 21 - a - b) for a in range(22) for b in range(a + 1)
                       if 0 <= 21 - a - b <= b]
    require(len(representatives) == 48, "weight orbit census")
    targets = {alpha: target(alpha, polynomials) for alpha in representatives}
    nonzero = {alpha for alpha, p in targets.items() if any(p)}
    require(len(nonzero) == 36, "nonzero weight orbit census")

    # Independently check the simultaneous permutation identity and every exponent.
    covered = set()
    for alpha in representatives:
        p = targets[alpha]
        for perm in itertools.permutations(range(3)):
            image = [0, 0, 0]
            for i in range(3):
                image[perm[i]] = alpha[i]
            image = tuple(image)
            covered.add(image)
            image_target = target(image, polynomials)
            for j, word in enumerate(CLASSES):
                image_word = trace_class(tuple(perm[x] for x in word))
                require(p[j] == image_target[CLASS_INDEX[image_word]], "permutation identity")
    require(len(covered) == 253, "incomplete degree-21 weight coverage")

    records = {}
    for record in data["records"]:
        alpha = tuple(record["weight_exponent"])
        require(alpha not in records, "duplicate certificate record")
        records[alpha] = record
    require(set(records) == nonzero, "certificate records omit or add a nonzero orbit")
    dimensions = Counter()
    for alpha in sorted(nonzero):
        dimensions[check_record(records[alpha], targets[alpha])] += 1
    require(dimensions == Counter({26: 31, 7: 5}), "unexpected Gram dimensions")
    print("PASS: universal weighted Schatten-6 inequality, lambda=49/50")
    print("253 weight monomials; 48 permutation orbits; 36 nonzero and 12 zero")
    print("729 words; all 92 trace classes exact for each Gram")
    print("31 rational 26x26 and 5 rational 7x7 positive Grams; exact Bareiss minors")


if __name__ == "__main__":
    main()
