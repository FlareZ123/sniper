"""Exact necessary atom-parameter checks; no graph existence is inferred.

This accompanies ../im-results/prime-valency-modules-agent40.md.  It assumes the newly proved prime-atom
module theorem, then checks only its finite integer consequences.  Accepted
rows are necessary possibilities, not realizations or complete proofs.
"""

import json
from math import isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def lower_source(p):
    assert prime(p) and p >= 13 and p % 6 == 1
    return (2 * p + 7) // 3


def factors(k):
    return [(a, k // a) for a in range(2, k // 2 + 1) if k % a == 0]


def eligible_rows(p, k):
    rows = []
    r = p - k
    for a, m in factors(k):
        if not (1 <= r <= a - 1):
            continue
        row = dict(a=a, m=m, r=r, s=a - 1 - r)
        if a * r % 2:
            row['verdict'] = 'excluded: odd degree sum'
        elif row['s'] == 0:
            row['verdict'] = 'clique realization'
        else:
            s = row['s']
            possible_mu = []
            for mu in range(1, s + 1):
                remainder = s * (s - 1) - r * mu
                if remainder < 0 or remainder % 2:
                    continue
                t = remainder // 2
                if a * t % 3:
                    continue
                possible_mu.append(dict(mu=mu, triangles_at_vertex=t))
            row['possible_mu'] = possible_mu
            row['verdict'] = ('necessary parameters remain' if possible_mu else
                              'excluded: complement common-neighbor count')
        rows.append(row)
    return rows


def instance(p, attained_k):
    checked = []
    for k in range(lower_source(p), attained_k):
        rows = eligible_rows(p, k)
        surviving = [r for r in rows if r['verdict'] in
                     ('clique realization', 'necessary parameters remain')]
        assert not surviving, (p, k, surviving)
        checked.append(dict(kappa=k, rows=rows,
                            verdict='all factors excluded' if rows else
                            'no atom factor meets degree bounds'))
    return dict(p=p, source_lower=lower_source(p), attained_kappa=attained_k,
                checked_below=checked,
                scope='Arithmetic necessary conditions only; graph attainer proved separately')


if __name__ == '__main__':
    print(json.dumps([instance(37, 32), instance(43, 33),
                      instance(97, 72), instance(409, 288),
                      instance(211, 156)], indent=2))
