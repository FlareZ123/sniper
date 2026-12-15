#!/usr/bin/env python3
"""Exact checks for improved even-degree boundary-pair conductors."""
from itertools import product


def boundary_pair(A, factors):
    u = v = 1
    for a in factors:
        assert 0 <= a <= A
        u *= a
        v *= A - a
    return u, v


def old_bound(A, D):
    return (A - 1) ** (D // 2 + 1)


def two_word_coefficient(A):
    if A % 2:
        return (A * A + A - 2) // 2
    return (A * A + 2 * A - 2) // 2


def two_word_bound(A, D):
    return two_word_coefficient(A) * (A - 1) ** (D // 2 - 1)


def quotient_two_word_parameters(A):
    best = None
    for m in range(1, A):
        qmax = (A - 1) // m
        coefficient = A * max(qmax + 1, 2 * m - 1)
        if best is None or coefficient < best[0]:
            best = (coefficient, m)
    return best


def quotient_two_word_bound(A, D):
    return quotient_two_word_parameters(A)[0] * (A - 1) ** (D // 2 - 1)


def improved_bound(A, D):
    return min(old_bound(A, D), two_word_bound(A, D), quotient_two_word_bound(A, D))


def two_word_base(A, D, rho):
    assert A >= 3 and 1 <= rho < A
    L, n = A - 1, D // 2
    target = rho if (n - 1) % 2 == 0 else (-rho) % A
    d = target if target <= A - 2 else -1
    s = A if (A - d) % 2 == 0 else A - 1
    r1, r2 = (s + d) // 2, (s - d) // 2
    assert 1 <= r1 <= L and 1 <= r2 <= L
    w1 = [r1] + [L] * (n - 1) + [1] * n
    w2 = [r2] + [L] * n + [1] * (n - 1)
    p1, p2 = boundary_pair(A, w1), boundary_pair(A, w2)
    U, V = p1[0] + p2[0], p1[1] + p2[1]
    assert U % A == V % A == rho
    assert U + V == L ** (n - 1) * (A * A - (A - 2) * d)
    assert U - V == A * L ** (n - 1) * (s - A)
    assert max(U, V) <= two_word_bound(A, D)
    return (w1, w2), (U, V)


def quotient_two_word_base(A, D, rho):
    assert 1 <= rho < A
    L, n = A - 1, D // 2
    t = rho if n % 2 == 0 else A - rho
    coefficient, m = quotient_two_word_parameters(A)
    q, r = divmod(t, m)
    assert q <= (A - 1) // m and r < m
    w1 = [q, A - m] + [z for _ in range(n - 1) for z in (1, L)]
    w2 = [1, A - r] + [z for _ in range(n - 1) for z in (1, L)]
    p1, p2 = boundary_pair(A, w1), boundary_pair(A, w2)
    U, V = p1[0] + p2[0], p1[1] + p2[1]
    assert U % A == V % A == rho
    assert U <= coefficient * L ** (n - 1)
    assert V <= coefficient * L ** (n - 1)
    return (w1, w2), (U, V)


def old_single_base(A, D, rho):
    L, n = A - 1, D // 2
    k = n - 1
    r = rho if k % 2 == 0 else A - rho
    word = [r] + [L] * k + [1] * (D - 1 - k)
    U, V = boundary_pair(A, word)
    assert U % A == V % A == rho
    assert max(U, V) <= old_bound(A, D)
    return (word,), (U, V)


def construct_pair(A, D, U, V):
    B = improved_bound(A, D)
    assert D >= 2 and D % 2 == 0 and U >= B and V >= B
    assert (V - U) % A == 0
    rho = U % A
    if rho == 0:
        u0, v0 = 0, 0
    elif quotient_two_word_bound(A, D) < min(old_bound(A, D), two_word_bound(A, D)):
        _, (u0, v0) = quotient_two_word_base(A, D, rho)
    elif two_word_bound(A, D) < old_bound(A, D):
        _, (u0, v0) = two_word_base(A, D, rho)
    else:
        _, (u0, v0) = old_single_base(A, D, rho)
    assert u0 <= B and v0 <= B
    assert (U - u0) % A == 0 and (V - v0) % A == 0
    assert U >= u0 and V >= v0
    return (U - u0) // A, (V - v0) // A


def exact_small_threshold(A, D):
    B, limit = old_bound(A, D), old_bound(A, D) + A
    generators = set()
    for factors in product(range(A + 1), repeat=D):
        u, v = boundary_pair(A, factors)
        if u and v:
            generators.add((u, v))
    seen, queue = {(0, 0)}, [(0, 0)]
    for u, v in queue:
        for a, b in generators:
            x, y = u + a, v + b
            if x <= limit and y <= limit and (x, y) not in seen:
                seen.add((x, y))
                queue.append((x, y))

    def represented(U, V):
        return any(u <= U and v <= V and (U-u) % A == 0 and (V-v) % A == 0
                   for u, v in seen)

    for B0 in range(B + 1):
        good = True
        for r in range(A):
            target_v = (-r if D % 2 else r) % A
            U = B0 + ((r - B0) % A)
            V = B0 + ((target_v - B0) % A)
            if not represented(U, V):
                good = False
                break
        if good:
            return B0
    raise AssertionError("old one-word conductor must bound the exact threshold")


def main():
    cases = 0
    for A in range(3, 81):
        for D in range(2, 42, 2):
            B = improved_bound(A, D)
            for rho in range(1, A):
                if quotient_two_word_bound(A, D) == B and B < min(old_bound(A, D), two_word_bound(A, D)):
                    _, (u, v) = quotient_two_word_base(A, D, rho)
                elif two_word_bound(A, D) == B and B < old_bound(A, D):
                    _, (u, v) = two_word_base(A, D, rho)
                else:
                    _, (u, v) = old_single_base(A, D, rho)
                assert max(u, v) <= B
                U0 = B + ((rho - B) % A)
                V0 = B + ((rho - B) % A)
                for i in range(3):
                    for j in range(3):
                        construct_pair(A, D, U0 + i*A, V0 + j*A)
                        cases += 1
    print(f"PASS: {cases} exact target-pair cases, A=3..80 and even D=2..40.")

    for A in range(2, 9):
        for D in range(2, 6):
            exact = exact_small_threshold(A, D)
            bound = old_bound(A, D) if D % 2 else improved_bound(A, D)
            assert exact <= bound
    print("PASS: exact finite semigroup threshold census, A=2..8 and D=2..5.")


if __name__ == "__main__":
    main()
