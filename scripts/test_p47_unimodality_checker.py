#!/usr/bin/env python3
"""Regression against one exact historical checker, not a P47 certificate."""
import contextlib
import hashlib
import io
from itertools import product
from pathlib import Path
import sys

EXPECTED = '90ed086f7645357b76d69e246f0a5c40e17d5836'


def load(source, path):
    namespace = {'__name__': 'p47_checker_regression', '__file__': str(path)}
    exec(compile(source, str(path), 'exec'), namespace)
    return namespace['check']


def run(check, final):
    rows = {0: [1], 1: [0, 1], 2: [0, 1, 2], 3: [0, 2, 8, 5],
            4: [0, 6, 40, 45, 14], 5: final}
    output = io.StringIO()
    try:
        with contextlib.redirect_stdout(output):
            check(rows, 5)
    except AssertionError as exc:
        return False, str(exc)
    return True, output.getvalue()


def main(path):
    raw = path.read_bytes()
    git_blob = hashlib.sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest()
    if git_blob != EXPECTED:
        raise AssertionError(f'wrong historical input blob: {git_blob}')
    source = raw.decode('utf-8')
    before = 'for k in range(right, n):'
    after = 'for k in range(left, n):'
    old_message = 'after last maximum {right}'
    new_message = 'after first maximum {left}'
    if source.count(before) != 1 or source.count(old_message) != 1:
        raise AssertionError('unexpected historical checker shape')
    original = load(source, path)
    repaired = load(source.replace(before, after).replace(old_message, new_message), path)
    bad = [0, 24, 439, 1, 439, 42]
    plateau = [0, 24, 293, 293, 293, 42]
    unique = [0, 24, 300, 400, 179, 42]
    passed, detail = run(original, bad)
    if not passed or 'PASS exact total mass, endpoint identities, and unimodality' not in detail:
        raise AssertionError(f'expected historical false PASS; got {detail}')
    print('Reproduced exact historical false PASS on synthetic separated maxima')
    passed, detail = run(repaired, bad)
    if passed or 'UNIMODALITY COUNTEREXAMPLE n=5, k=3' not in detail:
        raise AssertionError(f'repaired checker did not reject the valley: {detail}')
    for row in (plateau, unique):
        passed, detail = run(repaired, row)
        if not passed:
            raise AssertionError(f'repaired checker rejected valid synthetic row {row}: {detail}')
    # Compare the first-maximum predicate with the existential-mode definition.
    checked = 0
    for n in range(1, 9):
        for p in product(range(4), repeat=n):
            first = p.index(max(p))
            fixed = all(p[k] <= p[k + 1] for k in range(first)) and all(
                p[k] >= p[k + 1] for k in range(first, n - 1))
            definition = any(all(p[k] <= p[k + 1] for k in range(m)) and all(
                p[k] >= p[k + 1] for k in range(m, n - 1)) for m in range(n))
            if fixed != definition:
                raise AssertionError(f'predicate mismatch: {p}')
            checked += 1
    print(f'PASS repaired checker and {checked} small-array predicate comparisons')
    print('Synthetic rows only; no mathematical claim about actual Stirling rows.')


if __name__ == '__main__':
    if len(sys.argv) != 2:
        raise SystemExit('usage: test_p47_unimodality_checker.py HISTORICAL_CHECKER')
    main(Path(sys.argv[1]))
