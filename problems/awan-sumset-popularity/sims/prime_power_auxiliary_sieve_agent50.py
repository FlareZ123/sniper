#!/usr/bin/env python3
"""Exact auxiliary-prime obstruction for the Awan M=13^k family."""

MOD = 7
PI = (3, 2)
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

    pi2 = power(PI, 2)
    pi4 = power(PI, 4)
    assert pi2 == (5, 5)
    assert pi4 == (0, 1)  # i modulo 7
    assert power(PI, 8) == (6, 0)  # -1
    assert power(PI, 16) == (1, 0)

    checked = 0
    for k in range(2, 1002, 4):
        assert pow(13, k, 12) == 1
        for base in (PI, conjugate(PI)):
            z = power(base, k)
            for unit in UNITS:
                x, y = mul(unit, z)
                # One of the two required square arguments is 5 mod 7.
                args = ((4 * (x - y) + 5) % MOD,
                        (4 * (x + y) + 5) % MOD)
                assert 5 in args, (k, base, unit, z, args)
                assert not all(a in squares for a in args)
                checked += 1

    # Check the four residue classes t mod 4 in the closed form
    # pi^(4t+2)=(5+5i)i^t and its conjugate.
    for t in range(4):
        expected = mul((5, 5), power((0, 1), t))
        assert power(PI, 4 * t + 2) == expected
        assert power(conjugate(PI), 4 * t + 2) == conjugate(expected)

    print("PASS: pi^2=5+5i and pi^4=i modulo 7")
    print("PASS: all units and conjugates force one coordinate form to 0 mod 7")
    print(f"PASS: {checked} exact residue/unit checks over k=2 mod 4")
    print("PASS: every tested exponent is admissible since 13^k=1 mod 12")
    print("THEOREM: R((13^(4t+2)-1)/12)=0 for every integer t>=0")


if __name__ == "__main__":
    main()
