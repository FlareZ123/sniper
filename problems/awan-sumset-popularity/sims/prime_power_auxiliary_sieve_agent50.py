#!/usr/bin/env python3
"""Exact auxiliary-prime obstruction and control for Awan prime powers."""

MOD = 7
CASES = {
    13: ((3, 2), (5, 5), 1),
    17: ((1, 4), (6, 1), 5),
    73: ((3, 1), (1, 6), 5),
}
UNITS = ((1, 0), (6, 0), (0, 1), (0, 6))
SQUARES = {x * x % MOD for x in range(MOD)}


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
    assert SQUARES == {0, 1, 2, 4}
    assert 5 not in SQUARES

    checked = 0
    for p, (pi, pi2, c) in CASES.items():
        assert power(pi, 2) == pi2
        assert power(pi, 4) == (0, c)
        for t in range(4):
            expected = mul(pi2, power((0, c), t))
            assert power(pi, 4 * t + 2) == expected
            assert power(conjugate(pi), 4 * t + 2) == conjugate(expected)

        for k in range(2, 1002, 4):
            assert pow(p, k, 12) == 1
            for base in (pi, conjugate(pi)):
                z = power(base, k)
                for unit in UNITS:
                    x, y = mul(unit, z)
                    args = ((4 * (x - y) + 5) % MOD,
                            (4 * (x + y) + 5) % MOD)
                    assert 5 in args, (p, k, base, unit, z, args)
                    assert not all(a in SQUARES for a in args)
                    checked += 1

    # Control p=29: (5/29)=+1, so the extreme-allocation shape theorem
    # does not apply. Modulo 7, pi=5+2i has pi^2=6i and pi^8=1.
    # For k=2 mod 4, every allocation pi^j * bar(pi)^(k-j)
    # has even exponent 2j-k and is an axis unit; both square tests pass.
    pi29 = (5, 2)
    assert power(pi29, 2) == (0, 6)
    assert power(pi29, 4) == (6, 0)
    assert power(pi29, 8) == (1, 0)
    control_allocations = 0
    for k in range(2, 102, 4):
        for j in range(k + 1):
            z = mul(power(pi29, j), power(conjugate(pi29), k - j))
            for unit in UNITS:
                x, y = mul(unit, z)
                args = ((4 * (x - y) + 5) % MOD,
                        (4 * (x + y) + 5) % MOD)
                assert all(a in SQUARES for a in args), (k, j, unit, z, args)
                control_allocations += 1

    # Two-prime orientation family M=13*17^(2t), tested modulo 17.
    def mul17(z, w):
        return ((z[0] * w[0] - z[1] * w[1]) % 17,
                (z[0] * w[1] + z[1] * w[0]) % 17)

    def power17(z, n):
        out = (1, 0)
        while n:
            if n & 1:
                out = mul17(out, z)
            z = mul17(z, z)
            n //= 2
        return out

    def conjugate17(z):
        return (z[0], (-z[1]) % 17)

    units17 = ((1, 0), (16, 0), (0, 1), (0, 16))
    squares17 = {x * x % 17 for x in range(17)}
    pi13_17, pi17_17 = (3, 2), (1, 4)
    orientation_checks = 0
    for t in range(1, 101):
        c = pow(4, t, 17)
        plus = mul17(pi13_17, power17(pi17_17, 2 * t))
        minus = mul17(pi13_17, power17(conjugate17(pi17_17), 2 * t))
        assert plus == (6 * c % 17, 7 * c % 17)
        assert minus == (14 * c % 17, 12 * c % 17)
        assert pow(13 * pow(17, 2 * t, 12), 1, 12) == 1
        for z in (minus, conjugate17(minus)):
            for unit in units17:
                x, y = mul17(unit, z)
                args = ((4 * (x - y) + 5) % 17,
                        (4 * (x + y) + 5) % 17)
                assert not all(a in squares17 for a in args), (t, z, unit, args)
                orientation_checks += 1
        plus_passes = False
        for z in (plus, conjugate17(plus)):
            for unit in units17:
                x, y = mul17(unit, z)
                args = ((4 * (x - y) + 5) % 17,
                        (4 * (x + y) + 5) % 17)
                plus_passes |= all(a in squares17 for a in args)
        assert plus_passes, (t, plus)
    assert squares17 == {0, 1, 2, 4, 8, 9, 13, 15, 16}

    print("PASS: p=13,17,73 Gaussian prime-power identities modulo 7")
    print("PASS: p=29 Gaussian control identities modulo 7")
    print("PASS: all units and conjugates force one coordinate form to 0 mod 7")
    print(f"PASS: {checked} exact residue/unit checks over k=2 mod 4")
    print("PASS: every tested exponent is admissible since 13^k=17^k=1 mod 12")
    print("PASS: p=29 control; all mixed allocations pass both mod-7 square tests")
    print(f"PASS: {control_allocations} p=29 allocation/unit control checks")
    print(f"PASS: {orientation_checks} p=17 unit/conjugate exclusions for the two-prime orientation family")
    print("PASS: the same orientation family has a locally compatible conjugate orientation")
    print("THEOREM: R((p^(4t+2)-1)/12)=0 for p in {13,17,73}, t>=0")


if __name__ == "__main__":
    main()
