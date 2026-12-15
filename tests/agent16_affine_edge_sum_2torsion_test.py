"""Sanity checks for the affine edge-sum 2-torsion obstruction."""
import random
import unittest

def source_first_coordinate_sum(q, labels):
    total = 0
    for t in range(q):
        for x in range(q):
            for y in range(x + 1, q):
                total ^= labels[t][x] ^ labels[t][y]
    return total

def target_first_coordinate_sum(q):
    # G = C2 x A, where |A| = q^2(q-1)/4 is odd.
    m = q * q * (q - 1) // 4
    assert m % 2 == 1
    return m % 2

class AffineEdgeSumObstructionTests(unittest.TestCase):
    def test_source_sum_vanishes_for_arbitrary_labels(self):
        rng = random.Random(20261215)
        for q in (5, 13, 29, 37):
            labels = [[rng.randrange(2) for _ in range(q)] for _ in range(q)]
            self.assertEqual(source_first_coordinate_sum(q, labels), 0)

    def test_target_sum_is_nonzero_in_excluded_class(self):
        for q in (5, 13, 29, 37, 53, 61):
            self.assertEqual(q % 8, 5)
            self.assertEqual(target_first_coordinate_sum(q), 1)

    def test_order_nine_is_not_excluded(self):
        q = 9
        self.assertEqual(q % 8, 1)
        self.assertEqual((q * q * (q - 1) // 4) % 2, 0)

if __name__ == "__main__":
    unittest.main()
