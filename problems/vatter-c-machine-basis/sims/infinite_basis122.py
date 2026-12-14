#!/usr/bin/env python3
"""Finite falsification tests for the all-length finite-container counterexample.

Literal recognizer explores all legal push/pop/bypass steps, including read-
ahead. The separate canonical recognizer is useful for longer examples. Neither
bounded test replaces the manuscript's all-parameter minimality proof.
"""
from functools import lru_cache
from itertools import permutations
import argparse
import json

C = {(), (1,), (1, 2), (2, 1), (1, 3, 2), (2, 1, 3)}


def standardize(word):
    ranks = {x: i + 1 for i, x in enumerate(sorted(word))}
    return tuple(ranks[x] for x in word)


def allowed(container):
    return len(container) <= 3 and standardize(container) in C


def canonical_member(pi):
    possible = {()}
    record = 0
    for x in pi:
        if x > record:
            old = next(iter(possible))
            new = tuple(range(record + 1, x))
            if len(old) + len(new) > 3:
                return False
            oldset = set(old)
            possible = {q for q in permutations(old + new)
                        if allowed(q)
                        and tuple(y for y in q if y in oldset) in possible}
            record = x
        else:
            possible = {q[:j] + q[j + 1:] for q in possible
                        if (j := q.index(x)) < 2}
        if not possible:
            return False
    return possible == {()}


def literal_member(pi):
    n = len(pi)

    @lru_cache(None)
    def visit(next_input, container, out_position):
        if out_position == n:
            return next_input == n + 1 and not container
        desired = pi[out_position]
        if next_input <= n and desired == next_input:
            if visit(next_input + 1, container, out_position + 1):
                return True
        for i in range(min(2, len(container))):
            if container[i] == desired:
                if visit(next_input, container[:i] + container[i + 1:], out_position + 1):
                    return True
        if next_input <= n and len(container) < 3:
            for i in range(len(container) + 1):
                q = container[:i] + (next_input,) + container[i:]
                if allowed(q) and visit(next_input + 1, q, out_position):
                    return True
        return False

    result = visit(1, (), 0)
    states = visit.cache_info().currsize
    visit.cache_clear()
    return result, states


def obstruction(k, initial_rank=2, reverse_last_pair=False):
    """Four patterns of length 2*k+6: initial rank 2/3 and tail orientation."""
    assert k >= 0 and initial_rank in (2, 3)
    pending = [1, 2, 3]
    result = []
    for j, rank in enumerate([initial_rank] + [1] * k):
        result += [2 * j + 4, pending.pop(rank - 1)]
        pending.append(2 * j + 5)
    result.append(2 * k + 6)
    terminal_rank = 2 if k % 2 == 0 else 3
    result.append(pending.pop(terminal_rank - 1))
    result.extend(reversed(pending) if reverse_last_pair else pending)
    assert sorted(result) == list(range(1, len(result) + 1))
    return tuple(result)


def pi_family(m, reverse_last_pair=False):
    """The originally discovered even-k, initial-middle subfamily."""
    return obstruction(2 * m, 2, reverse_last_pair)


def gf_coefficients(nmax):
    numerator = [1, -5, 5, -1, 4]
    denominator = [1, -6, 9, -4, 2]
    result = []
    for n in range(nmax + 1):
        v = numerator[n] if n < len(numerator) else 0
        for j in range(1, min(n + 1, len(denominator))):
            v -= denominator[j] * result[n - j]
        result.append(v)
    return result


def main(max_k, census_n):
    rows = []
    for k in range(max_k + 1):
        for initial in (2, 3):
            for reverse in (False, True):
                pi = obstruction(k, initial, reverse)
                accept, states = literal_member(pi)
                assert not accept and not canonical_member(pi), ('family accepted', k, initial, reverse)
                deletion_states = 0
                for i in range(len(pi)):
                    minor = standardize(pi[:i] + pi[i + 1:])
                    good, used = literal_member(minor)
                    deletion_states += used
                    assert good and canonical_member(minor), ('deletion failed', k, initial, reverse, i, pi[i])
                rows.append({'k': k, 'initial_rank': initial, 'reverse_last_pair': reverse,
                             'length': len(pi), 'rejected': True,
                             'accepted_single_deletions': len(pi),
                             'literal_states_original': states,
                             'literal_states_deletions_total': deletion_states})
    # The stated five-element basis of the finite container class.
    forbidden3 = {(1, 2, 3), (2, 3, 1), (3, 1, 2), (3, 2, 1)}
    from itertools import combinations
    allowed4 = [p for p in permutations(range(1, 5))
                if all(standardize(tuple(p[i] for i in ix)) not in forbidden3
                       for ix in combinations(range(4), 3))]
    assert allowed4 == [(2, 1, 4, 3)]
    census = []
    coefficients = gf_coefficients(census_n)
    for n in range(census_n + 1):
        generated = 0
        minimal = set()
        for pi in permutations(range(1, n + 1)):
            if canonical_member(pi):
                generated += 1
                continue
            if n > 5 and any(sum(y < x for y in pi[i + 1:]) >= 4
                             for i, x in enumerate(pi)):
                continue  # It contains a proper length-five capacity obstruction.
            if all(canonical_member(standardize(pi[:i] + pi[i + 1:])) for i in range(n)):
                minimal.add(pi)
        expected = set()
        if n == 5:
            expected = {(5,) + q for q in permutations(range(1, 5))}
        if n >= 6 and n % 2 == 0:
            expected = {obstruction((n - 6) // 2, a, rev)
                        for a in (2, 3) for rev in (False, True)}
        assert minimal == expected, ('basis census mismatch', n, minimal - expected, expected - minimal)
        assert generated == coefficients[n], ('GF mismatch', n, generated, coefficients[n])
        census.append({'n': n, 'generated': generated, 'minimal_basis_count': len(minimal),
                       'basis': [list(p) for p in sorted(minimal)]})
    return {'status': 'PASS', 'container_class': [list(p) for p in sorted(C, key=lambda x:(len(x),x))],
            'container_basis': ['123', '231', '312', '321', '2143'],
            'literal_pop_width': 2, 'parameter_range': [0, max_k],
            'tested_single_deletions': sum(r['accepted_single_deletions'] for r in rows),
            'literal_family_checks': rows, 'exhaustive_census': census}


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--max-k', type=int, default=19)
    p.add_argument('--census-n', type=int, default=8)
    args = p.parse_args()
    print(json.dumps(main(args.max_k, args.census_n), indent=2))
