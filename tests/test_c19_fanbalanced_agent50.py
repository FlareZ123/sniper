"""Exact regression for the C(19,4) fan-balanced pair and its 175-step bridge.

The assertions certify two triangulations, their one-flip bridge, and the
Hall-tight common-fan interval. They do not assert the global diameter.
"""
import contextlib
import io
import json
import runpy
import unittest
from pathlib import Path


def conflict(a, b):
    return (
        a[0] < b[0] < a[1] < b[1] < a[2] < b[2]
        or b[0] < a[0] < b[1] < a[1] < b[2] < a[2]
    )


def fan_interval_certificate(T, U, apex, n):
    fan = set()
    for a in range(n):
        for b in range(a + 1, n):
            for c in range(b + 1, n):
                face = (a, b, c)
                if apex in face and b - a >= 2 and c - b >= 2 and n + a - c >= 2:
                    fan.add(face)
    left = sorted(T - fan)
    right = sorted(fan - T)
    if len(left) != len(right):
        raise AssertionError("fan exchange sides have unequal cardinality")
    adjacency = [
        [j for j, y in enumerate(right) if conflict(x, y)]
        for x in left
    ]
    match_right = [-1] * len(right)

    def augment(i, seen):
        for j in adjacency[i]:
            if j in seen:
                continue
            seen.add(j)
            if match_right[j] < 0 or augment(match_right[j], seen):
                match_right[j] = i
                return True
        return False

    for i in range(len(left)):
        if not augment(i, set()):
            raise AssertionError("no perfect fan-conflict matching")
    match_left = [-1] * len(left)
    for j, i in enumerate(match_right):
        match_left[i] = j

    # A second perfect matching exists exactly when the alternating
    # dependency digraph has a directed cycle.
    alternating = [
        [match_right[j] for j in adjacency[i] if j != match_left[i]]
        for i in range(len(left))
    ]
    color = [0] * len(left)

    def acyclic_visit(i):
        if color[i] == 1:
            return False
        if color[i] == 2:
            return True
        color[i] = 1
        if not all(acyclic_visit(j) for j in alternating[i]):
            return False
        color[i] = 2
        return True

    if not all(acyclic_visit(i) for i in range(len(left))):
        raise AssertionError("fan-conflict matching is not unique")

    common = (T & U) - fan
    left_index = {face: i for i, face in enumerate(left)}
    remaining = {left_index[face] for face in common}
    changed = True
    while changed:
        changed = False
        for i in tuple(remaining):
            # Remove a common face as soon as one of its fan-conflict
            # dependencies is matched to a nonremaining face.
            if any(match_right[j] not in remaining for j in adjacency[i]):
                remaining.remove(i)
                changed = True
    r_star = {left[i] for i in remaining}
    matched = {left[i]: right[match_left[i]] for i in range(len(left))}
    common_neighbors = {
        face: {right[j] for j in adjacency[left_index[face]]}
        for face in common
    }
    return len(left), len(right), common, r_star, common_neighbors, matched


