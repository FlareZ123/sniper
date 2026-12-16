"""Exact certificate for the equal-bulk / three-label small-row branch.

Python 3 standard library only. This verifies 28 integer Walsh annihilators
and the complete exceptional field p=7. No solver, numerical rank test,
prime extrapolation, or hyperplane-label enumeration is used.
"""
from pathlib import Path
import json
from itertools import product

DATA = Path(__file__).with_name('small_row_triple135_certificates.json')
E = (4, 5, 6, 8)
U = (7, 9, 10, 11, 12, 13, 14, 15)
T = (4, 4, 4, 5, 8, 6, 6, 6)
Q = (7, 12)
SPECIAL = tuple(range(-3, 3))


def hit(w, g):
    return (w & g).bit_count() & 1


def columns():
    gaps = tuple(sum(hit(w, g) * (1 - 2 * (g in Q)) for g in U)
                 for w in range(16))
    assert min(gaps) == 0
    words = tuple(sum(hit(w, g) << i for i, g in enumerate(T))
                  for w in range(16))
    masks = tuple(j for j in range(256) if j.bit_count() % 2 == 0
                  and any(gaps[w] + (j ^ words[w]).bit_count() <= 2
                          for w in range(16)))
    assert len(masks) == 77
    return masks


def row_difference(q, values):
    """Returns 2L-2, or None when a free scalar occurs.

    Each free scalar is assumed outside SPECIAL. In this case the equality
    2L=2 would force that scalar to one of -3,...,2, so the row is known.
    """
    k = (q & 31).bit_count()
    b = tuple((q >> (5 + i)) & 1 for i in range(3))
    s = sum(b)
    if s == 0:
        return k - 2
    if s == 3:
        return k - 3
    if s == 1:
        i = b.index(1)
        if values[i] is None:
            assert 2 - k in SPECIAL
            return None
        return k + values[i] - 2
    i = b.index(0)
    if values[i] is None:
        assert k - 3 in SPECIAL
        return None
    return k - 3 - values[i]


def expected_rational_cases():
    return [(None, None, None)] + [(s, None, None) for s in SPECIAL] + [
        (s, t, -1-s-t) for s in SPECIAL for t in SPECIAL if s <= t]


def only_two_three(n):
    n = abs(n)
    if not n:
        return False
    for p in (2, 3):
        while n % p == 0:
            n //= p
    return n == 1


def check_case(case, masks, p=0):
    values = tuple(case['values'])
    weights = dict(case['weights'])
    assert len(weights) == len(case['weights'])
    assert weights.get(0, 0) != 0
    assert all(type(q) is int and 0 <= q < 128 and type(a) is int and a
               for q, a in weights.items())
    for q in weights:
        difference = row_difference(q, values)
        if p:
            assert difference is not None and difference % p != 0
        elif difference is not None:
            assert difference != 0 and abs(difference) <= 8
    for j in masks:
        z = sum(a * (-1 if (q & j).bit_count() % 2 else 1)
                for q, a in weights.items())
        assert (z % p == 0 if p else z == 0)
    if p:
        assert weights[0] % p != 0
    else:
        assert only_two_three(weights[0])
    return len(weights)


def main():
    data = json.loads(DATA.read_text())
    assert tuple(data['shape']) == E
    assert tuple(data['interior']) == U
    assert tuple(data['leftover_types']) == T
    assert tuple(data['extra_types']) == Q
    masks = columns()
    rational = data['rational_cases']
    assert [tuple(c['values']) for c in rational] == expected_rational_cases()
    rational_terms = sum(check_case(c, masks) for c in rational)
    modular = data['modular_cases']
    expected = {(p, u, v, (-1-u-v) % p)
                for p in (7,) for u, v in product(range(p), repeat=2)}
    actual = {(c['prime'], *c['values']) for c in modular}
    assert actual == expected and len(modular) == len(expected)
    modular_terms = sum(check_case(c, masks, c['prime']) for c in modular)
    print('PASS: 77 exact allowed even Walsh columns; '
          f'{len(rational)} integer certificates ({rational_terms} terms); '
          f'{len(modular)} exceptional-field certificates ({modular_terms} terms).')
    print('All-prime transfer: integer RHS weights have only prime factors 2,3; '
          'fixed nonzero row differences have absolute value <=8. '
          'Thus integer cases apply to p>=11; all p=7 cases are explicit.')


if __name__ == '__main__':
    main()
