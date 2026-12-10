#!/usr/bin/env python3
"""A21: arbitrary-length reflected convex-anchor area inequalities.
Run through the existing vertical_tree68 driver by importing and replacing
AnchorBoxLP. Exact verification reconstructs every proposed reflected cut.
"""
from anchor68 import AnchorBoxLP, Lin
import sys


class ReflectedAnchorBoxLP(AnchorBoxLP):
    def reflected_cut(self, P, R):
        assert len(P) == len(R) >= 3
        assert self.robust_convex(P[::-1])  # exact clockwise certificate
        edges = zip(P, P[1:] + P[:1], R)
        return sum((self.cross(a, p) + self.cross(p, b) +
                    self.cross(a, b) for a, b, p in edges), Lin()) - self.A

    def add_cut(self, cut):
        k, P, R = cut
        if k != 'r':
            return super().add_cut(cut)
        P, R = tuple(P), tuple(R)
        key = k, P, R
        if key in self.seen:
            return False
        assert all(type(i) is int and 0 <= i < len(self.V) for i in P + R)
        self.row(self.reflected_cut(P, R))
        self.seen.add(key)
        self.cuts.append([k, list(P), list(R)])
        return True

    def separate_reflected(self, x):
        import numpy as np
        from scipy.spatial import ConvexHull
        X, Y, C, A = self.numerical(x)
        vv = C[:, :, None] + C[None, :, :]
        E, W = vv.max(axis=1), vv.argmax(axis=1)
        # Work in CCW order; score the reversed cut.
        F = E.T - C
        try:
            H = list(map(int, ConvexHull(np.c_[X, Y]).vertices))
        except Exception:
            return 0

        def score(P):
            return sum(F[a, b] for a, b in zip(P, P[1:] + P[:1]))

        def bad(P):
            return [(a, b, c) for a, b in zip(P, P[1:] + P[:1])
                    for c in P if c != a and c != b
                    and self.triangle_range(a, b, c)[0] <= 0]

        proposals = {}
        for rule in range(5):
            P = H[:]
            while len(P) >= 3:
                B = bad(P)
                if not B:
                    # Insert any robustly valid vertex that improves the
                    # reflected inequality (not necessarily the CCW score).
                    for _ in range(5):
                        best = (score(P), None)
                        for i, (a, b) in enumerate(zip(P, P[1:] + P[:1])):
                            for v in H:
                                if v in P:
                                    continue
                                s = score(P) + F[a, v] + F[v, b] - F[a, b]
                                if s <= best[0] + 1e-10:
                                    continue
                                Q = P[:i + 1] + [v] + P[i + 1:]
                                if self.robust_convex(tuple(Q)):
                                    best = (s, Q)
                        if best[1] is None:
                            break
                        P = best[1]
                    rev = P[::-1]
                    j = rev.index(min(rev))
                    Q = tuple(rev[j:] + rev[:j])
                    R = tuple(int(W[a, b]) for a, b in
                              zip(Q, Q[1:] + Q[:1]))
                    key = ('r', Q, R)
                    gap = score(P) - A
                    if gap > 1e-8 and key not in self.seen:
                        proposals[key] = gap
                    break
                counts = {v: sum(v in t for t in B) for v in P}
                possible = [v for v in P if counts[v]]

                def cost(v):
                    i = P.index(v)
                    a, b = P[i - 1], P[(i + 1) % len(P)]
                    loss = F[a, v] + F[v, b] - F[a, b]
                    n = counts[v]
                    return (loss / n, -n + loss, loss,
                            loss / (n*n), loss / (n**.5))[rule]
                P.remove(min(possible, key=cost))
        return sum(self.add_cut(key) for key, _ in
                   sorted(proposals.items(), key=lambda item: -item[1]))

    def separate(self, x, triangle=True, paths=True, nadd=12):
        if triangle:
            r = self.separate_reflected(x)
            a = self.separate_anchor(x)
            if r or a:
                return r + a
        # The inherited implementation retains the full A68 fallback.
        return super().separate(x, triangle, paths, nadd)


def main():
    import vertical_tree68
    vertical_tree68.AnchorBoxLP = ReflectedAnchorBoxLP
    vertical_tree68.main()


if __name__ == '__main__':
    main()
