"""Exact finite diagnostics for Agent85's dual-polar log-concavity proof.

This is not a proof: it independently compares the A11 Gaussian-sum formula
with the positive rank recurrence and checks the normalized sufficient
inequality on a reproducible finite parameter box.
"""
from fractions import Fraction


def gaussian(n: int, k: int, q: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    row = [0] * (k + 1)
    row[0] = 1
    for N in range(1, n + 1):
        for j in range(min(N, k), 0, -1):
            row[j] += q ** (N - j) * row[j - 1]
    return row[k]


def a11_multiplicities(q: int, E: int, D: int) -> list[int]:
    """A11 formula: sum G(D,t) F_t G(D-t,j), t+2j=i."""
    F = [1]
    if D >= 1:
        F.append(E - 1)
    for t in range(1, D):
        F.append((E - 1) * q**t * F[t]
                 + E * q**(t - 1) * (q**t - 1) * F[t - 1])
    result = []
    for i in range(2 * D + 1):
        coefficient = 0
        for t in range(D + 1):
            twice_j = i - t
            if twice_j >= 0 and twice_j % 2 == 0:
                j = twice_j // 2
                if j <= D - t:
                    coefficient += (gaussian(D, t, q) * F[t]
                                    * gaussian(D - t, j, q))
        result.append(coefficient)
    return result


def positive_rank_recurrence(q: int, E: int, D: int) -> list[int]:
    """P_D=(1+(E-1)q^(D-1)z+z^2)P_(D-1)+b z^2 P_(D-2)."""
    p0 = [1]
    if D == 0:
        return p0
    p1 = [1, E - 1, 1]
    if D == 1:
        return p1
    prev2, prev = p0, p1
    for d in range(2, D + 1):
        a = (E - 1) * q ** (d - 1)
        b = (q ** (d - 1) - 1) * (1 + E * q ** (d - 2))
        current = [0] * (2 * d + 1)
        for i, value in enumerate(prev):
            current[i] += value
            current[i + 1] += a * value
            current[i + 2] += value
        for i, value in enumerate(prev2):
            current[i + 2] += b * value
        prev2, prev = prev, current
    return prev


def normalized_data(q: int, E: int, k: int, t: int):
    """Return S_(k,t), L_k/R_t, S_(k-1,t+1)S_(k+1,t-1), and R_t."""
    Q, s = Fraction(1, q), Fraction(1, E)
    max_a = k + 1 + (t + 1) // 2
    max_b = t + 1
    A = [Fraction(1)]
    B = [Fraction(1), (1 - s) / (1 - Q)]
    for n in range(1, max_a + 1):
        A.append(A[-1] * s * Q ** (n - 1) / (1 - Q**n))
    for n in range(1, max_b):
        B.append(((1 - s) * B[n] + s * B[n - 1]) / (1 - Q ** (n + 1)))

    def S(a: int, b: int) -> Fraction:
        numerator = sum(
            (A[h] * A[h + a] * B[b - 2 * h]
             for h in range(b // 2 + 1)),
            Fraction(0),
        )
        return numerator / (A[a] * B[b])

    L = A[k] ** 2 / (A[k - 1] * A[k + 1])
    R = B[t - 1] * B[t + 1] / B[t] ** 2
    return S(k, t), L / R, S(k - 1, t + 1) * S(k + 1, t - 1), R


def main() -> None:
    triples = 0
    interior_inequalities = 0
    minimum_margin = None
    minimum_witness = None
    for q in range(2, 9):
        for E in range(2, 9):
            for D in range(1, 21):
                from_formula = a11_multiplicities(q, E, D)
                from_recurrence = positive_rank_recurrence(q, E, D)
                assert from_formula == from_recurrence, (q, E, D)
                assert all(x > 0 for x in from_formula), (q, E, D)
                assert from_formula == from_formula[::-1], (q, E, D)
                if D == 1:
                    assert all(from_formula[i] ** 2 >=
                               from_formula[i - 1] * from_formula[i + 1]
                               for i in range(1, 2 * D)), (q, E, D)
                    equality = (from_formula[1] ** 2 ==
                                from_formula[0] * from_formula[2])
                    assert equality == (E == 2), (q, E, from_formula)
                else:
                    assert all(from_formula[i] ** 2 >
                               from_formula[i - 1] * from_formula[i + 1]
                               for i in range(1, 2 * D)), (q, E, D)
                    for k in range(1, D):
                        t = D - k
                        S, ratio, rhs, _R = normalized_data(q, E, k, t)
                        assert S >= 1, (q, E, D, k, t, S)
                        margin = ratio - rhs
                        assert margin > 0, (q, E, D, k, t, ratio, rhs)
                        interior_inequalities += 1
                        if minimum_margin is None or margin < minimum_margin:
                            minimum_margin = margin
                            minimum_witness = (q, E, D, k, t)
                triples += 1
    print(f"PASS: {triples} exact (q,E,D) triples, q,E=2..8 and D=1..20.")
    print("A11 Gaussian sum equals the positive rank recurrence; all coefficients are positive and palindromic.")
    print("All D>=2 sequences are strictly log-concave; D=1 equality occurs iff E=2.")
    print(f"PASS: {interior_inequalities} exact normalized sufficient inequalities (*).")
    print(f"Smallest exact margin: {minimum_margin} at (q,E,D,k,t)={minimum_witness}.")


if __name__ == "__main__":
    main()
