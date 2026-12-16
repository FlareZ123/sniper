#!/usr/bin/env python3
"""Exact regression for the two-update-type Farey-parent positivity lemma."""
from itertools import product


def step(p, q, letter):
    if letter == "a":
        return (p[0] + q[0], p[1] + q[1]), q
    return p, (p[0] + q[0], p[1] + q[1])


def det(p, q):
    return p[0] * q[1] - p[1] * q[0]


def check_word(word):
    p, q = (1, 0), (0, 1)
    for letter in word:
        p, q = step(p, q, letter)
        assert abs(det(p, q)) == 1, (word, p, q)
    nonstar = "a" in word and "b" in word
    if nonstar:
        assert min(*p, *q) >= 1, (word, p, q)
        # The m=3 all-D-only coefficient from A140, Family 2.
        assert (q[0] + 3 * p[0]) ** 4 - q[0] ** 4 > 0
    else:
        # A one-letter word leaves one of the original coordinate axes.
        assert min(*p, *q) == 0, (word, p, q)
    return nonstar


def main():
    checked = 0
    nonstar = 0
    for length in range(13):
        for letters in product("ab", repeat=length):
            word = "".join(letters)
            nonstar += check_word(word)
            checked += 1
    assert checked == 8191
    assert nonstar == 8166
    print(f"PASS: {checked} words; {nonstar} nonstar words; determinant and positivity checks")


if __name__ == "__main__":
    main()
