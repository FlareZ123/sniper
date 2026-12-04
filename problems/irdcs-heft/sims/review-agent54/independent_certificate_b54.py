#!/usr/bin/env python3
"""Independent exact-arithmetic replay for Agent54's IRDCS B review.

The only profile input is the integer list printed in the manuscript.
This script neither imports nor executes the author's certificate.

Differences of implementation:
* Fraction interpolation on the actual profile intervals;
* nonnegative canonical phases and forward lattice enumeration;
* both pair-breakpoint families and both endpoints;
* all residue representatives, explicitly filtering classes of size < 2;
* an independently computed common denominator for each finite grid.
"""

from __future__ import annotations

import argparse
from bisect import bisect_right
from fractions import Fraction
import hashlib
import json
from math import lcm
from pathlib import Path


F = Fraction
HALF_PROFILE = [
    0, 81, 161, 235, 319, 411, 513, 625, 746, 876, 1002,
    1128, 1254, 1380, 1496, 1591, 1675, 1757, 1820, 1849, 1858,
]
ORDINATES = HALF_PROFILE + list(reversed(HALF_PROFILE[:-1]))
BREAKPOINTS = tuple(F(i, 40) for i in range(41))
HEIGHTS = tuple(F(y, 1000) for y in ORDINATES)
ZERO = F(0)
ONE = F(1)
HALF = F(1, 2)
T0 = F(7, 100)
TARGET = F(197, 200)
ROUNDING_SCALE = 1_000_000


def fraction_string(value: Fraction) -> str:
    """Canonical representation, including an explicit denominator of one."""
    return f"{value.numerator}/{value.denominator}"


def canonical_digest(values: list[Fraction] | tuple[Fraction, ...]) -> str:
    payload = "".join(fraction_string(value) + "\n" for value in values)
    return hashlib.sha256(payload.encode("ascii")).hexdigest()


def profile(x: Fraction) -> Fraction:
    """Linear interpolation between rational breakpoint-value pairs."""
    if x <= ZERO or x >= ONE:
        return ZERO
    left = bisect_right(BREAKPOINTS, x) - 1
    a, b = BREAKPOINTS[left:left + 2]
    ya, yb = HEIGHTS[left:left + 2]
    return ya + (x - a) * (yb - ya) / (b - a)


def profile_integral_and_positive_jumps() -> tuple[Fraction, Fraction]:
    integral = ZERO
    slopes = [ZERO]
    for i in range(40):
        width = BREAKPOINTS[i + 1] - BREAKPOINTS[i]
        ya, yb = HEIGHTS[i:i + 2]
        integral += width * ya + width * (yb - ya) / 2
        slopes.append((yb - ya) / width)
    slopes.append(ZERO)
    positive = sum(
        (right - left for left, right in zip(slopes, slopes[1:])
         if right > left),
        ZERO,
    )
    return integral, positive


def continuous_maximum(t: Fraction) -> Fraction:
    if t <= HALF:
        # All phase breakpoints in one fundamental interval [0,t).
        phases = sorted({point % t for point in BREAKPOINTS})
        best = ZERO
        for phase in phases:
            total = ZERO
            x = phase
            while x <= ONE:
                total += profile(x)
                x += t
            best = max(best, total)
        return best

    # No reflection reduction: enumerate both moving-domain endpoints,
    # first-point breakpoints, and second-point breakpoints.
    right_endpoint = ONE - t
    candidates = {ZERO, right_endpoint}
    for point in BREAKPOINTS:
        if ZERO <= point <= right_endpoint:
            candidates.add(point)
        shifted = point - t
        if ZERO <= shifted <= right_endpoint:
            candidates.add(shifted)
    return max(profile(a) + profile(a + t) for a in candidates)


def ceil_to_mesh(value: Fraction) -> Fraction:
    scaled = value * ROUNDING_SCALE
    quotient, remainder = divmod(scaled.numerator, scaled.denominator)
    return F(quotient + int(remainder != 0), ROUNDING_SCALE)


def build_majorant() -> tuple[list[Fraction], list[Fraction]]:
    knot_set = {T0, HALF, ONE}
    for step in range(1, 15):
        for distance in range(1, 41):
            candidate = F(distance, 40 * step)
            if T0 <= candidate <= ONE:
                knot_set.add(candidate)
    for j in range(201):
        candidate = F(j, 200)
        if T0 <= candidate <= ONE:
            knot_set.add(candidate)
    positive_knots = sorted(knot_set)
    heights = []
    for index, t in enumerate(positive_knots):
        tangent_excesses = []
        if index > 0:
            neighbors = [positive_knots[index - 1]]
        else:
            neighbors = []
        if index + 1 < len(positive_knots):
            neighbors.append(positive_knots[index + 1])
        for neighbor in neighbors:
            midpoint = (t + neighbor) / 2
            tangent_value = -ONE / midpoint + (t - midpoint) / midpoint**2
            excess = tangent_value + ONE / t
            assert excess >= ZERO
            tangent_excesses.append(excess)
        unrounded = max(
            ZERO,
            continuous_maximum(t) - ONE / t + max(tangent_excesses),
        )
        rounded = ceil_to_mesh(unrounded)
        assert rounded >= unrounded
        heights.append(rounded)
    assert heights[0] == ZERO and heights[-1] == ZERO
    return [ZERO] + positive_knots, [ZERO] + heights


