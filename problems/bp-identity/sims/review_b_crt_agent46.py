"""Independent exact regression of the BP-Identity CRT schedule compiler.

This is supporting finite evidence, not the proof of uniform polynomial size.
It uses no author code.  The data word consists of three arbitrary permutations
of two bits.  Boolean local functions implement two clock registers (2,3),
three word slots, and three identity slots.  All encodings, including 3 in the
mod-3 register, are covered.  A second check explicitly updates the selected
coordinate of each ordered dummy block from the OLD state.
"""

from itertools import permutations, product


PERMS = tuple(permutations(range(4)))
ID = tuple(range(4))


def compiled_active(old, word):
    # Bit positions: r, c0, c1, d0, d1.  No CRT/modulo implementation is used
    # here: the clock and phase selectors are literal Boolean functions.
    r = old & 1
    c0 = (old >> 1) & 1
    c1 = (old >> 2) & 1
    d0 = (old >> 3) & 1
    d1 = (old >> 4) & 1
    nr = 1 ^ r
    nc0 = 1 ^ c0 ^ c1
    nc1 = c0
    selector = (
        (1 ^ r) & (1 ^ c0) & (1 ^ c1),
        r & c0 & (1 ^ c1),
        (1 ^ r) & (1 ^ c0) & c1,
    )
    outside = 1 ^ (selector[0] | selector[1] | selector[2])
    # Implement each local data function by a DNF, evaluated independently.
    # Every old data encoding enables exactly one data minterm.
    data_minterms = (
        (1 ^ d0) & (1 ^ d1),
        d0 & (1 ^ d1),
        (1 ^ d0) & d1,
        d0 & d1,
    )
    out_bits = []
    for bit, old_bit in enumerate((d0, d1)):
        result = outside & old_bit
        for gate_index in range(3):
            gate_result = 0
            for value in range(4):
                gate_result |= data_minterms[value] & ((word[gate_index][value] >> bit) & 1)
            result |= selector[gate_index] & gate_result
        out_bits.append(result)
    return nr | (nc0 << 1) | (nc1 << 2) | (out_bits[0] << 3) | (out_bits[1] << 4)


def specification_active(old, word):
    r, c, data = old & 1, (old >> 1) & 3, old >> 3
    if c < 3:
        phase = (3 * r + 4 * c) % 6
        if phase < 3:
            data = word[phase][data]
        c = (c + 1) % 3
    return (1 - r) | (c << 1) | (data << 3)


def composed(word):
    return tuple(word[2][word[1][word[0][data]]] for data in range(4))


def run():
    word_count = state_steps = rotated_states = invalid_states = 0
    identity_words = 0
    for word in product(PERMS, repeat=3):
        transition = tuple(compiled_active(state, word) for state in range(32))
        assert len(set(transition)) == 32, "A substep must permute all encodings"
        assert transition == tuple(specification_active(state, word) for state in range(32))
        full = []
        zero_product = composed(word)
        for initial in range(32):
            final = initial
            for _ in range(6):
                final = transition[final]
                state_steps += 1
            full.append(final)
            assert (final & 7) == (initial & 7), "Every encoded clock returns"
            r, c, data = initial & 1, (initial >> 1) & 3, initial >> 3
            if c == 3:
                assert final == initial, "Invalid encoding must freeze the data"
                invalid_states += 1
                continue
            phase = (3 * r + 4 * c) % 6
            rotated = data
            for t in range(phase, phase + 6):
                gate = t % 6
                if gate < 3:
                    rotated = word[gate][rotated]
            assert final >> 3 == rotated
            rotated_states += 1
            if phase == 0:
                assert final >> 3 == zero_product[data]
        full_identity = full == list(range(32))
        assert full_identity == (zero_product == ID)
        identity_words += full_identity
        word_count += 1

    # Full ten-coordinate Boolean automata network.  Ordered dummy blocks are
    # (5,6) and (7,8,9); bits 0..4 are singleton ordered blocks.  Enumerate all
    # 32 dummy bit patterns as well as every active state and every substep.
    elementary = (ID, (1, 0, 2, 3), (0, 2, 1, 3), (0, 1, 3, 2))
    schedule_checks = 0
    for word in product(elementary, repeat=3):
        active = tuple(compiled_active(state, word) for state in range(32))
        for old in range(1 << 10):
            expected = (old & ~31) | active[old & 31]
            local_outputs = [(active[old & 31] >> bit) & 1 for bit in range(5)]
            local_outputs += [(old >> bit) & 1 for bit in range(5, 10)]
            for time in range(6):
                selected = (0, 1, 2, 3, 4, 5 + time % 2, 7 + time % 3)
                new = old
                for bit in selected:
                    new = (new & ~(1 << bit)) | (local_outputs[bit] << bit)
                assert new == expected, "All six scheduled substeps must agree"
                schedule_checks += 1

    print("permutation words:", word_count)
    print("identity words:", identity_words)
    print("exact active state steps:", state_steps)
    print("valid phase/input cycles:", rotated_states)
    print("invalid encoding/input cycles:", invalid_states)
    print("full ten-coordinate schedule checks:", schedule_checks)
    print("PASS")


if __name__ == "__main__":
    run()
