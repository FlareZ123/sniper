"""Finite exact check of the BP maximum-fiber threshold construction.

Every clock encoding and every data state is tested, for both QBF truth values.
The main evaluator is the exact m=0 instance (one reversible output-bit gate).
Two adjacent idempotent tag maps occupy phases28,29 of the CRT period30.
Sharp gadgets give max fiber r-1 versus r. Optional two-large-fiber gadgets
give r-1 versus 2(r-1). This supports, rather than replaces, the analytic proof.
"""

from collections import Counter
from itertools import permutations


PERIOD = 30
CLOCK_COUNT = 64


def max_fiber(function):
    return max(Counter(function).values())


def tag_gadget(threshold, doubling=False):
    small = threshold - 1
    assert small >= 2
    need = 2 * small if doubling else threshold
    size = 1 << (max(8, need) - 1).bit_length()
    h = list(range(size))
    for tag in range(small):
        h[tag] = 0
    if doubling:
        for tag in range(small, 2 * small):
            h[tag] = small
    v = list(range(size))
    v[1], v[small] = v[small], v[1]
    assert all(h[h[tag]] == h[tag] for tag in range(size))
    assert max_fiber(h) == small
    sandwich = tuple(h[v[h[tag]]] for tag in range(size))
    large = 2 * small if doubling else threshold
    assert max_fiber(sandwich) == large
    return tuple(h), tuple(v), large


def clock_table():
    result = []
    for clock in range(CLOCK_COUNT):
        residues = (clock & 1, (clock >> 1) & 3, (clock >> 3) & 7)
        valid = all(value < prime for value, prime in zip(residues, (2, 3, 5)))
        phase = (15 * residues[0] + 10 * residues[1] + 6 * residues[2]) % PERIOD if valid else None
        new = tuple((value + 1) % prime if value < prime else value
                    for value, prime in zip(residues, (2, 3, 5)))
        successor = new[0] | (new[1] << 1) | (new[2] << 3)
        result.append((phase, successor))
    assert len({successor for _, successor in result}) == CLOCK_COUNT
    assert sorted(phase for phase, _ in result if phase is not None) == list(range(PERIOD))
    for clock in range(CLOCK_COUNT):
        final = clock
        for _ in range(PERIOD):
            final = result[final][1]
        assert final == clock
    return result


CLOCK = clock_table()


def check_instance(threshold, truth, doubling=False):
    h, v, large = tag_gadget(threshold, doubling)
    tags = len(h)
    data_count = 4 * tags
    state_count = CLOCK_COUNT * data_count

    def step(state):
        clock, data = divmod(state, data_count)
        ya, tag = divmod(data, tags)
        y, a = divmod(ya, 2)
        phase, next_clock = CLOCK[clock]
        # Every operation below uses OLD phase and data coordinates.
        if phase is None or phase in (PERIOD - 2, PERIOD - 1):
            tag = h[tag]
        elif phase in (0, 4):
            a ^= (y == 0)
        elif phase in (1, 3, 5, 7):
            y ^= truth
        elif phase in (2, 6) and a and y:
            # V is its own inverse, so B and B^-1 use the same tag map.
            tag = v[tag]
        return next_clock * data_count + (2 * y + a) * tags + tag

    single = tuple(step(state) for state in range(state_count))
    assert max_fiber(single) == threshold - 1
    full = tuple(range(state_count))
    for _ in range(PERIOD):
        full = tuple(single[state] for state in full)
    expected = large if truth else threshold - 1
    assert max_fiber(full) == expected
    for state, image in enumerate(full):
        assert image // data_count == state // data_count
    for clock, (phase, _) in enumerate(CLOCK):
        block = full[clock * data_count:(clock + 1) * data_count]
        expect_block = large if truth and phase == PERIOD - 1 else threshold - 1
        assert max_fiber(block) == expect_block
    return state_count, Counter(Counter(full).values())


if __name__ == "__main__":
    total_states = 0
    instances = 0
    for threshold in range(3, 11):
        for truth in (0, 1):
            states, profile = check_instance(threshold, truth)
            total_states += states
            instances += 1
            if threshold == 3:
                print("r=3 truth=" + str(truth) + " full-fiber profile:", dict(sorted(profile.items())))
    print("sharp threshold instances:", instances)
    print("complete initial states:", total_states)
    print("complete substep evaluations:", PERIOD * total_states)
    extra_states = 0
    for threshold in (3, 5, 8):
        for truth in (0, 1):
            states, _ = check_instance(threshold, truth, doubling=True)
            extra_states += states
    print("doubling variant initial states:", extra_states)
    # When H has maximum fiber1 it is bijective, so H V H cannot collide.
    identity = tuple(range(4))
    for v in permutations(range(4)):
        assert max_fiber(tuple(identity[v[identity[tag]]] for tag in range(4))) == 1
    print("r=2 permutation boundary checks:", 24)
    print("PASS")
