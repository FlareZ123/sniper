"""Finite diagnostics for the analytic marked-exchange ladder theorem."""
from itertools import combinations
from math import gcd


def unit(a, b, s):
    p = 1
    if s < b - 1:
        k, u = divmod(b - 1 - s, a)
        p = 2 * k + 1 + min(u, 2)
    return (gcd(a + 1, b) == gcd(b + 1, a) == 1
            and s >= a - 1 + b // (a + 1) and s >= p)


def bad_pair(s, h, m, H):
    L, q = h + 1, m - 1
    for x, y in combinations(range(L), 2):
        X, Y = (s + q - x) % L, (s + q - y) % L
        K = (s + q - x) // L + (s + q - y) // L - q
        l, r = -int(max(x, y) >= H), -int(max(X, Y) >= H)
        d1 = q - (q + L - 1 - x) // L - (q + L - 1 - y) // L
        d2 = q - (q + L - 1 - X) // L - (q + L - 1 - Y) // L
        if K <= l + r and d1 >= -l and d2 >= -r:
            return x, y, max(K - r, -d1)
    return None


def near_mark(a, b, s):
    assert 2 <= a < b and a <= s <= 2 * a - 2 and b <= a * s
    h, e = divmod(b, a)
    if e > a - e:
        h += 1
        e -= a
    g = s - a
    assert 0 < abs(e) <= g + 1
    m, r = divmod(a - g - 1, abs(e))
    H = h if e > 0 else h - 1
    return all(bad_pair(s, h, u, H) is None for u in {m, m + bool(r)} if u)


class DSU:
    def __init__(self, n):
        self.p = list(range(n))
        self.size = [1] * n
        self.parity = [0] * n
        self.odd = [False] * n

    def find(self, i):
        if self.p[i] == i:
            return i, 0
        r, p = self.find(self.p[i])
        self.parity[i] ^= p
        self.p[i] = r
        return r, self.parity[i]

    def union(self, i, j):
        r, p = self.find(i)
        t, q = self.find(j)
        if r == t:
            self.odd[r] |= (p ^ q) != 1
            return
        if self.size[r] < self.size[t]:
            r, t = t, r
        self.p[t] = r
        self.parity[t] = p ^ q ^ 1
        self.size[r] += self.size[t]
        self.odd[r] |= self.odd[t]


def literal(a, b, s):
    n = (a + b + 1) * s + 1
    d = DSU(n)
    for i in range(s + 1):
        for j in range(s + 1):
            for k in range(j, s + 1):
                d.union(i + a * j + b * k, i + b * j + a * k)
    return all(d.odd[d.find(x)[0]] for x in range(n))


def run(A=18):
    cnt = pos = neg = 0
    for a in range(2, A + 1):
        for b in range(a + 1, (a + 1) * (a - 1)):
            e = min(b % a, a - b % a)
            if not e:
                continue
            for s in range(a, 2 * a - 1):
                if not unit(a, b, s) or e > s - a + 1:
                    continue
                z = near_mark(a, b, s)
                assert z == literal(a, b, s), (a, b, s, z)
                cnt += 1
                pos += z
                neg += not z
    print('near-multiple literal agreement:', cnt, 'align:', pos, 'fail:', neg)


if __name__ == '__main__':
    run()
