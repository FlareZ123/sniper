#!/usr/bin/env python3
"""Independent exhaustive checker for the bounded relay-path quotient."""
from itertools import product


def response(pi, ell, passive, sign, negative):
    out = set()
    for x, s, t in product(range(2), range(4), range(4)):
        possible = {s}
        for i in range(1, ell + 1):
            bit = x ^ (sign if passive >= 0 and passive < i else 0)
            nu = (negative >> (i - 1)) & 1
            width = (0, 1) if pi else (1, 2, 3)
            choices = {(1 + 2 * bit + 2 * nu + v) % 4 for v in width}
            if passive == i - 1:
                possible = choices if possible else set()
            else:
                possible = {q for q in choices if any(p != q for p in possible)}
        ok = bool(possible) if passive == ell else any(q != t for q in possible)
        if ok:
            out.add((x, s, t))
    return frozenset(out)


def key(pi, ell, passive, sign, color):
    has_passive = passive >= 0
    modk = 4 if pi else 2
    return (1, 1, int(passive == 0), int(passive == ell),
            (ell + 1 - int(has_passive) + (color if has_passive else 0)) % 2,
            0, int(not has_passive), (2 * ell) % modk,
            sign if has_passive else 0,
            (1 + pi * ell + (sign if has_passive else 0)) % 2, 0)


def cases(max_ell, pi):
    for ell in range(1, max_ell + 1):
        for passive in range(-1, ell + 1):
            for sign in range(2 if passive >= 0 else 1):
                for color in range(2 if passive >= 0 else 1):
                    for negative in range(1 << ell):
                        yield (ell, passive, sign, color, negative)


def main():
    for pi in (0, 1):
        representatives = {}
        count = 0
        for ell, passive, sign, color, negative in cases(3, pi):
            k = key(pi, ell, passive, sign, color)
            r = response(pi, ell, passive, sign, negative)
            representatives.setdefault((k, r), []).append(
                (ell, passive, sign, color, negative))
            count += 1
        assert count == 206

        keyed = {}
        for ell, passive, sign, color, negative in cases(3, pi):
            keyed.setdefault(key(pi, ell, passive, sign, color), set()).add(
                response(pi, ell, passive, sign, negative))
        minimal = sum(1 for relations in keyed.values() for relation in relations
                      if not any(other < relation for other in relations))
        expected_minimal = 14 if pi == 0 else 28
        assert minimal == expected_minimal, (pi, minimal, expected_minimal)

        checked = 0
        for ell, passive, sign, color, negative in cases(8, pi):
            k = key(pi, ell, passive, sign, color)
            r = response(pi, ell, passive, sign, negative)
            if (k, r) not in representatives:
                raise AssertionError((pi, ell, passive, sign, color, negative,
                                      k, len(r)))
            checked += 1
        print(f"parity={pi}: {count} physical representatives; "
              f"{minimal} inclusion-minimal keyed masks; "
              f"{checked} arbitrary-path cases (length<=8) matched exactly")


if __name__ == '__main__':
    main()
