"""Push-CI regression suite for the complete long-cycle interlacing certificate."""
import unittest

import full_cert23


class CompleteClassificationCertificate(unittest.TestCase):
    def test_shifted_starting_constants(self):
        full_cert23.starting_constants()

    def test_uniform_large_cutoff_tail(self):
        b0, b1 = full_cert23.large_cutoff()
        self.assertLessEqual(b0, full_cert23.F(1, 4))
        self.assertLess(b1, 1)

    def test_all_small_cutoff_tails_and_direct_pairs(self):
        total_pairs = 0
        for k in range(3, full_cert23.K):
            pairs, b0, b1 = full_cert23.small_cutoff(k)
            self.assertEqual(pairs, 50)
            self.assertLessEqual(b0, full_cert23.F(1, 4))
            self.assertLess(b1, 1)
            total_pairs += pairs
        self.assertEqual(total_pairs, 34 * 50)

    def test_finite_sturm_classification(self):
        full_cert23.finite_sturm()


if __name__ == "__main__":
    unittest.main()
