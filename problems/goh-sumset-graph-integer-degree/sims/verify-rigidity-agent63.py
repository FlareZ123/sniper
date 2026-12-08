"""Independent bounded census for the Goh integer rigidity statements.

Enumerates every two-colour partition of every finite subset A of [0,L]
with both endpoints present, for 1 <= L <= 10. It checks the saturated-hole
rigidity alternatives, the r=1 hole bound, the strictly-subcritical equality
form, and the low-/high-degree equality forms. This is a regression only;
it is not used as a premise in the analytic proof.
"""
from math import gcd
from functools import reduce

checked = {"saturated_hole": 0, "strict_subcritical": 0,
           "low_degree": 0, "high_degree": 0, "r1_bound": 0}
for L in range(1, 11):
    for mask in range(1 << (L - 1)):
        A = (0,) + tuple(i for i in range(1, L) if (mask >> (i - 1)) & 1) + (L,)
        for bmask in range(1, (1 << len(A)) - 1):
            B = tuple(x for i, x in enumerate(A) if (bmask >> i) & 1)
            C = tuple(x for i, x in enumerate(A) if not ((bmask >> i) & 1))
            m, n = len(B), len(C)
            S = {a + b for a in A for b in B}
            degrees = {
                x: sum(x != y and x + y not in S for y in C)
                for x in C
            }
            d = min(degrees.values())
            h = L + 1 - len(A)
            r = min(abs(x - y) for x in B for y in C)

            if h >= 1 and d == h + 1:
                if r == 1:
                    assert m <= h + 1, (L, A, B, C, m, n, h, d, r)
                    checked["r1_bound"] += 1
                if m >= h + 2 or (m >= 2 and r >= 2):
                    left = (B == tuple(range(m)) and
                            C == tuple(range(m + h, m + h + n)))
                    right = (B == tuple(range(L - m + 1, L + 1)) and
                             C == tuple(range(n)))
                    assert left or right, (L, A, B, C, m, n, h, d, r)
                    checked["saturated_hole"] += 1

            F = 2 * m + n - 1 + min(m - 1, max(0, d - 1))
            if 2 <= d < m and d < n and len(S) == F:
                g = reduce(gcd, (x - A[0] for x in A))
                B0 = tuple((x - A[0]) // g for x in B)
                C0 = tuple((x - A[0]) // g for x in C)
                L0 = (A[-1] - A[0]) // g
                left = (B0 == tuple(range(m)) and
                        C0 == tuple(range(m + d - 1, m + d + n - 1)))
                right = (B0 == tuple(range(L0 - m + 1, L0 + 1)) and
                         C0 == tuple(range(n)))
                assert left or right, (L, A, B, C, m, n, d, F, g)
                checked["strict_subcritical"] += 1

            if m >= 2 and d <= 1 and len(S) == 2 * m + n - 1:
                g = reduce(gcd, (x - A[0] for x in A))
                A0 = tuple((x - A[0]) // g for x in A)
                B0 = tuple((x - A[0]) // g for x in B)
                assert A0 == tuple(range(len(A0))), (L, A, B, C, d, "A not AP")
                assert B0 == tuple(range(B0[0], B0[0] + m)), (L, A, B, C, d, "B not a block")
                checked["low_degree"] += 1

            if m >= 2 and d > 2 * m - 2 and len(S) == 3 * m + n - 2:
                g = reduce(gcd, (x - A[0] for x in A))
                B0 = tuple((x - A[0]) // g for x in B)
                C0 = tuple((x - A[0]) // g for x in C)

                def is_progression(X):
                    return len(X) <= 1 or len({X[i + 1] - X[i]
                                              for i in range(len(X) - 1)}) == 1

                assert is_progression(B0) and is_progression(C0), (L, A, B, C, d)
                BB = {x + y for x in B0 for y in B0}
                BC = {x + y for x in B0 for y in C0}
                assert not (BB & BC), (L, A, B, C, d, "component sums overlap")
                checked["high_degree"] += 1

print(checked)
