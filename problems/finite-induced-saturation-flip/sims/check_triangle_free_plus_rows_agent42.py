#!/usr/bin/env python3
"""Independent exact check of the first-layer trace/profile refinement.

A row differing from the base row on one F_2^2 plane is adjacent to y
exactly when its nonzero plane difference is orthogonal to y's mask.
Its trace on T_z is determined by the two masks on that plane where the
parity changes. Those two-column loss sets must be pairwise distinct.
"""

MASKS = (1, 2, 3)


def parity(value):
    return value.bit_count() & 1


def first_layer_differences(planes):
    """All nonzero one-plane differences agreeing with y on mask 1."""
    for plane in range(planes):
        for delta in MASKS:
            if plane == 0 and parity(delta & 1):
                continue
            yield plane, delta


def t_trace(planes, plane, delta):
    """Neighbors on T: one selected column per mask except y's mask (0,1)."""
    return frozenset(
        (p, mask)
        for p in range(planes)
        for mask in MASKS
        if (p, mask) != (0, 1) and (p != plane or not parity(delta & mask))
    )


def check_traces(t):
    planes, q = 2 * t, 6 * t
    rows = list(first_layer_differences(planes))
    assert len(rows) == q - 2, (t, len(rows), q - 2)
    traces = [t_trace(planes, plane, delta) for plane, delta in rows]
    assert all(len(trace) == q - 3 for trace in traces), (t, [len(x) for x in traces])
    assert len(set(traces)) == q - 2, (t, rows, traces)
    assert q * (q - 2) % 3 == 0


def check_profile_capacity(q):
    """Exhaust every D-profile with degree <= q-3."""
    for profile in range(1 << q):
        d = profile.bit_count()
        if d > q - 3:
            continue
        compatible = [z for z in range(q) if d - ((profile >> z) & 1) == q - 3]
        assert len(compatible) <= 3, (q, profile, d, compatible)
        assert bool(compatible) == (d == q - 3), (q, profile, d, compatible)
        if d == q - 3:
            assert len(compatible) == 3, (q, profile, compatible)


def main():
    for t in range(2, 101):
        check_traces(t)
    for q in (12, 18):
        check_profile_capacity(q)
    print("PASS: q-2 distinct first-layer T-traces for t=2..100; exact 3-occurrence profile capacity for q=12,18")


if __name__ == "__main__":
    main()
