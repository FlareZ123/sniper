"""Exact finite checks for the prime-boundary inverse theorem (Agent11).

No external packages. The uniform proof is in results/exact-threshold-agent11.md.
The two-summand small cases enumerate affine orbits of all projected sets,
and test all restricted-pair equalities modulo p^2 by elimination over F_p.
"""
from fractions import Fraction
from itertools import combinations
from graded_triple_inverse_agent11 import rank_minor_gcd


def can_lift(A, p):
    """Does a lift a_i+p*t_i preserve every restricted-pair collision?"""
    m = len(A)
    representative = {}
    pivots = {}
    for i, j in combinations(range(m), 2):
        residue = (A[i] + A[j]) % p
        if residue not in representative:
            representative[residue] = (i, j)
            continue
        k, l = representative[residue]
        row = [0] * (m + 1)
        row[i] += 1
        row[j] += 1
        row[k] -= 1
        row[l] -= 1
        rhs = A[k] + A[l] - A[i] - A[j]
        assert rhs % p == 0
        row[-1] = rhs // p
        row = [x % p for x in row]
        for z in range(m):
            if not row[z]:
                continue
            if z not in pivots:
                inv = pow(row[z], -1, p)
                pivots[z] = [x * inv % p for x in row]
                break
            v = row[z]
            row = [(x - v * y) % p for x, y in zip(row, pivots[z])]
        else:
            if row[-1]:
                return False
    return True


def orbit_census(p):
    m = (p + 3) // 2
    seen = set()
    orbits = liftable = 0
    for B in combinations(range(1, p), m - 1):
        A = (0,) + B
        if A in seen:
            continue
        orbits += 1
        for a in A:
            for d in range(1, p):
                seen.add(tuple(sorted((x-a)*d % p for x in A)))
        if can_lift(A, p):
            liftable += 1
            X = set(A)
            assert any({(a+i*d) % p for i in range(m)} == X
                       for a in A for d in range(1, p)), (p, A)
    # Each affine orbit meets the collection of sets containing zero.
    from math import comb
    assert len(seen) == comb(p-1, m-1)
    assert liftable == 1
    return orbits, liftable


def small_j_constants():
    # m=3/2 modulo p at the boundary p=2m-3.
    m = Fraction(3, 2)
    result = []
    for j in range(3, 7):
        t = m-j
        P0 = (2*t-3)/((t-1)*(t-2))
        ratio = (j-2)*(m-1)/(j*t)
        P1 = -(2*t-1)/(t*(t-1))-(-1)**(j-1)*(2*m-5)/((m-2)*(m-3))
        result.append(P0*ratio-P1)
    assert result == [Fraction(-128,35), Fraction(128,63),
                      Fraction(-2176,693), Fraction(2944,1287)]
    return result


if __name__ == '__main__':
    expected = {7:1, 11:4, 13:10, 17:75, 19:228, 23:2282}
    for p, count in expected.items():
        out = orbit_census(p)
        assert out == (count, 1)
        print(f'p={p}: {out[0]} affine orbits; exactly {out[1]} liftable orbit (AP)')
    print('small-j normalized determinants:', small_j_constants())
    for m,h,j,expected_g in ((7,3,6,26754), (9,3,8,191862),
                              (8,4,6,565488), (8,4,8,14688)):
        p = h*(m-h)+1
        g,_ = rank_minor_gcd(m,h,j)
        assert g == expected_g and g % p == 0 and g % (p*p) != 0
        print(f'm={m}, h={h}, j={j}: gcd={g}, v_{p}=1')
    print('PASS exact prime-boundary finite exceptions')