def integral_and_variation(
    knots: list[Fraction], heights: list[Fraction]
) -> tuple[Fraction, Fraction]:
    integral = ZERO
    variation = ZERO
    for i in range(len(knots) - 1):
        width = knots[i + 1] - knots[i]
        change = heights[i + 1] - heights[i]
        integral += width * heights[i] + width * change / 2
        variation += abs(change)
    return integral, variation


def exact_finite_bound(n: int) -> Fraction:
    # Evaluate f by Fraction interpolation, then derive a common denominator.
    grid_values = [profile(F(2 * index + 1, 2 * n)) for index in range(n)]
    denominator = lcm(*(value.denominator for value in grid_values))
    weights = [
        value.numerator * (denominator // value.denominator)
        for value in grid_values
    ]
    penalty_sum = ZERO
    for modulus in range(2, n):
        largest_class_weight = -1
        # Explicitly enumerate every residue; do not use the author's
        # min(modulus,n-modulus) shortcut.
        for residue in range(modulus):
            members = range(residue, n, modulus)
            if len(members) < 2:
                continue
            total = sum(weights[index] for index in members)
            largest_class_weight = max(largest_class_weight, total)
        assert largest_class_weight >= 0
        excess_numerator = (
            modulus * largest_class_weight - n * denominator
        )
        if excess_numerator > 0:
            penalty_sum += F(excess_numerator, modulus * denominator)
    return F(sum(weights), n * denominator) - penalty_sum / n


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, help="Also write the JSON here.")
    args = parser.parse_args()

    area, positive_jumps = profile_integral_and_positive_jumps()
    assert area == F(2481, 2500)
    assert positive_jumps == F(274, 25)
    small_step_bound = area + positive_jumps * T0**2 / 8
    assert small_step_bound <= ONE

    knots, heights = build_majorant()
    integral, variation = integral_and_variation(knots, heights)
    assert len(knots) == 304
    assert integral <= F(68, 10000)
    assert variation <= F(201, 1000)

    finite_bounds = []
    for n in range(2, 400):
        bound = exact_finite_bound(n)
        assert bound >= TARGET, (n, fraction_string(bound))
        finite_bounds.append((n, bound))
    minimum = min(value for _, value in finite_bounds)
    minimizing_lengths = [n for n, value in finite_bounds if value == minimum]
    assert minimum == F(39893, 40500)
    assert minimizing_lengths == [9]

    coarse_tail = (
        area - positive_jumps / (8 * 400**2)
        - F(68, 10000) - F(201, 1000) / 400
    )
    exact_tail = (
        area - positive_jumps / (8 * 400**2)
        - integral - variation / 400
    )
    assert coarse_tail >= TARGET

    certificate_payload = "".join(
        fraction_string(t) + " " + fraction_string(q) + "\n"
        for t, q in zip(knots, heights)
    )
    finite_payload = "".join(
        str(n) + " " + fraction_string(value) + "\n"
        for n, value in finite_bounds
    )
    script_path = Path(__file__).resolve()
    result = {
        "status": "PASS",
        "arithmetic": "integers and fractions.Fraction; no float comparisons",
        "author_certificate_imported_or_executed": False,
        "profile_integral": fraction_string(area),
        "positive_slope_jump_sum": fraction_string(positive_jumps),
        "small_step_upper_bound": fraction_string(small_step_bound),
        "small_step_margin_below_one": fraction_string(ONE - small_step_bound),
        "knot_count_including_zero": len(knots),
        "knots_sha256": canonical_digest(knots),
        "knots_digest_encoding": "numerator/denominator followed by LF, ascending order",
        "majorant_sha256": hashlib.sha256(
            certificate_payload.encode("ascii")
        ).hexdigest(),
        "majorant_digest_encoding": "knot numerator/denominator, space, height numerator/denominator, LF",
        "majorant_integral": fraction_string(integral),
        "majorant_total_variation": fraction_string(variation),
        "majorant_endpoint_values": [
            fraction_string(heights[0]), fraction_string(heights[1]),
            fraction_string(heights[-1]),
        ],
        "finite_range": {"first": 2, "last": 399, "count": len(finite_bounds)},
        "finite_minimum_lower_bound": fraction_string(minimum),
        "finite_minimizing_lengths": minimizing_lengths,
        "finite_minimum_margin_above_target": fraction_string(minimum - TARGET),
        "finite_bounds_sha256": hashlib.sha256(
            finite_payload.encode("ascii")
        ).hexdigest(),
        "finite_bounds_digest_encoding": "n, space, bound numerator/denominator, LF",
        "large_n_start": 400,
        "large_n_coarse_lower_bound_at_start": fraction_string(coarse_tail),
        "large_n_coarse_margin_above_target": fraction_string(coarse_tail - TARGET),
        "large_n_exact_envelope_lower_bound_at_start": fraction_string(exact_tail),
        "large_n_exact_envelope_margin_above_target": fraction_string(exact_tail - TARGET),
        "target": fraction_string(TARGET),
        "script_sha256": hashlib.sha256(script_path.read_bytes()).hexdigest(),
    }
    rendered = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if args.output is not None:
        args.output.write_text(rendered, encoding="utf-8")
    print(rendered, end="")


if __name__ == "__main__":
    main()
