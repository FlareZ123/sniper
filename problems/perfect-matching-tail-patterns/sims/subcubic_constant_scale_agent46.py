"""Exact coefficient checks for the new constant-scale subcubic theorem.

Comb polynomials are computed with a two-state transfer recurrence and the
oriented core with a three-state tree DP. The universal claim is analytic.
"""
from functools import lru_cache
from hashlib import sha256
from itertools import product
from pathlib import Path
import json


@lru_cache(None)
def comb(m, r):
    J, K = [1] + [0] * r, [1] + [0] * r
    for _ in range(m):
        nj, nk = [], []
        for q in range(r + 1):
            jm1, jm2 = (J[q - 1] if q else 0), (J[q - 2] if q >= 2 else 0)
            km1 = K[q - 1] if q else 0
            nj.append(2 * J[q] + 3 * jm1 + jm2 + K[q] + km1)
            nk.append(K[q] + km1 + 2 * jm1 + jm2)
        J, K = nj, nk
    assert J[0] == (1 << (m + 1)) - 1 and K[0] == 1
    if r:
        assert K[1] == (1 << (m + 2)) - m - 4
    return tuple(J), tuple(K)


def multiply(a, b, r):
    return [sum(a[i] * b[q - i] for i in range(q + 1)) for q in range(r + 1)]


def core(eps):
    R, g = len(eps) + 1, [0, 0]
    C = 4 * R * R
    for sign in eps:
        g.append(2 * g[-1] - g[-2] + sign)
    w, pref, edges = [5 * C] * R, [1] * R, []
    for j in range(1, R):
        left, middle, right = len(w), len(w) + 1, len(w) + 2
        vl = C if j == 1 else C // 2
        vr = C // 2
        w.extend([vl if j == 1 else vl // 2,
                  C // 2 + g[j + 1] - g[j],
                  vr if j == R - 1 else vr // 2])
        pref.extend([2, 2, 2])
        edges.extend([(j - 1, left), (left, middle), (j, right), (right, middle)])
    return R, C, g, w, pref, edges


def coefficients(eps, p=16):
    R, C, g, w, pref, edges = core(eps)
    d = len(w)
    adj = [[] for _ in w]
    for u, v in edges:
        adj[u].append((v, True))
        adj[v].append((u, False))

    def visit(v, parent):
        J, K = comb(p * w[v], R)
        states = [[0] + list(J[:-1]), list(J if pref[v] == 1 else K),
                  list(J if pref[v] == 2 else K)]
        for child, forward in adj[v]:
            if child == parent:
                continue
            child_polys = visit(child, v)
            for s in range(3):
                allowed = [t for t in range(3)
                           if not ((s == 1 and t == 2) if forward else (t == 1 and s == 2))]
                subtotal = [sum(child_polys[t][q] for t in allowed) for q in range(R + 1)]
                states[s] = multiply(states[s], subtotal, R)
        return states

    polys = visit(0, -1)
    S = [sum(a[q] for a in polys) for q in range(R + 1)]
    leading = [1 << R, 12 * (1 << R)]
    leading += [(1 << R) * 8 * 24 ** (q - 1) for q in range(2, R)]
    leading += [(1 << R) * 128 * 24 ** (R - 2)]
    M = [5 * C * R + C * q + g[q] for q in range(R + 1)]
    assert len(leading) == R + 1
    for q in range(R + 1):
        base = leading[q] << (p * M[q])
        assert 15 * base < 16 * S[q] < 17 * base, (eps, p, q)
    for r, sign in enumerate(eps, 1):
        diff = S[r - 1] * S[r + 1] - S[r] ** 2
        assert sign * diff > 0, (eps, p, r)
    W = sum(w)
    assert W == 24 * R ** 3 + g[R]
    order = 2 * (d + 2 * p * W)
    assert order <= 1546 * R ** 3
    return {"signs": list(eps), "p": p, "R": R,
            "leading_constants": leading, "profile": M, "order": order,
            "coefficient_bit_lengths": [x.bit_length() for x in S],
            "coefficient_sha256": [sha256(x.to_bytes((x.bit_length() + 7) // 8, 'big')).hexdigest() for x in S],
            "relative_one_sixteenth_bounds": True, "strict_signs": True,
            "status": "PASS"}


if __name__ == "__main__":
    cases = [coefficients(eps) for K in (1, 2, 3) for eps in product((-1, 1), repeat=K)]
    result = {"status": "PASS", "scope": "New subcubic p=16 theorem; exact integer transfer and core DP; finite corroboration only",
              "patterns": len(cases), "coefficient_pairs": 2 * sum(c["R"] + 1 for c in cases),
              "strict_signs": sum(len(c["signs"]) for c in cases), "cases": cases}
    Path('subcubic-constant-scale-agent46.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({k: v for k, v in result.items() if k != 'cases'}))
