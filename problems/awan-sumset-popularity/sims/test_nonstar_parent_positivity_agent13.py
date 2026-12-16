#!/usr/bin/env python3
"""Exact regression for the two-update-type Farey-parent positivity lemma."""
from itertools import product


def step(p, q, letter):
    if letter == "a":
        return (p[0] + q[0], p[1] + q[1]), q
    return p, (p[0] + q[0], p[1] + q[1])


def run(word):
    p, q = (1, 0), (0, 1)
    for letter in word:
        p, q = step(p, q, letter)
        assert p[0] * q[1] - p[1] * q[0] == 1, (word, p, q)
    return p, q


def check_word(word):
    p, q = run(word)
    nonstar = "a" in word and "b" in word
    if nonstar:
        assert min(*p, *q) >= 1, (word, p, q)
    else:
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

    # Family 2: the b-type suffix keeps P fixed and changes only Q.
    # Enumerate every prefix through length 8 and suffix lengths 1..4.
    retained_cases = 0
    for length in range(9):
        for letters in product("ab", repeat=length):
            prefix = "".join(letters)
            p0, q0 = run(prefix)
            for suffix_len in range(1, 5):
                full = prefix + "b" * suffix_len
                if "a" not in full or "b" not in full:
                    continue
                p_final, q_final = run(full)
                assert p_final == p0, (prefix, suffix_len, p0, p_final)
                assert p_final[0] >= 1 and p_final[1] >= 1, (prefix, suffix_len, p_final)
                # The incoming Q1 may be zero (e.g. prefix='a'); positivity
                # of the coefficient only needs P1>0.
                for q1 in range(9):
                    assert (q1 + 3 * p_final[0]) ** 4 > q1 ** 4
                retained_cases += 1
    assert retained_cases > 1000
    print(
        f"PASS: {checked} words; {nonstar} nonstar words; "
        f"{retained_cases} retained-parent suffix cases; Q1=0 included"
    )


if __name__ == "__main__":
    main()
