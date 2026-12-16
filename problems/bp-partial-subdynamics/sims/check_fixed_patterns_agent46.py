"""Exact independent checks for the fixed-pattern BP-subdynamics trichotomy.

Supports an analytic theorem; no finite search is used as an unbounded proof.
Enumerates every partial functional digraph on 1..5 labeled vertices, checks
constant equal-fiber gadgets and the activation permutation, and exercises the
one-irreversible-gate CRT compiler on representative branching/cyclic patterns.
Python standard library only.
"""

from collections import Counter
from itertools import product, permutations
from math import gcd, prod


def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, int(n ** 0.5) + 1))


def next_prime(n):
    n += 1
    while not is_prime(n):
        n += 1
    return n


def power_of_two_at_least(n):
    return 1 << (max(1, n) - 1).bit_length()


def cycle_lengths(successor):
    done = set()
    lengths = []
    for start in range(len(successor)):
        current = start
        path = {}
        while current is not None and current not in done and current not in path:
            path[current] = len(path)
            current = successor[current]
        if current in path:
            lengths.append(len(path) - path[current])
        done.update(path)
    return lengths


def fill_function(size, target_caps, prescribed):
    result = [None] * size
    remaining = dict(target_caps)
    for domain, target in prescribed.items():
        assert result[domain] is None
        result[domain] = target
        remaining[target] -= 1
        assert remaining[target] >= 0
    free = iter(index for index, value in enumerate(result) if value is None)
    for target, count in remaining.items():
        for _ in range(count):
            result[next(free)] = target
    assert next(free, None) is None
    assert all(value is not None for value in result)
    assert Counter(result) == Counter(target_caps)
    return tuple(result)


def gadget(successor):
    order = len(successor)
    degrees = Counter(target for target in successor if target is not None)
    assert degrees
    cyclic = bool(cycle_lengths(successor))
    if cyclic:
        q = next_prime(order)
        caps = {target: max(1, degrees[target]) for target in range(q)}
        size = power_of_two_at_least(sum(caps.values()))
        caps[0] += size - sum(caps.values())
        no_prescribed = {target: (target + 1) % q for target in range(q)}
        exclusion = ("cycle", q)
    else:
        r = max(degrees.values())
        size = power_of_two_at_least(r * (order + 1))
        image_count = (size + r - 1) // r
        images = sorted(degrees)
        for target in range(size):
            if len(images) == image_count:
                break
            if target not in degrees:
                images.append(target)
        assert len(images) == image_count and images[-1] not in degrees
        caps = {target: r for target in images}
        caps[images[-1]] = size - r * (image_count - 1)
        no_prescribed = {target: target for target in images}
        exclusion = ("indegree", r)

    no_map = fill_function(size, caps, no_prescribed)
    yes_map = fill_function(size, caps, {
        vertex: target for vertex, target in enumerate(successor) if target is not None
    })
    permutation = [None] * size
    for target in caps:
        left = [vertex for vertex in range(size) if yes_map[vertex] == target]
        right = [vertex for vertex in range(size) if no_map[vertex] == target]
        assert len(left) == len(right)
        for a, b in zip(left, right):
            permutation[a] = b
    assert sorted(permutation) == list(range(size))
    assert tuple(no_map[permutation[x]] for x in range(size)) == yes_map
    assert all(target is None or yes_map[vertex] == target
               for vertex, target in enumerate(successor))
    if cyclic:
        assert cycle_lengths(no_map) == [exclusion[1]]
        assert exclusion[1] > order
    else:
        nonself = Counter(no_map[x] for x in range(size) if no_map[x] != x)
        assert max(nonself.values(), default=0) <= exclusion[1] - 1
        assert all(no_map[no_map[x]] == no_map[x] for x in range(size))
    return no_map, yes_map, tuple(permutation), exclusion


def contains(pattern, function):
    # Explicit injective, non-induced edge embedding; used for tiny cases only.
    for image in permutations(range(len(function)), len(pattern)):
        if all(target is None or function[image[v]] == image[target]
               for v, target in enumerate(pattern)):
            return True
    return False


