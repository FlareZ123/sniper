"""Small exhaustive oracle checks for the shared exact cover engine."""
from functools import lru_cache
import random
import unittest
from exact_cover_bitset import ExactCover


def oracle(n, masks):
    @lru_cache(None)
    def visit(residual):
        if not residual:
            return 0
        pivot = residual & -residual
        return min((1 + visit(residual ^ m) for m in masks
                    if m & pivot and m & residual == m), default=n+1)
    return visit((1 << n)-1)


class ExactCoverTests(unittest.TestCase):
    def test_seeded_small_universes(self):
        rng = random.Random(73196)
        for n in range(9):
            for _ in range(48):
                masks = [m for m in range(1,1 << n) if rng.random() < 0.19]
                if masks and rng.randrange(2):
                    masks += masks[:3]  # duplicate boxes are harmless
                optimum = oracle(n, masks)
                signs = [rng.randrange(256) for _ in range(n)]
                for signatures in (None, signs):
                    engine = ExactCover(n, masks, signatures)
                    # Nonmonotone repeated budgets exercise the failure cache.
                    for k in [n,0,*range(n+1),n]:
                        witness = engine.solve(k)
                        self.assertEqual(witness is not None, optimum <= k)
                        if witness is not None:
                            self.assertLessEqual(len(witness), k)
                            seen = 0
                            for i in witness:
                                self.assertFalse(seen & masks[i])
                                seen |= masks[i]
                            self.assertEqual(seen, (1 << n)-1)

    def test_uncovered_point_and_empty_universe(self):
        self.assertIsNone(ExactCover(3, [1,2], [4,8,0]).solve(3))
        self.assertEqual(ExactCover(0, []).solve(0), [])

    def test_bad_inputs(self):
        for args in [(-1,[]), (2,[0]), (2,[4]), (2,[-1]), (2,[1],[0]), (2,[1],[0,-1])]:
            with self.assertRaises(ValueError):
                ExactCover(*args)
        with self.assertRaises(ValueError):
            ExactCover(1,[1]).solve(-1)


if __name__ == '__main__':
    unittest.main()
