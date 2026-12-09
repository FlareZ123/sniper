"""Independent exact supporting checks for the scoped Agent26 compiler review.

No author implementation is imported. Finite checks are diagnostics; the report
supplies the general proof. Run with ordinary Python 3, no dependencies.
"""

from collections import Counter
import json


def expand(m, quantifiers, depth=0, target=None):
    if target is None:
        target = 3*m
    if depth == m:
        return [("matrix", target)]
    f0, f1 = m+2*depth, m+2*depth+1
    left = expand(m, quantifiers, depth+1, f0)
    right = expand(m, quantifiers, depth+1, f1)
    flip = ("not", depth)
    combine = ("combine", target, f0, f1, quantifiers[depth])
    return left+[flip]+right+[combine]+right[::-1]+[flip]+left[::-1]


def select(m, quantifiers, index):
    """Iterative random accessor, independent of the expanded list traversal."""
    if not 0 <= index < 2*4**m-1:
        raise IndexError(index)
    depth, target = 0, 3*m
    while depth < m:
        length = 2*4**(m-depth-1)-1
        f0, f1 = m+2*depth, m+2*depth+1
        if index < length:
            target = f0
        elif index == length or index == 3*length+2:
            return ("not", depth)
        elif index < 2*length+1:
            target, index = f1, index-length-1
        elif index == 2*length+1:
            return ("combine", target, f0, f1, quantifiers[depth])
        elif index < 3*length+2:
            target, index = f1, 3*length+1-index
        else:
            target, index = f0, 4*length+2-index
        depth += 1
    assert index == 0
    return ("matrix", target)


def apply_gate(state, gate, m, matrix):
    kind, target = gate[:2]
    if kind == "matrix":
        assert target >= m
        control = (matrix >> (state & ((1 << m)-1))) & 1
    elif kind == "not":
        control = 1
    else:
        _, _, f0, f1, existential = gate
        assert len({target, f0, f1}) == 3
        b0, b1 = (state >> f0) & 1, (state >> f1) & 1
        control = (b0 | b1) if existential else (b0 & b1)
    return state ^ (control << target)


def apply_word(state, word, m, matrix):
    for gate in word:
        state = apply_gate(state, gate, m, matrix)
    return state


def truth(m, quantifiers, matrix, depth=0, assignment=0):
    if depth == m:
        return (matrix >> assignment) & 1
    left = truth(m, quantifiers, matrix, depth+1, assignment)
    right = truth(m, quantifiers, matrix, depth+1, assignment | (1 << depth))
    return (left | right) if quantifiers[depth] else (left & right)


# Deliberately noninvolutory tag permutation, with cycles of lengths 3 and 5.
V = (1, 2, 0, 4, 5, 6, 7, 3)
VI = tuple(V.index(t) for t in range(8))


def isolate(y, a, tag, permutation, inverse, output):
    a ^= int(y == 0)
    y = permutation[y]
    if a and ((y >> output) & 1):
        tag = V[tag]
    y = inverse[y]
    a ^= int(y == 0)
    y = permutation[y]
    if a and ((y >> output) & 1):
        tag = VI[tag]
    y = inverse[y]
    return y, a, tag


