"""Independent exact finite-model checks for Agent13's sampling formulas.

This does not prove the graph-theoretic packing lemmas. It checks the local
probability identities used by the complete-edge and nested-pair repairs.
"""
from fractions import Fraction as F
import unittest


def convolve(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def block_distribution(p, kind):
    z, t = 1 - 2*p, 1-p
    if kind == "pair":
        return [z, 2*p]
    if kind == "single":
        return [t, p]
    raise ValueError(kind)


def at_most_one(distributions):
    total = [F(1)]
    for dist in distributions:
        total = convolve(total, dist)
    return sum(total[:2])


def exact_h(d, p, r, j):
    """Enumerate seed states in the vertex's own block and neighbor blocks."""
    k = d-r-2*j
    assert k >= 0
    others = [block_distribution(p, "pair")] * j
    others += [block_distribution(p, "single")] * k
    if r == 0:
        return (1-p) * at_most_one(others)
    # In the vertex's own matching block, it is unseeded with mass 1-p:
    # its mate is seeded with mass p, or neither endpoint with mass z.
    z = 1-2*p
    no_own_seed = z * at_most_one(others)
    dist = [F(1)]
    for item in others:
        dist = convolve(dist, item)
    return no_own_seed + p * dist[0]


def stated_h(d, p, r, j):
    z, t = 1-2*p, 1-p
    k = d-r-2*j
    return (z if r else t) * z**j * t**k * (1+(2*j+r)*p/z+k*p/t)


def convolve_many(distributions):
    out = [F(1)]
    for dist in distributions:
        out = convolve(out, dist)
    return out


def exactly_one(distributions):
    dist = convolve_many(distributions)
    return dist[1] if len(dist) > 1 else F(0)


def no_seed(distributions):
    return convolve_many(distributions)[0]


def exact_pair_success(i, j, e, k, c, p):
    """Enumerate the two disjoint sufficient events in the pair repair."""
    z, t = 1-2*p, 1-p
    a, b = i-c-2*j, e-c-2*k
    assert a >= 0 and b >= 0 and c >= 1
    u_ex = [block_distribution(p, "pair")] * j
    u_ex += [block_distribution(p, "single")] * a
    v_ex = [block_distribution(p, "pair")] * k
    v_ex += [block_distribution(p, "single")] * b
    # Both unmatched endpoints are unseeded (mass t^2).
    # Event A: common set has no seed; each exclusive set has exactly one.
    A = t**c * exactly_one(u_ex) * exactly_one(v_ex)
    # Event B: exactly one common seed; both exclusive sets have no seeds.
    B = c*p*t**(c-1) * no_seed(u_ex) * no_seed(v_ex) if c >= 2 else F(0)
    return t*t*(A+B)


def stated_pair(i, j, e, k, c, p):
    z, t = 1-2*p, 1-p
    a, b = i-c-2*j, e-c-2*k
    A0, B0 = z**j*t**a, z**k*t**b
    A1 = A0*(2*j*p/z+a*p/t)
    B1 = B0*(2*k*p/z+b*p/t)
    return t*t*(t**c*A1*B1+(c*p*t**(c-1)*A0*B0 if c >= 2 else 0))


class ProbabilityIdentityTests(unittest.TestCase):
    def test_vertex_bad_probability(self):
        for p in (F(1, 5), F(1, 4), F(7, 25)):
            for d in range(4, 10):
                for r in (0, 1):
                    for j in range((d-r)//2+1):
                        self.assertEqual(exact_h(d,p,r,j), stated_h(d,p,r,j), (d,p,r,j))

    def test_pair_repair_probability(self):
        for p in (F(1, 5), F(1, 4), F(7, 25)):
            for i in range(4, 9):
                for e in range(4, 9):
                    for j in range(i//2+1):
                        for k in range(e//2+1):
                            for c in range(1, min(i-2*j,e-2*k)+1):
                                self.assertEqual(exact_pair_success(i,j,e,k,c,p),
                                                 stated_pair(i,j,e,k,c,p),
                                                 (i,j,e,k,c,p))

    def test_complete_edge_repair_lower_bound(self):
        for p in (F(1, 5), F(1, 4), F(7, 25), F(53, 200)):
            z, t = 1-2*p, 1-p
            for d in range(4, 13):
                for m in range(0, d-1):
                    for s in range(0, 2*d-3-2*m):
                        L = 2*m+s
                        if not (2 <= L <= 2*d-4):
                            continue
                        p0 = z**m*t**s
                        odds = 2*m*p/z+s*p/t
                        p1 = p0*odds
                        self.assertGreaterEqual(p0, z**(d-2))
                        self.assertGreaterEqual(p1, z**(d-2)*2*p/t)
                        self.assertGreaterEqual(z*(p*p0+t*p1), 3*p*z**(d-1))


if __name__ == "__main__":
    unittest.main(verbosity=2)
