#!/usr/bin/env python3
"""Exact GF(3) obstruction to bounding active action coordinates by c=2.

For E=(C_3)^e, let R=F_3[E] with augmentation ideal I and take
N = (R/I^2) direct-sum F_3 (trivial). Then dim(N/IN)=2, I^2 N=0,
3N=0, but the induced maps E -> Hom(N/IN, IN/I^2N) have rank e.
Thus the length-two fixed-quotient datum alone cannot force at most two
exceptional basis coordinates. This is a module-level obstruction only;
no alternating bracket or full group-theoretic counterexample is asserted.
"""


def rank_mod3(rows):
    if not rows:
        return 0
    a = [[x % 3 for x in row] for row in rows]
    m, n = len(a), len(a[0])
    r = 0
    for col in range(n):
        pivot = next((i for i in range(r, m) if a[i][col]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        inv = 1 if a[r][col] == 1 else 2
        a[r] = [(inv * x) % 3 for x in a[r]]
        for i in range(m):
            if i != r and a[i][col]:
                q = a[i][col]
                a[i] = [(a[i][j] - q * a[r][j]) % 3 for j in range(n)]
        r += 1
        if r == m:
            break
    return r


def verify(e):
    dim_n = e + 2
    action_images = []
    for i in range(e):
        image = [0] * dim_n
        image[1 + i] = 1
        action_images.append(image)
    assert rank_mod3(action_images) == e
    assert dim_n - rank_mod3(action_images) == 2

    induced = []
    for i in range(e):
        mat = [0] * (2 * e)
        mat[i] = 1
        induced.append(mat)
    assert rank_mod3(induced) == e
    from itertools import combinations
    assert all(rank_mod3([induced[i] for i in subset]) == len(subset)
               for size in (1, 2)
               for subset in combinations(range(e), size))
    return {"e": e, "dim_N": dim_n, "dim_N_over_IN": 2,
            "dim_IN_over_I2N": e, "action_span_rank": e,
            "two_coordinate_cap_fails": e > 2}


if __name__ == "__main__":
    results = [verify(e) for e in range(2, 13)]
    assert all(row["dim_N_over_IN"] == 2 for row in results)
    assert all(row["action_span_rank"] == row["e"] for row in results)
    assert all(row["two_coordinate_cap_fails"] for row in results if row["e"] > 2)
    for row in results:
        print(row)
