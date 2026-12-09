"""Exact necessary-color test for the two-zero model-II half-size branch."""
from math import gcd
import sys
POLYS = {3:0xb, 4:0x13, 5:0x25, 6:0x43, 7:0x83, 8:0x11d,
         9:0x211, 10:0x409, 11:0x805, 12:0x1053}
def check(h):
    q = 1 << h
    n = q - 1
    poly = POLYS[h]
    ex = [1]
    def step(x):
        x <<= 1
        return x ^ poly if x & q else x
    for _ in range(1, n):
        ex.append(step(ex[-1]))
    assert set(ex) == set(range(1, q)) and step(ex[-1]) == 1
    lg = [None] * q
    for i, x in enumerate(ex):
        lg[x] = i
    def inv(x):
        return ex[-lg[x] % n]
    seen = set()
    num = 0
    survivors = []
    for e in range(1, n):
        if gcd(e, n) != 1 or e in seen:
            continue
        seen.update((e * sgn * pow(2, j, n)) % n
                    for j in range(h) for sgn in (1, -1))
        num += 1
        S = {0, 1}
        for j in range(1, q // 4):
            t = inv(1 ^ ex[(2 * e * j) % n])
            S.update((t, t ^ 1))
        assert len(S) == q // 2
        prefix = sorted(S)[:40]
        anti = [r for r in range(q) if r not in S
                and all((t ^ r) not in S for t in prefix)
                and all((t ^ r) not in S for t in S)]
        if anti:
            survivors.append((e, anti))
    assert seen == {e for e in range(1, n) if gcd(e, n) == 1}
    print(h, num, len(survivors), survivors)
    return num, len(survivors)
if __name__ == "__main__":
    hs = list(map(int, sys.argv[1:])) or list(range(3, 13))
    actual = [check(h) for h in hs]
    if hs == list(range(3, 13)):
        assert actual == list(zip([1,1,3,3,9,8,24,30,88,72],
                                  [1,1,0,0,0,0,0,0,0,0]))
