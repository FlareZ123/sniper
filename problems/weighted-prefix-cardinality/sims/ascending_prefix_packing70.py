#!/usr/bin/env python3
"""Exact diagnostics for the ascending-order relative prefix-packing lemma.

No third-party packages. The proof and statement are in the adjacent Markdown note.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import factorial
from random import Random


def sp_residual_closure(code):
    code = tuple(code)
    if len(set(code)) != len(code) or "" in code:
        return None
    stack = [v[len(u):] for u in code
             for v in code if len(u) < len(v) and v.startswith(u)]
    seen = set()
    while stack:
        r = stack.pop()
        if not r:
            return None
        if r in seen:
            continue
        seen.add(r)
        for w in code:
            if r == w:
                return None
            if r.startswith(w):
                stack.append(r[len(w):])
            elif w.startswith(r):
                stack.append(w[len(r):])
    return seen


def uniquely_decipherable(code):
    return sp_residual_closure(code) is not None


def parikh(word, alphabet):
    return tuple(word.count(a) for a in alphabet)


def componentwise_le(x, y):
    return all(a <= b for a, b in zip(x, y))


def multinomial(v):
    n = sum(v)
    out = factorial(n)
    for x in v:
        out //= factorial(x)
    return out


def capacity(beta, alphabet, distinguished):
    k = sum(beta)
    h = sum(beta[i] for i, a in enumerate(alphabet) if a not in distinguished)
    return h * multinomial(beta) // k if k else 0


def criteria(high, alphabet, distinguished):
    demand = Counter(parikh(w, alphabet) for w in high)
    ascending = descending = True
    for beta, n_beta in demand.items():
        shorter = sum(
            n_gamma * multinomial(tuple(beta[i] - gamma[i]
                                       for i in range(len(alphabet))))
            for gamma, n_gamma in demand.items()
            if gamma != beta and componentwise_le(gamma, beta))
        longer = sum(
            n_gamma for gamma, n_gamma in demand.items()
            if gamma != beta and componentwise_le(beta, gamma))
        ascending &= n_beta + shorter <= capacity(beta, alphabet, distinguished)
        descending &= n_beta + longer <= capacity(beta, alphabet, distinguished)
    return ascending, descending


def all_words_of_type(beta, alphabet):
    def rec(counts):
        if not any(counts):
            yield ""
            return
        for i, letter in enumerate(alphabet):
            if counts[i]:
                rest = list(counts)
                rest[i] -= 1
                for suffix in rec(tuple(rest)):
                    yield letter + suffix
    yield from rec(tuple(beta))


def prefix_free(words):
    return (len(words) == len(set(words)) and
            not any(u != v and v.startswith(u)
                    for u in words for v in words))


def greedy_ascending(high, alphabet, distinguished):
    demand = defaultdict(list)
    for word in high:
        demand[parikh(word, alphabet)].append(word)
    chosen, assignment = [], {}
    for beta in sorted(demand, key=sum):
        available = [
            w for w in all_words_of_type(beta, alphabet)
            if w and w[0] not in distinguished
            and not any(w.startswith(p) or p.startswith(w) for p in chosen)
        ]
        if len(available) < len(demand[beta]):
            return None
        for source, output in zip(demand[beta], available):
            chosen.append(output)
            assignment[source] = output
    return assignment if prefix_free(list(distinguished) + chosen) else None


def rotate_initial_S(word, distinguished):
    j = 0
    while j < len(word) and word[j] in distinguished:
        j += 1
    return word[j:] + word[:j]


def main():
    alphabet, distinguished = "sh", ("s",)
    source, high = ["s", "sh", "hshh"], ["sh", "hshh"]
    residuals = sp_residual_closure(source)
    assert residuals == {"h", "shh", "hh"}
    assignment = greedy_ascending(high, alphabet, distinguished)
    assert assignment == {"sh": "hs", "hshh": "hhsh"}
    old = [rotate_initial_S(w, distinguished) for w in high]
    token_output = ["s", assignment["sh"], assignment["hshh"]]
    assert not prefix_free(["s", *old])
    assert prefix_free(token_output)

    encode = lambda w: "".join("ab" if x == "s" else "bb" for x in w)
    physical_source = [encode(w) for w in source]
    physical_output = [encode(w) for w in token_output]
    marker = "a" * 8
    assert all("b" in w for w in physical_source)
    assert prefix_free(physical_output + [marker])
    assert [parikh(w, "ab") for w in physical_source] == \
           [parikh(w, "ab") for w in physical_output]

    cap_beta = capacity((1, 1), alphabet, distinguished)
    cap_gamma = capacity((1, 3), alphabet, distinguished)
    suffix_count = multinomial((0, 2))
    assert cap_beta == 1 and cap_gamma == 3
    assert 1 + suffix_count <= cap_gamma
    assert 1 + 1 > cap_beta

    stats = Counter()
    binary, S = "ab", ("a",)
    words = ["".join(w) for k in range(1, 5)
             for w in product(binary, repeat=k) if "b" in w]
    for size in range(5):
        for high_words in combinations(words, size):
            code = (*S, *high_words)
            if not uniquely_decipherable(code):
                continue
            asc, desc = criteria(high_words, binary, S)
            stats["exhaustive_ud"] += 1
            stats["exhaustive_ascending"] += asc
            stats["exhaustive_descending"] += desc
            stats["exhaustive_ascending_only"] += asc and not desc
            if asc:
                assert greedy_ascending(high_words, binary, S) is not None

    rng = Random(7020261214)
    for _ in range(5000):
        alphabet = rng.choice(("ab", "abc", "abcd"))
        distinguished = tuple(alphabet[:rng.randint(1, len(alphabet) - 1)])
        code = list(distinguished)
        for _ in range(rng.randint(1, 12)):
            for _ in range(12):
                word = "".join(rng.choices(alphabet, k=rng.randint(1, 7)))
                if word not in code and uniquely_decipherable((*code, word)):
                    code.append(word)
                    break
        high_words = [w for w in code if w not in distinguished]
        asc, desc = criteria(high_words, alphabet, distinguished)
        stats["random_ud"] += 1
        stats["random_ascending"] += asc
        stats["random_descending"] += desc
        stats["random_ascending_only"] += asc and not desc
        if asc:
            assert greedy_ascending(high_words, alphabet, distinguished) is not None

    print("source:", source)
    print("Sardinas-Patterson residual closure:", sorted(residuals))
    print("naive rotation:", old)
    print("ascending assignment:", assignment)
    print("physical output + marker:", physical_output + [marker])
    print("budgets: cap(1,1)=1; cap(1,3)=3; ascending upper demand=2")
    print("diagnostics:", dict(stats))


if __name__ == "__main__":
    main()