def main():
    counts = Counter()
    for m in range(6):
        for qbits in range(1 << m):
            quantifiers = tuple((qbits >> i) & 1 for i in range(m))
            word = expand(m, quantifiers)
            assert len(word) == 2*4**m-1
            for index, gate in enumerate(word):
                assert select(m, quantifiers, index) == gate
                assert select(m, quantifiers, len(word)-1-index) == word[::-1][index]
                counts['indexed_gates'] += 1

    for m in range(4):
        matrices = range(1 << (1 << m)) if m <= 2 else (0, 255, 1, 128, 150, 232, 170, 202)
        for qbits in range(1 << m):
            quantifiers = tuple((qbits >> i) & 1 for i in range(m))
            word = expand(m, quantifiers)
            for matrix in matrices:
                permutation = [apply_word(y, word, m, matrix) for y in range(1 << (3*m+1))]
                assert len(set(permutation)) == len(permutation)
                inverse = [0]*len(permutation)
                for y, z in enumerate(permutation):
                    inverse[z] = y
                    assert apply_word(z, word[::-1], m, matrix) == y
                    counts['dirty_evaluator_states'] += 1
                for depth in range(m+1):
                    targets = (3*m,) if depth == 0 else (m+2*(depth-1), m+2*(depth-1)+1)
                    for target in targets:
                        child = expand(m, quantifiers, depth, target)
                        for prefix in range(1 << depth):
                            expected = truth(m, quantifiers, matrix, depth, prefix)
                            for initial_target in (0, 1):
                                start = prefix | (initial_target << target)
                                assert apply_word(start, child, m, matrix) == start ^ (expected << target)
                                counts['clean_suffix_cases'] += 1
                e0 = truth(m, quantifiers, matrix)
                assert ((permutation[0] >> (3*m)) & 1) == e0
                for y in range(len(permutation)):
                    for a in (0, 1):
                        e = (permutation[y] >> (3*m)) & 1
                        exponent = (((a ^ int(y == 0))-a)*e)
                        for tag in range(8):
                            expected_tag = V[tag] if exponent == 1 else VI[tag] if exponent == -1 else tag
                            assert isolate(y, a, tag, permutation, inverse, 3*m) == (y, a, expected_tag)
                            if not e0:
                                assert expected_tag == tag
                            if e0 and y == 0 and a == 0:
                                assert expected_tag == V[tag]
                            counts['dirty_commutator_states'] += 1

    # Complete clock cycles for the m=0 word (M=8), primes 3 and 5, L=15.
    # Larger-than-M coprime clocks suffice for the compiler identity tested here.
    period = 15
    for matrix in (0, 1):
        def word_gate(data, index, backwards=False):
            y, a, tag = data
            # A,U,B,U^-1,A,U,B^-1,U^-1 in this one-gate evaluator.
            if index in (0, 4):
                a ^= int(y == 0)
            elif index in (1, 3, 5, 7):
                y ^= matrix
            elif a and y:
                use_inverse = (index == 6) ^ backwards
                tag = VI[tag] if use_inverse else V[tag]
            return y, a, tag
        for tag_map in (
            tuple(2*(t//2) for t in range(8)),
            tuple((t+1) % 7 if t < 7 else 0 for t in range(8)),
        ):
            def gate(data, phase):
                if phase < 8:
                    return word_gate(data, phase)
                if phase == period-1:
                    y, a, tag = data
                    return y, a, tag_map[tag]
                return data
            def full(data, phase):
                for offset in range(period):
                    data = gate(data, (phase+offset) % period)
                return data
            for c3 in range(4):
                for c5 in range(8):
                    valid = c3 < 3 and c5 < 5
                    phase = next((t for t in range(period) if t % 3 == c3 and t % 5 == c5), None)
                    for y in (0, 1):
                        for a in (0, 1):
                            for tag in range(8):
                                data = start = (y, a, tag)
                                cc3, cc5 = c3, c5
                                for _ in range(period):
                                    if valid:
                                        old_phase = next(t for t in range(period) if t % 3 == cc3 and t % 5 == cc5)
                                        data = gate(data, old_phase)
                                    else:
                                        data = data[0], data[1], tag_map[data[2]]
                                    cc3 = (cc3+1) % 3 if cc3 < 3 else cc3
                                    cc5 = (cc5+1) % 5 if cc5 < 5 else cc5
                                assert (cc3, cc5) == (c3, c5)
                                if valid:
                                    prefix_inverse = start
                                    for t in reversed(range(min(phase, 8))):
                                        prefix_inverse = word_gate(prefix_inverse, t, backwards=True)
                                    conjugate = full(prefix_inverse, 0)
                                    for t in range(min(phase, 8)):
                                        conjugate = word_gate(conjugate, t)
                                    assert data == full(start, phase) == conjugate
                                    counts['valid_clock_conjugacies'] += 1
                                else:
                                    expected_tag = tag
                                    for _ in range(period):
                                        expected_tag = tag_map[expected_tag]
                                    assert data == (y, a, expected_tag)
                                    counts['invalid_clock_states'] += 1
    print(json.dumps({'status': 'PASS', 'counts': dict(counts)}, indent=2))


if __name__ == '__main__':
    main()
