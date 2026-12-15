import itertools
import unittest


def vertices(q, n):
    return list(itertools.product(range(q), repeat=n))


def adjacent(x, y):
    return sum(a != b for a, b in zip(x, y)) == 1


def independent(A):
    return all(not adjacent(x, y) for x, y in itertools.combinations(A, 2))


def maximum_independent_sets(q, n):
    V = vertices(q, n)
    size = q ** (n - 1)
    return [list(C) for C in itertools.combinations(V, size) if independent(C)]


def min_external_degree(A, V):
    return min(sum(adjacent(x, a) for a in A) for x in V if x not in A)


def binom2(k):
    return k * (k - 1) // 2


class HammingTradeTests(unittest.TestCase):
    def test_one_hole_extension_q3_n2(self):
        q, n = 3, 2
        V = vertices(q, n)
        size = q ** (n - 1) - 1
        checked = 0
        for A in itertools.combinations(V, size):
            if not independent(A):
                continue
            checked += 1
            witnesses = [
                x for x in V
                if x not in A and all(not adjacent(x, a) for a in A)
            ]
            self.assertTrue(witnesses)
            self.assertTrue(independent(tuple(A) + (witnesses[0],)))
        self.assertEqual(checked, 18)

    def test_one_hole_extension_q2_n3(self):
        q, n = 2, 3
        V = vertices(q, n)
        size = q ** (n - 1) - 1
        for A in itertools.combinations(V, size):
            if independent(A):
                self.assertTrue(any(
                    x not in A and all(not adjacent(x, a) for a in A)
                    for x in V
                ))

    def test_quadratic_trade_bound_all_q3_n2_instances(self):
        q, n = 3, 2
        V = vertices(q, n)
        M = q ** (n - 1)
        codes = maximum_independent_sets(q, n)
        self.assertEqual(len(codes), 6)
        for A in itertools.combinations(V, M - 1):
            mu = min_external_degree(A, V)
            if mu < 2:
                continue
            for C in codes:
                t = len(set(C) - set(A))
                self.assertEqual(len(set(A) - set(C)), t - 1)
                self.assertLessEqual(t * binom2(mu), 2 * binom2(t - 1))
                self.assertGreaterEqual(t - 1, binom2(mu) + 2)

    def test_quadratic_trade_bound_all_q2_n3_instances(self):
        q, n = 2, 3
        V = vertices(q, n)
        M = q ** (n - 1)
        codes = maximum_independent_sets(q, n)
        for A in itertools.combinations(V, M - 1):
            mu = min_external_degree(A, V)
            if mu < 2:
                continue
            for C in codes:
                t = len(set(C) - set(A))
                self.assertEqual(len(set(A) - set(C)), t - 1)
                self.assertGreaterEqual(t - 1, binom2(mu))


    def test_trade_bound_nontrivial_q3_n4_example(self):
        q, n = 3, 4
        V = vertices(q, n)
        A_codes = {
            1, 4, 7, 10, 12, 20, 24, 26, 29, 30, 34, 39, 43,
            44, 45, 50, 52, 54, 59, 60, 64, 68, 69, 75, 76, 80,
        }
        A = {V[i] for i in A_codes}
        mu = min_external_degree(A, V)
        self.assertEqual(len(A), q ** (n - 1) - 1)
        self.assertEqual(mu, 2)
        for coeffs in itertools.product((1, 2), repeat=n):
            C = {
                x for x in V
                if sum(a * b for a, b in zip(coeffs, x)) % 3 == 0
            }
            t = len(C - A)
            self.assertEqual(len(A - C), t - 1)
            self.assertLessEqual(t * binom2(mu), 2 * binom2(t - 1))
            self.assertGreaterEqual(t - 1, binom2(mu) + 2)


if __name__ == "__main__":
    unittest.main()
