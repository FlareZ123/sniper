"""Compact necessary-condition certificate for five prime minima.

The graph, atom-module, twin, and local-orbit proofs are analytical in the
companion manuscript. This script checks their exact finite arithmetic.
It does not infer realizability from any necessary parameter row.
"""

import json
from math import gcd, isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def atom_row(p, kappa, a):
    r = p-kappa
    s = a-1-r
    row = dict(kappa=kappa, m=kappa//a, a=a, r=r, s=s)
    if a*r % 2:
        return dict(**row, excluded_by='odd degree sum')
    assert s > 0, ('unexpected complete atom below claimed minimum', row)
    possible = []
    for mu in range(1, s+1):
        rem = s*(s-1)-r*mu
        if rem >= 0 and rem % 2 == 0 and a*(rem//2) % 3 == 0:
            possible.append(dict(mu=mu, triangles_at_vertex=rem//2))
    row['possible_mu_and_T'] = possible
    if not possible:
        return dict(**row, excluded_by='complement identity and triangle incidence')
    assert r % 2, ('even internal degree requires a separate argument', row)
    allowed = [b for b in range(1, s+1) if r//gcd(r, b) <= s-1]
    reachable = [True] + [False]*s
    for total in range(1, s+1):
        reachable[total] = any(total >= b and reachable[total-b] for b in allowed)
    assert not reachable[s], ('necessary parameters remain', row, allowed)
    return dict(**row, allowed_local_orbit_sizes=allowed,
                excluded_by='local orbit sizes cannot sum to complement degree')


def instance(p, attained):
    assert prime(p) and p >= 13 and p % 6 == 1
    lower = (2*p+7)//3
    rows = []
    for kappa in range(lower, attained):
        r = p-kappa
        for a in range(2, kappa//2+1):
            if kappa % a == 0 and 1 <= r < a:
                rows.append(atom_row(p, kappa, a))
    return dict(p=p, source_lower=lower, attained_kappa=attained,
                factor_rows_meeting_degree_bounds=rows,
                arithmetic_exclusion_complete=True)


if __name__ == '__main__':
    cases = [(103,78), (109,88), (139,105), (331,240), (349,256)]
    print(json.dumps([instance(p,k) for p,k in cases], indent=2))
