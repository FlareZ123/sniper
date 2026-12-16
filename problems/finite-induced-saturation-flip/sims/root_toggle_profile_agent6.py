#!/usr/bin/env python3
"""Exact finite regressions for root-containing B-B witnesses in C_t."""
import unittest

MASKS = ((1, 0), (0, 1), (1, 1))


def plane_changed_masks(delta):
    x, y = delta
    return sum((a * x + b * y) % 2 for a, b in MASKS)


def tight_endpoint_may_be_column(profile_size, q, m):
    return m - profile_size >= q


def admissible_add_profile_roles(profile_u, profile_v, q, t):
    candidates = (("row", "column"), ("column", "row"))
    return tuple(
        (u_role, v_role) for u_role, v_role in candidates
        if (profile_u >= 2 * t if u_role == "row" else profile_u <= q - 2)
        and (profile_v >= 2 * t if v_role == "row" else profile_v <= q - 2)
    )
def admissible_roles(toggle, tight_u, tight_v):
    """Role pairs forced by the toggled adjacency and the profile lemma."""
    if toggle == "add":
        candidates = (("row", "column"), ("column", "row"))
    elif toggle == "delete":
        candidates = (("row", "row"), ("row", "column"),
                      ("column", "row"), ("column", "column"))
    else:
        raise ValueError(toggle)
    return tuple((u, v) for u, v in candidates
                 if (not tight_u or u == "row")
                 and (not tight_v or v == "row"))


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

    def test_tight_row_q_minus_two_column_intersection(self):
        # If |P_u|=q-1 and |P_v|=q-2, then the forced root-neighbor
        # set is S minus P_v. The distinct-row distance bound requires
        # |P_u minus P_v| <= q-2, equivalently P_u intersect P_v != empty.
        for t in range(2, 101):
            q, m = 6 * t, 12 * t - 2
            for intersection in range(q - 1 + q - 2 - m, q - 1 + 1):
                outside = (q - 1) - intersection
                self.assertEqual(outside <= q - 2, intersection >= 1)
                if intersection == 0:
                    self.assertEqual(outside, q - 1)
                if intersection >= 1:
                    self.assertLessEqual(outside, q - 2)

    def test_quantitative_profile_overlap_by_active_planes(self):
        for t in range(2, 101):
            q, plane_count = 6 * t, 2 * t
            for profile_size in range(q - 1):
                for active_planes in range(1, plane_count + 1):
                    raw_bound = profile_size + 2 * active_planes - q + 1
                    forced_overlap = max(0, raw_bound)
                    spare_slots = q - 2 - profile_size
                    self.assertLessEqual(forced_overlap, profile_size)
                    if raw_bound > 0:
                        self.assertEqual(forced_overlap + spare_slots,
                                         2 * active_planes - 1)
                    else:
                        self.assertGreaterEqual(spare_slots,
                                                2 * active_planes - 1)
                    if profile_size == q - 2:
                        self.assertEqual(forced_overlap,
                                         2 * active_planes - 1)

    def test_exact_row_column_profile_overlap(self):
        for t in range(2, 11):
            q, plane_count = 6 * t, 2 * t
            for active_planes in range(1, plane_count + 1):
                for row_profile in range(q - 2 * active_planes, q):
                    for column_profile in range(q - 1):
                        raw = (row_profile + column_profile
                               + 2 * active_planes - 2 * q + 2)
                        forced = max(0, raw)
                        self.assertLessEqual(forced,
                                             min(row_profile, column_profile))
                        if column_profile == q - 2:
                            self.assertEqual(forced,
                                             row_profile - q + 2 * active_planes)
        # Scale the boundary and extreme-profile cases through t=100.
        for t in range(11, 101):
            q, plane_count = 6 * t, 2 * t
            for active_planes in range(1, plane_count + 1):
                for row_profile in {q - 2 * active_planes, q - 2 * active_planes + 1, q - 1}:
                    for column_profile in {0, q // 2, q - 3, q - 2}:
                        raw = (row_profile + column_profile
                               + 2 * active_planes - 2 * q + 2)
                        forced = max(0, raw)
                        self.assertLessEqual(forced,
                                             min(row_profile, column_profile))
                        if column_profile == q - 2:
                            self.assertEqual(forced,
                                             row_profile - q + 2 * active_planes)

    def test_punctured_subset_row_distance_count(self):
        for t in range(2, 101):
            q, plane_count = 6 * t, 2 * t
            for active_planes in range(plane_count + 1):
                common_in_full_root_neighborhood = q - 2 * active_planes
                common_after_omitting_one_column = common_in_full_root_neighborhood - 1
                self.assertGreaterEqual(common_in_full_root_neighborhood, 2 * t)
                self.assertGreaterEqual(common_after_omitting_one_column, 2 * t - 1)
            # At maximal row distance, the punctured count can be 2t-1;
            # it must not be incorrectly promoted to a 2t bound.
            self.assertEqual(q - 2 * plane_count - 1, 2 * t - 1)

    def test_low_profile_row_exclusion(self):
        for t in range(2, 101):
            q, plane_count = 6 * t, 2 * t
            minimum_row_profile = q - 2 * plane_count
            self.assertEqual(minimum_row_profile, 2 * t)
            for active_planes in range(1, plane_count + 1):
                self.assertGreaterEqual(q - 2 * active_planes, 2 * t)
            # Added B-B edges require opposite shores. If both endpoint
            # profiles are below 2t, neither can occupy the row shore.
            for profile_u in range(2 * t):
                for profile_v in range(2 * t):
                    self.assertLess(profile_u, minimum_row_profile)
                    self.assertLess(profile_v, minimum_row_profile)

    def test_low_pair_common_neighbor_threshold(self):
        for t in range(2, 101):
            n, q = 16 ** t, 6 * t
            threshold = n // 4 - (2 * q - 2)
            self.assertGreater(threshold, 0)
            for s in (0, 2 * q - 2):
                common_b = n // 4 - s
                self.assertGreaterEqual(common_b, threshold)

    def test_low_pair_common_row_profile_spectrum(self):
        from math import comb
        for t in range(2, 101):
            n_distinct = 2 * t - 2
            n_same = 2 * t - 1
            distinct_counts = [
                4 * comb(n_distinct, a) * 3 ** (n_distinct - a)
                for a in range(n_distinct + 1)
            ]
            same_counts = [
                comb(n_same, a) * 3 ** (n_same - a)
                for a in range(n_same + 1)
            ]
            self.assertEqual(sum(distinct_counts), 4 ** (2 * t - 1))
            self.assertEqual(sum(same_counts), 4 ** (2 * t - 1))
            for a, count in enumerate(distinct_counts):
                self.assertGreater(count, 0)
                self.assertEqual(2 * t + 2 * a, 6 * t - 2 * (2 * t - a))
            for a, count in enumerate(same_counts):
                self.assertGreater(count, 0)
                self.assertEqual(2 * t + 2 * a, 6 * t - 2 * (2 * t - a))

    def test_low_pair_profile_spectrum_exhaustive_small_t(self):
        from itertools import product
        from math import comb
        for t in range(2, 5):
            planes = 2 * t
            for same_plane in (True, False):
                free_count = planes - (1 if same_plane else 2)
                observed = [0] * (free_count + 1)
                for states in product(range(4), repeat=planes):
                    # state bits encode (x,y) in F_2^2.
                    if same_plane:
                        if states[0] != 3:  # x=1 and y=1
                            continue
                        free_states = states[1:]
                    else:
                        if (states[0] & 1) != 1 or (states[1] & 1) != 1:
                            continue
                        free_states = states[2:]
                    inactive = sum(state == 0 for state in free_states)
                    observed[inactive] += 1
                if same_plane:
                    expected = [
                        comb(free_count, a) * 3 ** (free_count - a)
                        for a in range(free_count + 1)
                    ]
                else:
                    expected = [
                        4 * comb(free_count, a) * 3 ** (free_count - a)
                        for a in range(free_count + 1)
                    ]
                self.assertEqual(observed, expected)
                self.assertEqual(sum(observed), 4 ** (2 * t - 1))

    def test_profile_threshold_addition_role_table(self):
        for t in range(2, 101):
            q = 6 * t
            for profile_u in range(q):
                for profile_v in range(q):
                    roles = admissible_add_profile_roles(profile_u, profile_v, q, t)
                    if profile_u < 2 * t and profile_v < 2 * t:
                        self.assertEqual(roles, ())
                    if profile_u < 2 * t <= profile_v <= q - 2:
                        self.assertEqual(roles, (("column", "row"),))
                    if profile_v < 2 * t <= profile_u <= q - 2:
                        self.assertEqual(roles, (("row", "column"),))
                    if profile_u == q - 1 and profile_v == q - 1:
                        self.assertEqual(roles, ())

    def test_tight_endpoint_role_table(self):
        for t in range(2, 101):
            q, m = 6 * t, 12 * t - 2
            self.assertFalse(tight_endpoint_may_be_column(q - 1, q, m))
            self.assertTrue(tight_endpoint_may_be_column(q - 2, q, m))
            # Added edges force opposite shores. A tight endpoint must
            # be the row endpoint, so two tight endpoints are impossible.
            self.assertEqual(admissible_roles("add", True, True), ())
            self.assertEqual(admissible_roles("add", True, False),
                             (("row", "column"),))
            self.assertEqual(admissible_roles("add", False, True),
                             (("column", "row"),))
            # Deleted edges leave a nonedge. If both endpoints are tight,
            # only the row-row placement can contain x.
            self.assertEqual(admissible_roles("delete", True, True),
                             (("row", "row"),))
            self.assertEqual(admissible_roles("delete", True, False),
                             (("row", "row"), ("row", "column")))
            self.assertEqual(admissible_roles("delete", False, True),
                             (("row", "row"), ("column", "row")))


if __name__ == "__main__":
    unittest.main(verbosity=2)
