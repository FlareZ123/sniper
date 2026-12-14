#!/usr/bin/env python3
"""Exhaustive small-state diagnostic for streamed_ferrers43.cpp.

For every listed parameter configuration, enumerate every literal FIFO queue
of length at most t, compare the implementation's initial projected minima
with the concrete minimum, then compare one arbitrary signed row transfer
against the minimum over all concrete queues in each projected class.
"""
import itertools as it
import subprocess
import sys

CAP = 32760
EXE = sys.argv[1] if len(sys.argv) > 1 else "./stream43-oracle"


def check(n, t, L, K, B, K1, board, sign, A, D):
    def project(q):
        visible = [(x, i) for i, x in enumerate(q) if x < L]
        age_mask = sum(1 << i for x, i in visible)
        site_mask = sum(1 << x for x, i in visible)
        b = len(visible)
        age_rank = {age: j for j, age in enumerate(sorted(i for x, i in visible))}
        k = max(min(K, b), min(b, (site_mask & ((1 << B) - 1)).bit_count() + K1))
        unused = set(range(b))
        code = 0
        for j, (_, age) in enumerate(sorted(visible)):
            a = age_rank[age]
            threshold = b if j < k else min(b, board[min(j, len(board) - 1)])
            z = a if a < threshold else max(unused)
            assert z in unused
            unused.remove(z)
            code |= z << (4 * j)
        return len(q), age_mask, site_mask, code

    states = {}
    for p in range(t + 1):
        for q in it.permutations(range(n), p):
            states.setdefault(project(q), []).append(q)
    keys = sorted(states)
    index = {key: i for i, key in enumerate(keys)}
    args = [
        EXE, *map(str, (n, t, L, K, B, K1)), ",".join(map(str, board)),
        *map(str, (sign, A, D, 1)),
    ]
    output = subprocess.run(
        args, check=True, text=True, capture_output=True,
        env={"OMP_NUM_THREADS": "1"},
    ).stdout.splitlines()
    initial, arbitrary, transferred = [
        list(map(int, line.split())) for line in output[1:4]
    ]
    assert len(initial) == len(keys) == len(arbitrary) == len(transferred), args
    scale = max(1, A, abs(A - D * t))

    for i, key in enumerate(keys):
        actual_initial = min(
            CAP * sign * (A - D * next(x for x in range(n) if x not in q)) // scale
            for q in states[key]
        )
        assert actual_initial == initial[i], ("initial", args, key, actual_initial, initial[i])

        def literal_row(q):
            occupied = set(q)
            total = 0
            for y in range(n):
                x = y
                while x >= 0 and x in occupied:
                    x -= 1
                if x >= 0:
                    successor = (q + (x,))[-t:]
                    total += arbitrary[index[project(successor)]]
            return total // n

        actual_transfer = min(literal_row(q) for q in states[key])
        assert actual_transfer == transferred[i], (
            "transfer", args, key, actual_transfer, transferred[i]
        )
    return len(keys), sum(map(len, states.values()))


def main():
    configurations = rows = queues = 0
    for t in (1, 2):
        for L in (1, 2, 3):
            for n in range(max(t + 1, L + 1), L + 4):
                for K in range(t + 1):
                    for B in range(L + 1):
                        for K1 in range(t + 1):
                            boards = [(v,) for v in range(t + 1)]
                            boards += [
                                (a, b)
                                for a in range(t + 1)
                                for b in range(a + 1)
                            ]
                            for board in boards:
                                sign = 1 if configurations % 2 == 0 else -1
                                k, q = check(n, t, L, K, B, K1, board, sign, 3, 7)
                                configurations += 1
                                rows += k
                                queues += q
    print(
        "PASS", configurations, "configurations;",
        rows, "projected rows;", queues, "literal queues",
    )


if __content__ := "__name__" == "__main__":
    main()
