"""Exact GL(3,2) Singer-factorization check; standard-library only."""
from itertools import product


def mat_vec(M, v):
    return tuple(sum(M[i][j] * v[j] for j in range(3)) % 2 for i in range(3))


def mat_mul(A, B):
    return tuple(
        tuple(sum(A[i][k] * B[k][j] for k in range(3)) % 2 for j in range(3))
        for i in range(3)
    )


def invertible_matrices_f2():
    nonzero = [v for v in product((0, 1), repeat=3) if any(v)]
    for bits in product((0, 1), repeat=9):
        M = tuple(tuple(bits[3 * i + j] for j in range(3)) for i in range(3))
        if len({mat_vec(M, v) for v in nonzero}) == 7:
            yield M


def test_gl3_2():
    I = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
    # Multiplication by alpha in F_8=F_2[alpha]/(alpha^3+alpha+1).
    S = ((0, 0, 1), (1, 0, 1), (0, 1, 0))
    G = set(invertible_matrices_f2())
    K, power = [], I
    for _ in range(7):
        K.append(power)
        power = mat_mul(power, S)
    assert power == I and len(set(K)) == 7
    e1 = (1, 0, 0)
    nonzero = {v for v in product((0, 1), repeat=3) if any(v)}
    assert {mat_vec(k, e1) for k in K} == nonzero
    H = {g for g in G if mat_vec(g, e1) == e1}
    assert len(G) == 168 and len(H) == 24
    assert H.intersection(K) == {I}
    HK = {mat_mul(h, k) for h in H for k in K}
    assert HK == G and len(HK) == 168
    print("GL(3,2) elements:", len(G))
    print("Singer subgroup K:", len(K), "(regular on 7 nonzero vectors)")
    print("point stabilizer H:", len(H))
    print("H intersect K:", len(H.intersection(K)))
    print("HK:", len(HK), "= GL(3,2); exact factorization PASS")


if __name__ == "__main__":
    test_gl3_2()
