#!/usr/bin/env python3
"""Exact finite regressions for root-containing B-B witnesses in C_t."""
import unittest

MASKS = ((1, 0), (0, 1), (1, 1))


def plane_changed_masks(delta):
    x, y = delta
    return sum((a * x + b * y) % 2 for a, b in MASKS)


def tight_endpoint_may_be_column(profile_size, q, m):
    return m - profile_size >= q


class RootToggleProfileTests(unittest.TestCase):
    def test_binary_plane_distance(self):
        self.assertEqual(plane_changed_masks((0, 0)), 0)
        for delta in ((1, 0), (0, 1), (1, 1)):
            self.assertEqual(plane_changed_masks(delta), 2)

    def test_distinct_rows_share_at_most_q_minus_two_root_columns(self):
        for t in range(2, 101):
            q, plane_count = 6 * t, 2 * t
            for active_planes in range(1, plane_count + 1):
                distance = 2 * active_planes
                common_root_columns = q - distance
                self.assertLessEqual(common_root_columns, q - 2)
                self.assertGreaterEqual(common_root_columns, q - 4 * t)

    def test_profile_cap_and_column_threshold(self):
        for t in range(2, 101):
            q, m = 6 * t, 12 * t - 2
            for profile_size in range(m + 1):
                self.assertEqual(m - profile_size >= q, profile_size <= q - 2)
            self.assertEqual(m - (q - 2), q)
            self.assertEqual(m - (q - 1), q - 1)

    def test_tight_endpoint_role_table(self):
        for t in range(2, 101):
            q, m = 6 * t, 12 * t - 2
            # Added B-B edge: endpoints are opposite shores. A tight
            # endpoint cannot be the column endpoint.
            self.assertFalse(m - (q - 1) >= q)
            # Deleted B-B edge: if the endpoints are opposite shores,
            # the same column restriction applies; if same-shore, a
            # tight endpoint can only be on the row shore when the other
            # endpoint is also a column-side candidate.
            self.assertLess(m - (q - 1), q)


if __name__ == "__main__":
    unittest.main(verbosity=2)