class C19FanBalancedTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        checker = Path(__file__).resolve().parents[1] / "problems" / "cyclic-c10-4-flip-diameter" / "sims" / "verify_c19_fanbalanced_agent50.py"
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            cls.data = runpy.run_path(str(checker), run_name="__main__")
        cls.result = json.loads(output.getvalue())
        cls.T = cls.data["left"]
        cls.U = cls.data["right"]

    def test_exact_pair_and_fan_obstruction(self):
        r = self.result
        self.assertEqual(r["triangulations"], 2)
        self.assertEqual(r["faces_per_triangulation"], 105)
        self.assertEqual(r["shared_faces"], 0)
        self.assertEqual(r["incidence_sum"], 630)
        self.assertEqual(r["maximum_incidence"], 34)
        self.assertEqual(r["best_fan_route_length"], 176)
        self.assertEqual(r["flip_distance"], "unknown")
        self.assertGreaterEqual(sum(x == 34 for x in r["combined_incidence"]), 3)

    def test_one_flip_bridge_and_tight_common_fan_interval(self):
        a = (5, 7, 9)
        b = (6, 8, 11)
        self.assertIn(a, self.T)
        self.assertIn(b, self.U)
        self.assertEqual([x for x in self.U if conflict(a, x)], [b])
        self.assertEqual([x for x in self.T if conflict(a, x)], [])
        # Exhaust every possible one-face replacement by a face of T:
        # this is the unique bridge that makes the endpoint sets overlap.
        bridge_candidates = []
        for candidate in self.T:
            blockers = [x for x in self.U if conflict(candidate, x)]
            if len(blockers) != 1:
                continue
            trial = (self.U - {blockers[0]}) | {candidate}
            trial_list = list(trial)
            if len(trial) == 105 and all(
                not conflict(x, y)
                for i, x in enumerate(trial_list)
                for y in trial_list[i + 1:]
            ):
                bridge_candidates.append((candidate, blockers[0]))
        self.assertEqual(bridge_candidates, [(a, b)])

        U1 = (self.U - {b}) | {a}
        self.assertEqual(len(U1), 105)
        self.assertTrue(all(
            not conflict(x, y)
            for i, x in enumerate(U1)
            for y in list(U1)[i + 1:]
        ))
        self.assertEqual(self.T & U1, {a})

        left, right, common, r_star, common_neighbors, matched = fan_interval_certificate(self.T, U1, 4, 19)
        self.assertEqual((left, right), (91, 91))
        self.assertEqual(common, {a})
        self.assertEqual(common_neighbors, {a: {(4, 6, 8)}})
        self.assertEqual(matched[a], (4, 6, 8))
        self.assertEqual(r_star, {a})
        t4 = sum(4 in face for face in self.T)
        u4 = sum(4 in face for face in U1)
        self.assertEqual((t4, u4), (14, 20))
        fan_route = 2 * 105 - t4 - u4 - 2 * len(r_star)
        self.assertEqual(fan_route, 174)
        self.assertEqual(fan_route + 1, 175)

    def test_all_disjoint_one_flip_neighbors_at_fan_bound_176(self):
        n = 19
        faces = [
            (i, j, k)
            for i in range(n)
            for j in range(i + 1, n)
            for k in range(j + 1, n)
            if j - i >= 2 and k - j >= 2 and n + i - k >= 2
        ]
        neighbors = []
        for added in faces:
            if added in self.U:
                continue
            blockers = [face for face in self.U if conflict(added, face)]
            if len(blockers) != 1:
                continue
            trial = (self.U - {blockers[0]}) | {added}
            trial_list = list(trial)
            if len(trial) != 105 or any(
                conflict(x, y)
                for i, x in enumerate(trial_list)
                for y in trial_list[i + 1:]
            ):
                continue
            if self.T & trial:
                continue
            incidence = [
                sum(v in face for face in self.T)
                + sum(v in face for face in trial)
                for v in range(n)
            ]
            if max(incidence) == 34:
                neighbors.append((added, blockers[0], trial, incidence))

        expected = {
            ((0, 3, 5), (2, 4, 18)),
            ((1, 5, 18), (0, 2, 6)),
            ((1, 9, 14), (2, 10, 15)),
            ((2, 8, 15), (3, 9, 16)),
        }
        self.assertEqual(len(neighbors), 36)
        hard = [(a, b, trial, incidence) for a, b, trial, incidence in neighbors if max(incidence) == 34]
        self.assertEqual({(a, b) for a, b, _, _ in hard}, expected)
        self.assertEqual(len(hard), 4)
        self.assertTrue(all(max(incidence) >= 35 for _, _, _, incidence in neighbors if max(incidence) != 34))

        bridge_a = (5, 7, 9)
        bridge_b = (6, 8, 11)
        U1 = (self.U - {bridge_b}) | {bridge_a}
        for _, _, trial, incidence in hard:
            self.assertEqual([x for x in trial if conflict(bridge_a, x)], [bridge_b])
            self.assertEqual((trial - {bridge_b}) | {bridge_a}, U1)
            eligible = [
                v for v, total in enumerate(incidence)
                if total == 34 and v not in bridge_a and v not in bridge_b
            ]
            self.assertTrue(eligible)
            certified = False
            for v in eligible:
                left, right, common, r_star, _, _ = fan_interval_certificate(
                    self.T, U1, v, n
                )
                if bridge_a in r_star:
                    self.assertEqual((left, right), (105 - sum(v in f for f in self.T),
                                                       105 - sum(v in f for f in self.T)))
                    certified = True
                    break
            self.assertTrue(certified)


if __name__ == "__main__":
    unittest.main()