def check_gadgets():
    counts = Counter()
    tiny_embeddings = 0
    for order in range(1, 6):
        for pattern in product((None,) + tuple(range(order)), repeat=order):
            if all(target is None for target in pattern):
                continue
            no_map, yes_map, permutation, exclusion = gadget(pattern)
            counts[exclusion[0]] += 1
            counts["tag_states"] += len(no_map)
            if order <= 3:
                assert not contains(pattern, no_map)
                assert contains(pattern, yes_map)
                tiny_embeddings += 2
    return counts, tiny_embeddings


def clock_primes(excluded):
    primes = []
    candidate = 2
    while prod(primes) <= 8:
        if candidate != excluded and is_prime(candidate):
            primes.append(candidate)
        candidate += 1
    return tuple(primes)


def check_compiler():
    patterns = (
        (1, None),                         # one edge
        (1, 2, 3, None),                   # long path
        (2, 2, None),                      # pure collision fork
        (2, 2, 3, None),                   # fork then path
        (3, 3, 3, None),                   # three nonself predecessors
        (0,),                             # fixed point
        (0, 2, None),                      # fixed point plus independent edge
        (2, 2, None, 5, 5, None),          # disconnected branching forest
        (1, 0, 4, 4, None),               # cycle plus branching tree
    )
    stats = Counter()
    for pattern in patterns:
        h0, h1, v, exclusion = gadget(pattern)
        size = len(h0)
        vi = tuple(v.index(t) for t in range(size))
        excluded = exclusion[1] if exclusion[0] == "cycle" else None
        primes = clock_primes(excluded)
        period = prod(primes)
        assert period > 8
        assert excluded is None or gcd(period, excluded) == 1
        data_states = tuple(product(range(2), range(2), range(size)))

        for truth in (0, 1):
            def gate(state, position):
                y, a, tag = state
                if position == period - 1:
                    return y, a, h0[tag]
                if position in (0, 4):
                    a ^= (y == 0)
                elif position in (1, 3, 5, 7):
                    y ^= truth
                elif position == 2 and a and y:
                    tag = v[tag]
                elif position == 6 and a and y:
                    tag = vi[tag]
                return y, a, tag

            def cycle(state, start):
                for elapsed in range(period):
                    state = gate(state, (start + elapsed) % period)
                return state

            full_zero = {state: cycle(state, 0) for state in data_states}
            if truth == 0:
                assert all(full_zero[y, a, tag] == (y, a, h0[tag])
                           for y, a, tag in data_states)
            else:
                assert all(full_zero[0, 0, tag] == (0, 0, h1[tag]) for tag in range(size))

            prefix = {state: state for state in data_states}
            for phase in range(period):
                assert len(set(prefix.values())) == len(data_states)
                prefix_inverse = {value: key for key, value in prefix.items()}
                for state in data_states:
                    expected = prefix[full_zero[prefix_inverse[state]]]
                    assert cycle(state, phase) == expected
                    stats["phase_conjugacy_states"] += 1
                if phase != period - 1:
                    prefix = {state: gate(image, phase) for state, image in prefix.items()}

            for registers in product(*(range(1 << (p - 1).bit_length()) for p in primes)):
                if all(value < prime for value, prime in zip(registers, primes)):
                    continue
                new_registers = registers
                for _ in range(period):
                    new_registers = tuple((value + 1) % prime if value < prime else value
                                          for value, prime in zip(new_registers, primes))
                assert new_registers == registers
                for tag in range(size):
                    image = tag
                    for _ in range(period):
                        image = h0[image]
                    if exclusion[0] == "indegree":
                        assert image == h0[tag]
                    stats["invalid_clock_tag_cycles"] += 1
            power = tuple(range(size))
            for _ in range(period):
                power = tuple(h0[value] for value in power)
            if exclusion[0] == "cycle":
                assert cycle_lengths(power) == [excluded]
            stats["truth_pattern_instances"] += 1
    return stats


if __name__ == "__main__":
    gadgets, tiny = check_gadgets()
    print("acyclic fixed-pattern gadgets:", gadgets["indegree"])
    print("cyclic fixed-pattern gadgets:", gadgets["cycle"])
    print("gadget tag states:", gadgets["tag_states"])
    print("explicit tiny embedding decisions:", tiny)
    for key, value in check_compiler().items():
        print(key + ":", value)
    print("PASS")
