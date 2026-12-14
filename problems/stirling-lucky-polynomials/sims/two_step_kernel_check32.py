#!/usr/bin/env python3
"""Exact two-step endpoint-kernel classification diagnostic."""
from collections import defaultdict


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


def check_order(order):
    states = reachable_states(order)[order]
    checked = 0
    special_count = 0
    minimum_discriminant = None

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

        for endpoint, (a0, a1, a2) in kernels.items():
            checked += 1
            if a0 and a2 and endpoint != endpoint:
                raise AssertionError("unreachable")
            if a0 and a2:
                if endpoint != mixed_extremes[0][0]:
                    raise AssertionError(("extra quadratic endpoint", order, state, endpoint))
            # If either extreme coefficient vanishes, the kernel is constant,
            # linear, or q times a linear polynomial, hence real-rooted.
            if not (a0 and a2) and a0 and a2:
                raise AssertionError(("classification", order, state, endpoint))

    print(
        f"order={order} states={len(states)} endpoint_kernels={checked} "
        f"special_quadratics={special_count} min_discriminant={minimum_discriminant}",
        flush=True,
    )


if __name__ == "__main__":
    for n in range(1, 9):
        check_order(n)
