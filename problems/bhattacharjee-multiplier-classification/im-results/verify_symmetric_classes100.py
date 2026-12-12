#!/usr/bin/env python3
"""Exact extra S14 certificate for the pinned A24 degree-14 polynomial.

The companion A24 checker is a read-only dependency, pinned below. No CAS,
third-party dependency, numerical roots or class-group oracle is used.
"""
import hashlib
from pathlib import Path
from math import lcm
import verify_independent_classes24 as a


def git_blob(path):
    data = Path(path).read_bytes()
    return hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest()


def main():
    assert git_blob(a.__file__) == '6c0763ef1682e080dd8f0ae83377fd79b667004c'
    a.main()
    b = a.mul(a.B1, a.B2)
    w = a.mul(a.A, b)
    phi = a.add(a.PHI0, a.mul(b, a.add(a.H0, a.scale(w, a.P*a.Q0*a.T))))
    f = a.add([a.P**a.K], a.mul(a.A, phi))
    # Coefficients in descending order for readability; converted below.
    data = {
        43: [[1, 9], [1, -17, -6],
             [1, -2, 6, -11, -8, 4, -12, 5, 19, 8, -1, -14]],
        53: [[1, -26],
             [1, 20, 21, 18, 20, -4, 4, -19, 21, 13, -24, -23, 26, -5]],
    }
    types = {}
    for q, fs in data.items():
        assert a.prime(q)
        fs = [a.mod(list(reversed(g)), q) for g in fs]
        assert all(g[-1] == 1 for g in fs)
        z = [1]
        for g in fs:
            z = a.mod(a.mul(z, g), q)
            if len(g) > 2:
                assert a.irreducible(g, q)
        assert z == a.mod(f, q)
        assert a.gcd(z, a.derivative(z), q) == [1]
        types[q] = sorted(len(g)-1 for g in fs)
    assert types[43] == [1, 2, 11] and types[53] == [1, 13]
    assert lcm(1, 11) % 2 == 1
    print('PASS: exact distinct irreducible factors, Frobenius types', types)
    print('S14: transitive + 13-cycle gives 2-transitivity; 11th power of type (1,2,11) gives transposition.')


if __name__ == '__main__':
    main()
