#!/usr/bin/env python3
"""Exact auxiliary-prime obstruction for the Awan M=p^k families p=13,17."""

MOD = 7
CASES = {
    13: ((3, 2), (5, 5), 1),
    17: ((1, 4), (6, 1), 5),
}
UNITS = ((1, 0), (6, 0), (0, 1), (0, 6))


def mul(z, w):
    return ((z[0] * w[0] - z[1] * w[1]) % MOD,
            (z[0] * w[1] + z[1] * w[0]) % MOD)


def power(z, n):
    out = (1, 0)
    while n:
        if n & 1:
            out = mul(out, z)
        z = mul(z, z)
        n //= 2
    return out


def conjugate(z):
    return (z[0], (-z[1]) % MOD)


def main():
    squares = {x * x % MOD for x in range(MOD)}
    assert squares == {0, 1, 2, 4}
    assert 5 not in squares

    checked = 0
    for p, (pi, pi2, c) in CASES.items():
        assert power(pi, 2) == pi2
        assert power(pi, 4) == (0, c)
        for t in range(4):
            expected = mul(pi2, power((0, c), t))
            assert power(pi, 4 * t + 2) == expected
            assert power(conjugate(pi), 4 * t + 2) == conjugate(expected)

        # The base-coordinate linear form vanishing mod 7 is stable
        # under multiplication by i^t, conjugation, and all four units.
        for k in range(2, 1002, 4):
            assert pow(p, k, 12) == 1
            for base in (pi, conjugate(pi)):
                z = power(base, k)
                for unit in UNITS:
                    x, y = mul(unit, z)
                    args = ((4 * (x - y) + 5) % MOD,
                            (4 * (x + y) + 5) % MOD)
                    assert 5 in args, (p, k, base, unit, z, args)
                    assert not all(a in squares for a in args)
                    checked += 1

    print("PASS: pi_13^2=5+5i, pi_13^4=i modulo 7")
    print("PASS: pi_17^2=6+i, pi_17^4=5i modulo 7")
    print("PASS: all units and conjugates force one coordinate form to 0 mod 7")
    print(f"PASS: {checked} exact residue/unit checks over k=2 mod 4")
    print("PASS: every tested exponent is admissible since 13^k=17^k=1 mod 12")
    print("THEOREM: R((p^(4t+2)-1)/12)=0 for p in {13,17}, t>=0")


if __name__ == "__main__":
    main()
