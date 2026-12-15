#!/usr/bin/env python3
"""Independent exhaustive checker for the bounded relay-path quotient."""


def response(pi, ell, passive, sign, negative):
    out = 0
    for x in range(2):
        for s in range(4):
            possible = 1 << s
            for i in range(1, ell + 1):
                bit = x ^ (sign if passive >= 0 and passive < i else 0)
                nu = (negative >> (i - 1)) & 1
                base = (1 + 2 * bit + 2 * nu) & 3
                choices = 0
                for v in ((0, 1) if pi else (1, 2, 3)):
                    choices |= 1 << ((base + v) & 3)
                if passive == i - 1:
                    possible = choices if possible else 0
                elif possible.bit_count() >= 2:
                    possible = choices
                elif possible:
                    previous = possible.bit_length() - 1
                    possible = choices & ~(1 << previous)
                else:
                    possible = 0
            for t in range(4):
                ok = bool(possible) if passive == ell else bool(possible & ~(1 << t))
                if ok:
                    out |= 1 << (x * 16 + s * 4 + t)
    return out


def expected_response(pi, ell, passive, negative):
    if pi == 1 and passive == -1 and negative in (0, (1 << ell) - 1):
        nu = 0 if negative == 0 else 1
        out = 0
        for x in range(2):
            allowed = {(1 + 2 * x + 2 * nu + v) & 3 for v in (0, 1)}
            for s in range(4):
                for t in range(4):
                    forbidden = ((s in allowed and t in allowed and s != t)
                                 if ell % 2 else (s == t and s in allowed))
                    if not forbidden:
                        out |= 1 << (x * 16 + s * 4 + t)
        return out
    return (1 << 32) - 1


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
                        yield ell, passive, sign, color, negative


def verify_series_composition():
    path_types = []
    for odd in (True, False):
        ell = 1 if odd else 2
        for nu in (0, 1):
            negative = 0 if nu == 0 else (1 << ell) - 1
            path_types.append((odd, nu, response(1, ell, -1, 0, negative)))
    pairs = 0
    for odd1, nu1, first in path_types:
        for odd2, nu2, second in path_types:
            for x in range(2):
                for s in range(4):
                    for t in range(4):
                        composed = any(
                            ((first >> (x * 16 + s * 4 + middle)) & 1)
                            and ((second >> (x * 16 + middle * 4 + t)) & 1)
                            for middle in range(4))
                        assert composed, (odd1, nu1, odd2, nu2, x, s, t)
            pairs += 1
    print(f"{pairs} ordered pairs of nonfull odd constant-pattern paths compose to the full relation")


def verify_parallel_bundles():
    bundles = []
    for odd in (True, False):
        ell = 1 if odd else 2
        for subset in ((0,), (1,), (0, 1)):
            relation = (1 << 32) - 1
            for nu in subset:
                negative = 0 if nu == 0 else (1 << ell) - 1
                relation &= response(1, ell, -1, 0, negative)
            for x in range(2):
                for s in range(4):
                    row_holes = sum(1 for t in range(4)
                                    if not ((relation >> (x * 16 + s * 4 + t)) & 1))
                    assert row_holes <= 1, (odd, subset, x, s, row_holes)
                for t in range(4):
                    col_holes = sum(1 for s in range(4)
                                    if not ((relation >> (x * 16 + s * 4 + t)) & 1))
                    assert col_holes <= 1, (odd, subset, x, t, col_holes)
            bundles.append((odd, subset, relation))
    pairs = 0
    for odd1, subset1, first in bundles:
        for odd2, subset2, second in bundles:
            for x in range(2):
                for s in range(4):
                    for t in range(4):
                        composed = any(
                            ((first >> (x * 16 + s * 4 + middle)) & 1)
                            and ((second >> (x * 16 + middle * 4 + t)) & 1)
                            for middle in range(4))
                        assert composed, (odd1, subset1, odd2, subset2, x, s, t)
            pairs += 1
    print(f"{len(bundles)} same-parity parallel bundles retain at most one row hole")
    print(f"{pairs} ordered pairs of such bundles compose to the full relation")


def main():
    max_ell = 12
    for pi in (0, 1):
        representatives = set()
        keyed = {}
        count = 0
        for ell, passive, sign, color, negative in cases(3, pi):
            k = key(pi, ell, passive, sign, color)
            r = response(pi, ell, passive, sign, negative)
            expected = expected_response(pi, ell, passive, negative)
            assert r == expected, (pi, ell, passive, sign, color, negative, r, expected)
            representatives.add((k, r))
            keyed.setdefault(k, set()).add(r)
            count += 1
        assert count == 206
        minimal = sum(1 for relations in keyed.values() for relation in relations
                      if not any((other & relation) == other and other != relation
                                 for other in relations))
        expected_minimal = 14 if pi == 0 else 28
        assert minimal == expected_minimal, (pi, minimal, expected_minimal)
        checked = 0
        for ell, passive, sign, color, negative in cases(max_ell, pi):
            k = key(pi, ell, passive, sign, color)
            r = response(pi, ell, passive, sign, negative)
            expected = expected_response(pi, ell, passive, negative)
            assert r == expected, (pi, ell, passive, sign, color, negative, r, expected)
            if (k, r) not in representatives:
                raise AssertionError((pi, ell, passive, sign, color, negative, k, r))
            checked += 1
        print(f"parity={pi}: {count} physical representatives; {minimal} inclusion-minimal keyed masks; {checked} arbitrary-path cases (length<={max_ell}) matched exactly")

    verify_series_composition()
    verify_parallel_bundles()


if __name__ == '__main__':
    main()
