"""Exact degreewise Smith profiles of the fully top-decorated cactus ring at m=4,5.

This is a thin wrapper around cactus_prime_transfer30.cactus_profile.  The
mathematical reduction is in im-results/cactus-smith-inflation-agent78.md.

Input blocks are the edge/cycle blocks of one connected cactus, with vertices
labelled consecutively from 0.  A block is a list of its vertices in cyclic
order (an edge is a 2-list).
"""
from collections import Counter

from cactus_prime_transfer30 import cactus_profile, hilbert, literal_scalar_profile


def _trim(poly):
    poly = list(poly)
    while poly and poly[-1] == 0:
        poly.pop()
    return tuple(poly)


def _sub(a, b):
    n = max(len(a), len(b))
    out = [(a[i] if i < len(a) else 0) -
           (b[i] if i < len(b) else 0) for i in range(n)]
    if any(x < 0 for x in out):
        raise AssertionError(("negative profile coefficient", a, b, out))
    return _trim(out)


def _coeff(poly, degree):
    return poly[degree] if degree < len(poly) else 0


def exact_profile(m, blocks):
    """Return free, order-m, and order-m(m-2) Hilbert polynomials.

    Valid for m=4 or m=5 and connected cacti.  The theorem implies that no
    other nonunit invariant-factor orders occur.
    """
    if m not in (4, 5):
        raise ValueError("the exact low-index theorem currently covers m=4,5")
    if not blocks:
        # One isolated vertex: Z[x]/(x^m, m*x^(m-1)).
        return {
            "free": tuple([1] * (m - 1)),
            "order_m": tuple([0] * (m - 1) + [1]),
            "order_mq": (),
        }
    vertices = {v for block in blocks for v in block}
    n = max(vertices) + 1
    if vertices != set(range(n)):
        raise ValueError("vertex labels must be consecutive and every vertex must occur")
    if any(len(block) < 2 for block in blocks):
        raise ValueError("each block must be an edge or a cycle")

    q = m - 2
    p_total = 2 if m == 4 else 5
    p_high = 2 if m == 4 else 3

    # D_m = C_m/(m*x_v^(m-1)); the decoration disappears over F_p_total.
    d_decorations = [[(m, m - 1)] for _ in range(n)]
    d_q = hilbert(cactus_profile(m, blocks, d_decorations, 0))
    d_p = hilbert(cactus_profile(m, blocks, d_decorations, p_total))

    # S_m = C_m/(x_v^(m-1)); its nonunit factors are all exactly q.
    s_decorations = [[(1, m - 1)] for _ in range(n)]
    s_q = hilbert(cactus_profile(m, blocks, s_decorations, 0))
    s_p = hilbert(cactus_profile(m, blocks, s_decorations, p_high))

    if d_q != s_q:
        raise AssertionError(("Smith inflation must preserve free rank", d_q, s_q))
    total_torsion = _sub(d_p, d_q)
    order_mq = _sub(s_p, s_q)
    order_m = _sub(total_torsion, order_mq)
    return {"free": s_q, "order_m": order_m, "order_mq": order_mq}


def verify_small_cases():
    """Compare the transfer output with literal integral Smith diagonals."""
    cases_by_m = {
        4: {
            "triangle": [[0, 1, 2]],
            "two-triangle-path": [[0, 1, 2], [0, 3, 4]],
            "triangle-edge": [[0, 1, 2], [0, 3]],
        },
        5: {
            "triangle": [[0, 1, 2]],
        },
    }
    for m, cases in cases_by_m.items():
        q = m - 2
        for name, blocks in cases.items():
            n = max(v for block in blocks for v in block) + 1
            d_decorations = [[(m, m - 1)] for _ in range(n)]
            s_decorations = [[(1, m - 1)] for _ in range(n)]
            predicted = exact_profile(m, blocks)
            d_literal = literal_scalar_profile(m, blocks, d_decorations)
            s_literal = literal_scalar_profile(m, blocks, s_decorations)
            degrees = set(d_literal) | set(s_literal)
            for degree in degrees:
                d_orders = [x for x in d_literal.get(degree, ()) if x > 1]
                s_orders = [x for x in s_literal.get(degree, ()) if x > 1]
                if any(x not in (m, m * q) for x in d_orders):
                    raise AssertionError((m, name, degree, "unexpected D order", d_orders))
                if any(x != q for x in s_orders):
                    raise AssertionError((m, name, degree, "unexpected S order", s_orders))
                if sum(x == m for x in d_orders) != _coeff(predicted["order_m"], degree):
                    raise AssertionError((m, name, degree, "order-m mismatch"))
                if sum(x == m * q for x in d_orders) != _coeff(predicted["order_mq"], degree):
                    raise AssertionError((m, name, degree, "order-mq mismatch"))
                if len(s_orders) != _coeff(predicted["order_mq"], degree):
                    raise AssertionError((m, name, degree, "inflated S mismatch"))
            print("PASS", m, name, "orders",
                  {m: sum(predicted["order_m"]),
                   m * q: sum(predicted["order_mq"])})
    return True

if __name__ == "__main__":
    verify_small_cases()
