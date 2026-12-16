from itertools import combinations
from bisect import bisect_right


def shadows(r, k, cap):
    """Return r-coloured colex j-shadow sizes for the first m k-faces."""
    faces = []
    n = 0
    while len(faces) < cap:
        n += 1
        faces += [(*s, n) for s in combinations(range(1, n), k - 1)
                  if len({x % r for x in (*s, n)}) == k]
    faces.sort(key=lambda t: t[::-1])
    sets = {j: set() for j in range(1, k)}
    table = {j: [0] for j in sets}
    for face in faces[:cap]:
        for j in sets:
            sets[j].update(combinations(face, j))
            table[j].append(len(sets[j]))
    return table


# We exclude n <= 39. For such a graph, b < 0 gives
# c2 = 4*n - 10 - D <= 4*39 - 11 = 145, D >= 1.
NMAX = 39
C2MAX = 4 * NMAX - 11
probe = shadows(7, 7, 5000)
PMAX = bisect_right(probe[2], C2MAX) - 1
assert PMAX == 336

caps = {
    7: PMAX,
    6: 4 * PMAX - 1,
    5: NMAX - 8 + 6 * PMAX,
    4: 4 * NMAX - 21 + 4 * PMAX,
    3: 6 * NMAX - 24 + PMAX,
    2: C2MAX,
}
S = {k: shadows(7, k, caps[k]) for k in range(2, 8)}

# If c7 = p and c6 = 4*p - D < 4*p, the FFK 6-shadow bound
# forces p >= 86. The first strict-surplus value is p=86.
assert all(S[7][6][p] >= 4 * p for p in range(1, 86))
assert S[7][6][86] == 343 < 4 * 86

checked = 0
for n in range(7, NMAX + 1):
    for D in range(1, 4 * n - 10):
        c2 = 4 * n - 10 - D
        if not 0 <= c2 <= C2MAX:
            continue
        for p in range(86, PMAX + 1):
            c3 = 6 * n - 20 - 4 * D + p
            c4 = 4 * n - 15 - 6 * D + 4 * p
            c5 = n - 4 - 4 * D + 6 * p
            c6 = 4 * p - D
            c7 = p
            if min(c2, c3, c4, c5, c6, c7) < 0:
                continue
            checked += 1
            # Successive FFK shadows, always in the 7-coloured complex:
            if c6 < S[7][6][p] or c2 < S[7][2][p]:
                continue
            if c5 < S[6][5][c6]:
                continue
            if c4 < S[5][4][c5]:
                continue
            if c3 < S[4][3][c4]:
                continue
            if c2 < S[3][2][c3]:
                continue
            if n < S[2][1][c2]:
                continue
            raise AssertionError((n, D, p, c2, c3, c4, c5, c6, c7))

print(f"PASS: no FFK-feasible coefficient vector for n <= {NMAX}; checked {checked} nonnegative tuples")

# LOCAL_LINK_CHECK: in a minimal induced positive core J, each vertex link L
# is K7-free and satisfies 4*c6(L)-c5(L)>0. These small 6-colour shadows
# force c6(L)>=22 and e(L)>=49.
local = shadows(6, 6, 22)
assert all(local[5][y] >= 4 * y for y in range(1, 22))
assert local[5][22] == 87 < 4 * 22
assert local[2][22] == 49
print("LOCAL_LINK_CHECK: y>=22 and e(L)>=49")
