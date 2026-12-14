#!/usr/bin/env python3
"""Exact two-step endpoint-kernel classification diagnostic."""
from collections import defaultdict
from fractions import Fraction


def deficits(state):
    m = len(state)
    return tuple(sorted((m + 1 - (p - i)
                         for i, p in enumerate(state, 1)), reverse=True))


def transitions(state):
    m = len(state)
    q = 2 * m + 1
    h = state[0] if state else q
    out = []
    for gap in range(q):
        target = tuple(sorted(
            [p + 2 * (p > gap) for p in state] + [gap + 1, gap + 2]
        )[1:])
        lucky = (not state or gap < h)
        out.append((target, lucky))
    return out


def reachable_states(max_order):
    levels = [{()}]
    for _ in range(max_order):
        levels.append({
            target
            for state in levels[-1]
            for target, _ in transitions(state)
        })
    return levels


def check_empty_parent():
    kernels = defaultdict(lambda: [0, 0, 0, 0])
    for middle, lucky1 in transitions(()):
        for endpoint, lucky2 in transitions(middle):
            kernels[endpoint][int(lucky1) + 2 * int(lucky2)] += 1
    if sum(sum(coeffs) for coeffs in kernels.values()) != 3:
        raise AssertionError(("empty-parent path count", kernels))
    for endpoint, (a00, a10, a01, a11) in kernels.items():
        if a00 != 0 or a01 != 0:
            raise AssertionError(("empty-parent first step not always lucky", endpoint))
        if a10 * a01 < a00 * a11:
            raise AssertionError(("empty-parent Rayleigh difference", endpoint))
    print(f"empty_parent endpoint_kernels={len(kernels)}", flush=True)


def check_order(order):
    states = reachable_states(order)[order]
    checked = 0
    special_count = 0
    minimum_discriminant = None
    minimum_conditional_variance = None

    for state in states:
        H = deficits(state)
        M = H[0]
        c = H.count(M)
        h = state[0]
        kernels = defaultdict(lambda: [0, 0, 0])

        for middle, lucky1 in transitions(state):
            for endpoint, lucky2 in transitions(middle):
                kernels[endpoint][int(lucky1) + int(lucky2)] += 1

        if sum(sum(coeffs) for coeffs in kernels.values()) != (
            (2 * order + 1) * (2 * order + 3)
        ):
            raise AssertionError(("total two-step paths", order, state))

        mixed_extremes = [
            (endpoint, coeffs)
            for endpoint, coeffs in kernels.items()
            if coeffs[0] > 0 and coeffs[2] > 0
        ]
        special_H = tuple(sorted(H + (M, M), reverse=True))
        if len(mixed_extremes) != 1:
            raise AssertionError(("nonunique quadratic endpoint", order, state, mixed_extremes))
        endpoint, (b0, b1, b2) = mixed_extremes[0]
        if deficits(endpoint) != special_H:
            raise AssertionError(("wrong special endpoint", order, state, endpoint, special_H))
        if (b0, b1, b2) != (c * (c + 1), h * (c + 1) + c, 1):
            raise AssertionError(
                ("wrong special kernel", order, state, (b0, b1, b2),
                 (c * (c + 1), h * (c + 1) + c, 1))
            )

        disc = b1 * b1 - 4 * b0 * b2
        if disc < 17:
            raise AssertionError(("discriminant", order, state, disc))
        minimum_discriminant = disc if minimum_discriminant is None else min(minimum_discriminant, disc)
        special_count += 1

        # Exact family of mixed linear kernels at endpoints H union {v,v},
        # for every lower deficit 1 <= v < M.
        for v in range(1, M):
            endpoint_v = next(
                endpoint for endpoint in kernels
                if deficits(endpoint) == tuple(sorted(H + (v, v), reverse=True))
            )
            mv = H.count(v)
            expected_v = ((2 * c - 1) * (mv + 1), (h + 1) * (mv + 1), 0)
            if tuple(kernels[endpoint_v]) != expected_v:
                raise AssertionError(
                    ("lower-deficit linear kernel", order, state, v,
                     tuple(kernels[endpoint_v]), expected_v)
                )

        total_paths = (2 * order + 1) * (2 * order + 3)
        conditional_variance = sum(
            (
                Fraction(a1 + 4 * a2)
                - Fraction((a1 + 2 * a2) ** 2, a0 + a1 + a2)
            )
            for a0, a1, a2 in kernels.values()
        ) / total_paths
        if conditional_variance < 0:
            raise AssertionError(("negative conditional variance", order, state))
        Q = 2 * order + 1
        D = Q - h - c
        B = h * (c + 1) + c
        C = c * (c + 1)
        explicit_lower_bound = (
            Fraction(D * (h + 1) * (2 * c - 1), h + 2 * c)
            + Fraction(B * (C + 1) + 4 * C, 1 + B + C)
        ) / total_paths
        if conditional_variance < explicit_lower_bound:
            raise AssertionError(
                ("conditional variance lower bound", order, state,
                 conditional_variance, explicit_lower_bound)
            )
        if conditional_variance < Fraction(1, 40 * order):
            raise AssertionError(
                ("universal logarithmic smoothing bound", order, state,
                 conditional_variance, Fraction(1, 40 * order))
            )
        if (minimum_conditional_variance is None or
                conditional_variance < minimum_conditional_variance):
            minimum_conditional_variance = conditional_variance

        for endpoint, (a0, a1, a2) in kernels.items():
            checked += 1
            if a2 > 1:
                raise AssertionError(("multiple AA paths to endpoint", order, state, endpoint, a2))
            # The unique endpoint with both extreme coefficients nonzero
            # was identified above. Every other kernel is constant, linear,
            # or q times a linear polynomial.
            if a0 and a2 and endpoint != mixed_extremes[0][0]:
                raise AssertionError(("extra quadratic endpoint", order, state, endpoint))

    print(
        f"order={order} states={len(states)} endpoint_kernels={checked} "
        f"special_quadratics={special_count} min_discriminant={minimum_discriminant} "
        f"min_conditional_variance={minimum_conditional_variance}",
        flush=True,
    )


if __name__ == "__main__":
    check_empty_parent()
    for n in range(1, 9):
        check_order(n)
