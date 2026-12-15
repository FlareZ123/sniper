from math import isqrt


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    for d in range(3, isqrt(n) + 1, 2):
        if n % d == 0:
            return False
    return True


rows = []
for p in range(3, 127, 2):
    if p == 127 or not is_prime(p):
        continue
    a = 2
    while p**a < 127:
        P = p**a
        rank = 128 + 127 * P - p ** (a - 2)
        crt = 128 + 127 * P - 1
        rows.append((P, p, a, rank, crt, crt - rank))
        a += 1

rows.sort()
assert [r[0] for r in rows] == [9, 25, 27, 49, 81, 121, 125]
assert [r[3] for r in rows] == [1270, 3302, 3554, 6350, 10406, 15494, 15998]
assert all(r[5] == r[0] // (r[1] ** 2) - 1 for r in rows)
for row in rows:
    print(*row)
