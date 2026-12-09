"""Exact all-phase checks of exponential BP fiber amplification.

Tests the entire data map at EVERY valid starting phase using independently
composed prefix/suffix tables of the literal repeated word. The expected
conjugacy uses only a short reversible prefix of ONE block. Clock register
permutations are separately powered and every encoded clock tuple is checked.
No author code or external library is used.
"""

from collections import Counter
from itertools import product
from math import prod


def primes_until_above(bound):
    primes = []
    candidate = 2
    while prod(primes) <= bound:
        if all(candidate % divisor for divisor in range(2, int(candidate ** 0.5) + 1)):
            primes.append(candidate)
        candidate += 1
    return tuple(primes)


def compose(left, right):
    return tuple(left[value] for value in right)


def power(function, exponent):
    result = tuple(range(len(function)))
    base = function
    while exponent:
        if exponent & 1:
            result = compose(base, result)
        base = compose(base, base)
        exponent >>= 1
    return result


def fiber_max(function):
    return max(Counter(function).values())


def check(k, truth):
    tags = 1 << k
    assert tags >= 4
    data_count = 4 * tags
    identity = tuple(range(data_count))
    block_length = 9  # m=0 reversible word length8, then H.
    occupied = tags * block_length
    primes = primes_until_above(occupied)
    period = prod(primes)

    def gate(state, position):
        ya, tag = divmod(state, tags)
        y, a = divmod(ya, 2)
        if position == 8:
            if tag == 1:
                tag = 0
        elif position in (0, 4):
            a ^= (y == 0)
        elif position in (1, 3, 5, 7):
            y ^= truth
        elif position == 2 and a and y:
            tag = (tag + 1) % tags
        elif position == 6 and a and y:
            tag = (tag - 1) % tags
        return (2 * y + a) * tags + tag

    short_gates = tuple(tuple(gate(state, offset) for state in identity)
                        for offset in range(block_length))
    for offset in range(8):
        assert len(set(short_gates[offset])) == data_count
    h = short_gates[8]
    assert compose(h, h) == h and fiber_max(h) == 2

    short_prefix = [identity]
    for offset in range(8):
        short_prefix.append(compose(short_gates[offset], short_prefix[-1]))
    inverses = []
    for prefix in short_prefix:
        inverse = [0] * data_count
        for state, image in enumerate(prefix):
            inverse[image] = state
        assert len(set(prefix)) == data_count
        inverses.append(tuple(inverse))
    w = short_prefix[8]
    if not truth:
        assert w == identity
    g = compose(h, w)
    g_power = power(g, tags)
    assert fiber_max(g_power) == (tags if truth else 2)
    if truth:
        assert all(g_power[tag] == 0 for tag in range(tags))
        inverse_slice = tuple(g[tags + tag] - tags for tag in range(tags))
        powered_inverse_slice = tuple(g_power[tags + tag] - tags for tag in range(tags))
        assert inverse_slice == powered_inverse_slice
        assert fiber_max(inverse_slice) == 2

    def literal_phase_gate(phase):
        return short_gates[phase % block_length] if phase < occupied else identity

    # These are literal products of all scheduled data gates, without using
    # the proposed short-prefix conjugacy or assuming full prefixes invertible.
    prefix = [identity]
    for phase in range(period):
        prefix.append(compose(literal_phase_gate(phase), prefix[-1]))
    assert prefix[-1] == g_power
    suffix = [None] * (period + 1)
    suffix[-1] = identity
    for phase in range(period - 1, -1, -1):
        suffix[phase] = compose(suffix[phase + 1], literal_phase_gate(phase))

    for phase in range(period):
        actual = compose(prefix[phase], suffix[phase])
        offset = phase % block_length if phase < occupied else 0
        expected = compose(short_prefix[offset], compose(g_power, inverses[offset]))
        assert actual == expected
        assert fiber_max(actual) == (tags if truth else 2)

    # Fully check every valid/invalid clock encoding. Each register transition
    # is independently represented as a table and raised to the full period.
    widths = tuple((prime - 1).bit_length() for prime in primes)
    clock_maps = []
    for prime, width in zip(primes, widths):
        transition = tuple((value + 1) % prime if value < prime else value
                           for value in range(1 << width))
        assert len(set(transition)) == len(transition)
        assert power(transition, period) == tuple(range(len(transition)))
        clock_maps.append(transition)
    idempotent_full = power(h, period)
    assert idempotent_full == h
    coefficients = tuple((period // prime) * pow(period // prime, -1, prime)
                         for prime in primes)
    phases_seen = set()
    invalid = 0
    for registers in product(*(range(1 << width) for width in widths)):
        valid = all(value < prime for value, prime in zip(registers, primes))
        successor = tuple(transition[value] for transition, value in zip(clock_maps, registers))
        assert valid == all(value < prime for value, prime in zip(successor, primes))
        if valid:
            phase = sum(value * coefficient for value, coefficient in zip(registers, coefficients)) % period
            successor_phase = sum(value * coefficient for value, coefficient in zip(successor, coefficients)) % period
            assert successor_phase == (phase + 1) % period
            phases_seen.add(phase)
        else:
            invalid += 1
            assert fiber_max(idempotent_full) == 2
    assert phases_seen == set(range(period))
    return {
        "valid_phase_data_states": period * data_count,
        "encoded_clock_states": prod(1 << width for width in widths),
        "invalid_clock_states": invalid,
        "literal_word_gates": period,
        "tag_states": tags,
    }


if __name__ == "__main__":
    total = Counter()
    instances = 0
    for k in range(2, 9):
        for truth in (0, 1):
            result = check(k, truth)
            total.update(result)
            instances += 1
        print("k=" + str(k) + ": sharp maxima 2 / " + str(1 << k) + " PASS")
    print("truth/width instances:", instances)
    for name in sorted(total):
        print(name + ":", total[name])
    print("PASS")
