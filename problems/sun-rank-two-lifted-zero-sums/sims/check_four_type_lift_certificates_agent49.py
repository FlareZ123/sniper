#!/usr/bin/env python3
"""Exact parameter census for four-type lift-linear obstructions over F_p."""


def certificates(p):
    out = []
    for u in range(1, p - 1):  # A=-uC; omit u=p-1, where A=C.
        for t in range(2, p):
            for r in range(1, p):
                s = p - r * t
                if s < 0 or 2 * r + s > p:
                    continue
                for a in range(1, p):
                    c = a * u - t
                    if c < 0 or a + c + 2 > p:
                        continue
                    z = p - r
                    y = p - ((a * z) % p)
                    coeff = (y + a * z, r + z, s + u * y + c * z, r + z)
                    assert all(v % p == 0 for v in coeff)
                    v_a, v_b, v_c, v_d = (v // p for v in coeff)
                    assert v_b == v_d == 1
                    assert -u * v_a + v_c + t * v_d == 1
                    assert 1 <= 2 * r + s <= p
                    assert 1 <= 1 + u <= p
                    assert 1 <= a + c + 2 <= p
                    out.append((u, t, r, a, c, s, y,
                                max(1, a), r, max(s, u, c)))
    return out


def verify_example(p, u, t, r, a):
    s = p - r * t
    c = a * u - t
    z = p - r
    y = p - ((a * z) % p)
    A = y + a * z
    B = r + z
    C = s + u * y + c * z
    D = r + z
    assert A % p == B % p == C % p == D % p == 0
    vA, vB, vC, vD = A // p, B // p, C // p, D // p
    assert vB == vD == 1
    assert -u * vA + vC + t * vD == 1
    return s, c, y, (vA, vB, vC, vD)


def main():
    for p in (5, 7, 11, 13, 17, 19, 23, 29, 31):
        rows = certificates(p)
        assert rows, p
        print(f"p={p}: {len(rows)} exact certificates")
    rows = certificates(17)
    assert len(rows) == 1081, len(rows)
    assert verify_example(17, 2, 5, 3, 3) == (2, 1, 9, (3, 1, 2, 1))
    assert verify_example(17, 4, 7, 2, 2) == (3, 1, 4, (2, 1, 2, 1))
    assert verify_example(17, 3, 7, 2, 3) == (3, 2, 6, (3, 1, 3, 1))
    assert verify_example(17, 8, 8, 2, 1) == (1, 0, 2, (1, 1, 1, 1))
    costs = [row[7] + 2 * row[8] + row[9] for row in rows]
    assert min(costs) == 10
    assert sum(cost == 10 for cost in costs) == 18
    print("p=17: minimum total height 10, attained by 18 parameter choices")


if __name__ == "__main__":
    main()
