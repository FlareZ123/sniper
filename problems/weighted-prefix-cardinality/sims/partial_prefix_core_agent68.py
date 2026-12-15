#!/usr/bin/env python3
"""Exact finite diagnostics for the partial-prefix completion-shell bound.

The mathematical claim is proved in im-results/partial-prefix-core-capacity-agent68.md.
This script checks small literal dictionaries by exact Sardinas-Patterson, then
enumerates bounded partial realizations and verifies the shell injection bound.
"""
from collections import defaultdict
from itertools import combinations, product
from math import comb


def words(maxlen=5):
    out = []
    for n in range(1, maxlen + 1):
        for bits in product("ab", repeat=n):
            w = "".join(bits)
            if "a" in w and 1 <= w.count("b") <= 2:
                out.append(w)
    return out


def is_ud(code):
    # Exact Sardinas-Patterson: all residuals are suffixes of finitely many
    # codewords, so the reachable residual set stabilizes.
    residuals = set()
    for x in code:
        for y in code:
            if x == y:
                continue
            if x.startswith(y):
                z = x[len(y):]
                if not z:
                    return False
                residuals.add(z)
            elif y.startswith(x):
                z = y[len(x):]
                if not z:
                    return False
                residuals.add(z)
    seen = set()
    while residuals - seen:
        new = residuals - seen
        seen |= new
        nxt = set()
        for r in new:
            for c in code:
                if r.startswith(c):
                    z = r[len(c):]
                    if not z:
                        return False
                    nxt.add(z)
                elif c.startswith(r):
                    z = c[len(r):]
                    if not z:
                        return False
                    nxt.add(z)
        residuals |= nxt
    return True


def trim_core(y):
    left = 0
    while left < len(y) and y[left] == "b":
        left += 1
    right = len(y)
    while right > left and y[right - 1] == "b":
        right -= 1
    return y[left:right], left, len(y) - right


def core_capacity(m, j):
    if j < 0:
        return 0
    if m == 1:
        return int(j == 0)
    if m < 1:
        return 0
    return comb(m + j - 2, j)


def partial_representations(code, max_complete=2, max_gap=2):
    positive = [w for w in code if "a" in w]
    for leading in range(max_gap + 1):
        for n in range(max_complete + 1):
            for complete in product(positive, repeat=n):
                for gaps in product(range(max_gap + 1), repeat=n):
                    prefix = "b" * leading
                    for w, gap in zip(complete, gaps):
                        prefix += w + "b" * gap
                    for final in positive:
                        for cut in range(1, len(final)):
                            x = prefix + final[:cut]
                            if x.count("a"):
                                yield x, prefix + final, leading


def shell_bound(N, J, t, r, leading):
    m = N + t
    k = J + r - leading
    return sum(core_capacity(m, j) for j in range(max(0, k - 4), k + 1)))


def main():
    candidates = words()
    dictionary_count = representation_count = shell_count = core_layer_checks = 0
    for pair in combinations(candidates, 2):
        code = ("b",) + pair
        if not is_ud(code):
            continue
        global_core_realizations = defaultdict(dict)
        chosen = {}
        for x, y in partial_representations(code):
            key = (x.count("a"), x.count("b"), x)
            if key not in chosen or (len(y), y) < (len(chosen[key]), chosen[key]):
                chosen[key] = y

        shells = defaultdict(list)
        for (N, J, x), y in chosen.items():
            t = y.count("a") - N
            r = y.count("b") - J
            shells[N, J, t, r].append((x, y))

        for (N, J, t, r), entries in shells.items():
            completions = [y for _, y in entries]
            assert len(completions) == len(set(completions))
            assert 0 <= t <= 5 and 0 <= r <= 2
            assert len(entries) <= shell_bound(N, J, t, r)
            for x, y in entries:
                core, p, q = trim_core(y)
                assert p <= 2 and q <= 2
                assert core.count("a") == N + t
                assert core.count("b") == J + r - p - q
                layer = (core.count("a"), core.count("b"))
                previous = global_core_realizations[layer].get(core)
                assert previous is None or previous == y
                global_core_realizations[layer][core] = y
            representation_count += len(entries)
            shell_count += 1
        for (m, j), cores in global_core_realizations.items():
            assert len(cores) <= core_capacity(m, j)
        core_layer_checks += len(global_core_realizations)
        dictionary_count += 1

    assert is_ud(("b", "abba"))
    assert is_ud(("b", "ab", "aab"))
    assert trim_core("ab")[0] == trim_core("bab")[0] == "a"

    print("PASS exact-SP dictionaries:", dictionary_count)
    print("PASS distinct partial prefixes:", representation_count)
    print("PASS completion shells:", shell_count)
    print("PASS global core-layer injectivity checks:", core_layer_checks)
    assert is_ud(("b", "abba"))
    assert is_ud(("b", "ab", "aab"))
    assert trim_core("ab")[0] == trim_core("bab")[0] == "a"
    assert is_ud(("b", "aab", "abba"))
    x = "aab" + "bb" + "a"
    y = "aab" + "bb" + "abba"
    core, left, right = trim_core(y)
    assert y.startswith(x) and (x.count("a"), x.count("b")) == (3, 3)
    suffix = y[len(x):]
    assert (suffix.count("a"), suffix.count("b")) == (1, 2)
    assert (left, right, core.count("a"), core.count("b")) == (0, 0, 4, 5)
    for L in range(4, 9):
        W1 = []
        W2 = []
        for middle in product("ab", repeat=L - 2):
            w = "a" + "".join(middle) + "a"
            if w.count("b") == 1:
                W1.append(w)
            elif w.count("b") == 2:
                W2.append(w)
        assert len(W1) == L - 2
        assert len(W2) == comb(L - 2, 2)
        histories = set()
        for w1, w2, w3 in product(W1, repeat=3):
            for w4 in W2:
                x = w1 + w2 + w3 + "a"
                y = w1 + w2 + w3 + w4
                core, left, right = trim_core(y)
                assert y.startswith(x)
                assert (x.count("a"), x.count("b")) == (3 * L - 2, 3)
                assert (y.count("a") - x.count("a"), y.count("b") - x.count("b")) == (L - 3, 2)
                assert (left, right, core.count("a"), core.count("b")) == (0, 0, 4 * L - 5, 5)
                histories.add((x, y))
        assert len(histories) == (L - 2) ** 3 * comb(L - 2, 2)
    print("PASS trailing-b phase, exterior-padding, and reachable degree-five controls")
    print("scope: two positive-a codewords, word length <=5,")
    print("       <=2 completed factors, leading/internal gaps <=2")


if __name__ == "__main__":
    main()

# Regression is run by .github/workflows/agent68-partial-prefix-core.yml on ci/agent68.
