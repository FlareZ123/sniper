"""Exact replay of eta(0)=00100, eta(1)=0011; no floating point.

The proof in case_i_nonpisot_family.md establishes the infinite tail.
The language checks below use complete finite covers, not arbitrary prefixes.
"""

from collections import defaultdict
from fractions import Fraction

IM = ("00100", "0011")
PAIRS = ("00", "01", "10", "11")


def substitute(word):
    return "".join(IM[int(letter)] for letter in word)


def iterate(word, n):
    for _ in range(n):
        word = substitute(word)
    return word


def occurrences(word, factor):
    result = []
    at = word.find(factor)
    while at >= 0:
        result.append(at)
        at = word.find(factor, at + 1)
    return result


def vector(word):
    return word.count("0"), word.count("1")


def main():
    # All four pairs already occur inside the two substitution images.
    assert {w[i:i + 2] for w in IM for i in range(len(w) - 1)} == set(PAIRS)

    # Consecutive marker ends are at distance at most 4*5+4=24.
    # Thus 28 is a conservative marker-free factor bound.
    bound = 28
    images3 = [iterate(a, 3) for a in "01"]
    assert min(map(len, images3)) >= bound + 2
    cover3 = [iterate(pair, 3) for pair in PAIRS]
    seeds = set()
    for n in range(1, bound + 1):
        contexts = defaultdict(lambda: [set(), set()])
        for word in cover3:
            for i in range(1, len(word) - n):
                factor = word[i:i + n]
                if "11" in factor:
                    continue
                contexts[factor][0].add(word[i - 1])
                contexts[factor][1].add(word[i + n])
        seeds.update(v for v, (left, right) in contexts.items()
                     if len(left) == len(right) == 2)

    expected = {
        "0": {(1, 0), (1, 1), (1, 2)},
        "1": {(0, 1), (2, 1), (4, 1)},
        "00": {(1, 0), (2, 1), (2, 2)},
        "100": {(2, 1), (2, 2), (4, 1), (4, 2)},
        "000": {(1, 0), (3, 1), (5, 3), (7, 5)},
        "001": {(2, 2), (4, 1)},
        "00100001": {(4, 1), (6, 3), (8, 5)},
        "0010000100001": {(4, 1), (10, 4), (12, 6)},
        "001000010000100001": {(4, 1), (14, 5), (26, 11), (38, 17)},
    }
    assert seeds == set(expected)

    # Every seed occurs in both third-iterate letter blocks. Every return
    # distance is consequently at most twice their maximum length, 228.
    assert all(v in image for v in seeds for image in images3)
    return_bound = 2 * max(map(len, images3))
    assert return_bound == 228
    needed = return_bound + max(map(len, seeds))
    assert min(len(iterate(a, 4)) for a in "01") >= needed
    cover4 = [iterate(pair, 4) for pair in PAIRS]
    for seed, wanted in expected.items():
        found = set()
        for word in cover4:
            positions = occurrences(word, seed)
            found.update(vector(word[a:b])
                         for a, b in zip(positions, positions[1:]))
        assert found == wanted, (seed, found, wanted)

    # The all-index proof gives a strict decrease of u_n/6^(n+1), so these
    # two adjacent comparisons suffice for the global unique maximum.
    r = [5, 24]
    for _ in range(5):
        r.append(6 * (r[-1] - r[-2]))
    assert r == [5, 24, 114, 540, 2556, 12096, 57240]
    assert r[5] - r[4] == 9540 > 6 ** 5
    assert r[6] - r[5] == 45144 < 6 ** 6
    exponent = Fraction(r[6] - 1, r[5])
    assert exponent == Fraction(8177, 1728)
    assert 2993 ** 2 - 3 * 1728 ** 2 == 97
    print("PASS: complete seed/return cover; E = 8177/1728 > 3 + sqrt(3).")


if __name__ == "__main__":
    main()
