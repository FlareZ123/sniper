#!/usr/bin/env python3
"""Exact parameter census for four-type lift-linear obstructions over F_17."""

P = 17


def certificates():
    out = []
    for u in range(1, P - 1):  # A=-uC; omit u=16, where A=C.
        for t in range(2, P):
            for r in range(1, P):
                s = P - r * t
                if s < 0 or 2 * r + s > P:
                    continue
                for a in range(1, P):
                    c = a * u - t
                    if c < 0 or a + c + 2 > P:
                        continue
                    z = P - r
                    y = P - ((a * z) % P)
                    coeff = (y + a * z, r + z, s + u * y + c * z, r + z)
                    assert all(v % P == 0 for v in coeff)
                    v_a, v_b, v_c, v_d = (v // P for v in coeff)
                    assert v_b == v_d == 1
                    assert -u * v_a + v_c + t * v_d == 1
                    assert 1 <= 2 * r + s <= P
                    assert 1 <= 1 + u <= P
                    assert 1 <= a + c + 2 <= P
                    out.append((u, t, r, a, c, s, y,
                                max(1, a), r, max(s, u, c)))
    return out


def verify_example(u, t, r, a):
    s = P - r * t
    c = a * u - t
    z = P - r
    y = P - ((a * z) % P)
    A = y + a * z
    B = r + z
    C = s + u * y + c * z
    D = r + z
    assert A % P == B % P == C % P == D % P == 0
    vA, vB, vC, vD = A // P, B // P, C // P, D // P
    assert vB == vD == 1
    assert -u * vA + vC + t * vD == 1
    return s, c, y, (vA, vB, vC, vD)


def main():
    rows = certificates()
    assert len(rows) == 1081, len(rows)
    assert verify_example(2, 5, 3, 3) == (2, 1, 9, (3, 1, 2, 1))
    assert verify_example(4, 7, 2, 2) == (3, 1, 4, (2, 1, 2, 1))
    assert verify_example(3, 7, 2, 3) == (3, 2, 6, (3, 1, 3, 1))
    assert verify_example(8, 8, 2, 1) == (1, 0, 2, (1, 1, 1, 1))
    costs = [row[7] + 2 * row[8] + row[9] for row in rows]
    assert min(costs) == 10
    assert sum(cost == 10 for cost in costs) == 18
    print(f"PASS: {len(rows)} exact positive lift-linear certificates")
    print("18 parameter choices attain minimum total height 10")
    print("known (u,t,r,a)=(2,5,3,3): h(A)>=3, h(B),h(D)>=3, h(C)>=2")
    print("new   (u,t,r,a)=(4,7,2,2): h(A)>=2, h(B),h(D)>=2, h(C)>=4")
    print("new   (u,t,r,a)=(3,7,2,3): h(A)>=3, h(B),h(D)>=2, h(C)>=3")
    print("new   (u,t,r,a)=(8,8,2,1): h(A)>=1, h(B),h(D)>=2, h(C)>=8")


if __name__ == "__main__":
    main()
