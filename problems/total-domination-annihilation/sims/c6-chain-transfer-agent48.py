#!/usr/bin/env python3
"""Exact transfer proof for chains of C6 blocks with adjacent shared vertices."""
from itertools import product

INF = 10**9
STATES = [(0, 0), (0, 1), (1, 0), (1, 1)]


def cycle_adj():
    adj = [set() for _ in range(6)]
    for i in range(6):
        adj[i].add((i + 1) % 6)
        adj[(i + 1) % 6].add(i)
    return adj


def first_vector():
    adj = cycle_adj()
    ans = [INF] * 4
    for x in (0, 1):
        for mask in range(32):
            chosen = ({0} if x else set()) | {
                j + 1 for j in range(5) if mask >> j & 1
            }
            if any(not (adj[v] & chosen) for v in range(1, 6)):
                continue
            d = int(bool(adj[0] & chosen))
            i = STATES.index((x, d))
            ans[i] = min(ans[i], len(chosen))
    return ans


def middle_matrix():
    adj = cycle_adj()
    ans = [[INF] * 4 for _ in range(4)]
    internal = (2, 3, 4, 5)
    for xL, dL, xR in product((0, 1), repeat=3):
        for mask in range(16):
            chosen = set()
            if xL:
                chosen.add(0)
            if xR:
                chosen.add(1)
            chosen |= {
                internal[j] for j in range(4) if mask >> j & 1
            }
            if any(not (adj[v] & chosen) for v in internal):
                continue
            if not (dL or (adj[0] & chosen)):
                continue
            dR = int(bool(adj[1] & chosen))
            i = STATES.index((xL, dL))
            j = STATES.index((xR, dR))
            ans[i][j] = min(ans[i][j], mask.bit_count() + xR)
    return ans


def last_vector():
    adj = cycle_adj()
    ans = [INF] * 4
    for xL, dL in product((0, 1), repeat=2):
        for mask in range(32):
            chosen = ({0} if xL else set()) | {
                j + 1 for j in range(5) if mask >> j & 1
            }
            if any(not (adj[v] & chosen) for v in range(1, 6)):
                continue
            if not (dL or (adj[0] & chosen)):
                continue
            i = STATES.index((xL, dL))
            ans[i] = min(ans[i], mask.bit_count())
    return ans


def minplus_step(vector, matrix):
    return [
        min(vector[i] + matrix[i][j] for i in range(4))
        for j in range(4)
    ]


def main():
    first = first_vector()
    transfer = middle_matrix()
    last = last_vector()
    assert first == [3, 4, 3, 4]
    assert transfer == [
        [3, 4, 3, 4],
        [2, 3, 3, 4],
        [INF, 3, INF, 3],
        [INF, 2, INF, 3],
    ]
    assert last == [4, 3, 3, 2]

    vector = first[:]
    for _ in range(4):
        vector = minplus_step(vector, transfer)
    assert vector == [value + 10 for value in first]

    vector = first[:]
    values = {}
    for k in range(2, 31):
        values[k] = min(vector[i] + last[i] for i in range(4))
        vector = minplus_step(vector, transfer)
    assert [values[k] for k in range(2, 6)] == [6, 8, 11, 14]
    for k in range(2, 27):
        assert values[k + 4] == values[k] + 10
        assert values[k] < 3 * k + 1
    print("first", first)
    print("middle")
    for row in transfer:
        print(row)
    print("last", last)
    print("PASS: gamma_t(k+4)=gamma_t(k)+10; bases k=2..5 are 6,8,11,14.")


if __name__ == "__main__":
    main()
