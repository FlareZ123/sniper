#!/usr/bin/env python3
"""Independent literal-machine and forbidden-pattern checks for principal size-3 containers.

The theorem for all lengths is proved in the accompanying manuscript. This
standard-library program supplies finite falsification tests, not that proof.
It does not share the normal-form or bag-compatibility implementation.
"""
from functools import lru_cache
from itertools import combinations, permutations
import argparse
import json
from math import factorial


def standardize(word):
    ordered = {x: i + 1 for i, x in enumerate(sorted(word))}
    return tuple(ordered[x] for x in word)


def principal_class(sigma):
    return frozenset(standardize(tuple(sigma[i] for i in inds))
                     for k in range(4) for inds in combinations(range(3), k))


def literal_machine_outputs(n, sigma):
    allowed = principal_class(sigma)

    @lru_cache(None)
    def suffixes(next_input, container):
        if next_input == n + 1 and not container:
            return frozenset([()])
        ans = set()
        if next_input <= n:
            # Bypass: the next input goes directly to output.
            for tail in suffixes(next_input + 1, container):
                ans.add((next_input,) + tail)
            # Push into any position for which the literal container is allowed.
            for i in range(len(container) + 1):
                new = container[:i] + (next_input,) + container[i:]
                if standardize(new) in allowed:
                    ans.update(suffixes(next_input + 1, new))
        # Every allowed container has at most three entries; s=3 reaches all.
        for i in range(min(3, len(container))):
            value = container[i]
            new = container[:i] + container[i + 1:]
            for tail in suffixes(next_input, new):
                ans.add((value,) + tail)
        return frozenset(ans)

    ans = suffixes(1, ())
    info = suffixes.cache_info()
    suffixes.cache_clear()
    return ans, info.currsize


def bad_deleted_ranks(sigma):
    if sigma in [(1, 2, 3), (3, 2, 1)]:
        return ()
    if sigma in [(1, 3, 2), (2, 3, 1)]:
        return (1,)
    return (1, 2)


def proposed_basis(sigma):
    ans = {(5,) + q for q in permutations(range(1, 5))}
    for r in bad_deleted_ranks(sigma):
        tail = tuple(x for x in range(1, 7) if x not in [4, r, 6])
        ans.update((4, r, 6) + q for q in permutations(tail))
    return frozenset(ans)


def avoids_literal(pi, basis):
    for k in [5, 6]:
        forbidden = {x for x in basis if len(x) == k}
        if forbidden:
            for ix in combinations(range(len(pi)), k):
                if standardize(tuple(pi[i] for i in ix)) in forbidden:
                    return False
    return True


def avoids_fast(pi, sigma):
    # The 24 patterns 5 beta, beta in S4.
    if any(sum(y < x for y in pi[i + 1:]) >= 4 for i, x in enumerate(pi)):
        return False
    bad = bad_deleted_ranks(sigma)
    if not bad:
        return True
    for i, j, k in combinations(range(len(pi)), 3):
        r, a, t = pi[i], pi[j], pi[k]
        if not a < r < t:
            continue
        tail = pi[k + 1:]
        if not any(r < y < t for y in tail):
            continue
        middle = sum(a < y < r for y in tail)
        if 1 in bad and middle >= 2:
            return False
        if 2 in bad and middle >= 1 and any(y < a for y in tail):
            return False
    return True


def rational_counts(sigma, nmax):
    if not bad_deleted_ranks(sigma):
        return [factorial(n) if n <= 4 else 24 * 4 ** (n - 4)
                for n in range(nmax + 1)]
    if bad_deleted_ranks(sigma) == (1,):
        numerator = [1, -4, 2, -2, 1]
        denominator = [1, -5, 5, -3]
    else:
        numerator = [1, -4, 3, -4]
        denominator = [1, -5, 6, -6]
    ans = []
    for n in range(nmax + 1):
        v = numerator[n] if n < len(numerator) else 0
        for j in range(1, min(n + 1, len(denominator))):
            v -= denominator[j] * ans[n - j]
        ans.append(v)
    return ans


def verify(nmax, literal_max):
    report = []
    for sigma in permutations([1, 2, 3]):
        basis = proposed_basis(sigma)
        coeffs = rational_counts(sigma, nmax)
        rows = []
        for n in range(nmax + 1):
            generated, states = literal_machine_outputs(n, sigma)
            predicted = set()
            for pi in permutations(range(1, n + 1)):
                fast = avoids_fast(pi, sigma)
                if n <= literal_max:
                    direct = avoids_literal(pi, basis)
                    assert fast == direct, ('pattern fidelity', sigma, pi, fast, direct)
                if fast:
                    predicted.add(pi)
            assert generated == predicted, (
                'basis mismatch', sigma, n,
                sorted(generated - predicted)[:1], sorted(predicted - generated)[:1])
            assert len(generated) == coeffs[n], ('GF mismatch', sigma, n, len(generated), coeffs[n])
            rows.append({'n': n, 'generated': len(generated), 'literal_machine_states': states})
        # A basis antichain, with every one-entry deletion generated.
        for pi in basis:
            assert not avoids_fast(pi, sigma)
            for j in range(len(pi)):
                shorter = standardize(pi[:j] + pi[j + 1:])
                assert avoids_fast(shorter, sigma), ('nonminimal basis', sigma, pi, j)
        report.append({'sigma': sigma, 'basis_size': len(basis), 'checks': rows})
    return {'status': 'PASS', 'scope': f'all six sigma and all permutations through n={nmax}',
            'literal_pattern_comparison_through': literal_max, 'results': report}


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-n', type=int, default=8)
    parser.add_argument('--literal-max', type=int, default=7)
    args = parser.parse_args()
    print(json.dumps(verify(args.max_n, args.literal_max), indent=2))
