"""Independent forward-state exact check of Agent 12's three-hub witness.

This propagates probability mass and two accepted-edge flags forward through
Kruskal's process, rather than using the backward conditional recursion in
mst_exact.py. Uses only Python's standard library.
"""
from collections import defaultdict
from fractions import Fraction as F


def canonical(partition):
    labels = {}
    return tuple(labels.setdefault(block, len(labels)) for block in partition)


def forward(k, marked_rate, hub_rate):
    n = k + 4
    edges = (
        [(0, 1, F(marked_rate)), (2, 3, F(marked_rate))]
        + [
            (i, j, F(hub_rate))
            for i in range(4)
            for j in range(4, n)
        ]
    )
    states = {(tuple(range(n)), 0): F(1)}
    for block_count in range(n, 1, -1):
        next_states = defaultdict(F)
        for (partition, mask), mass in list(states.items()):
            if len(set(partition)) != block_count:
                continue
            crossing = [
                (index, i, j, rate)
                for index, (i, j, rate) in enumerate(edges)
                if partition[i] != partition[j]
            ]
            denominator = sum(rate for _, _, _, rate in crossing)
            for edge_index, i, j, rate in crossing:
                merged = canonical(
                    tuple(
                        partition[i] if vertex == partition[j] else vertex
                        for vertex in partition
                    )
                )
                next_mask = mask
                if edge_index == 0:
                    next_mask |= 1
                if edge_index == 1:
                    next_mask |= 2
                next_states[(merged, next_mask)] += mass * rate / denominator
        states.update(next_states)

    final = [
        (mask, mass)
        for (partition, mask), mass in states.items()
        if len(set(partition)) == 1
    ]
    marginal_e = sum(mass for mask, mass in final if mask & 1)
    marginal_f = sum(mass for mask, mass in final if mask & 2)
    joint = sum(mass for mask, mass in final if mask == 3)
    return marginal_e, marginal_f, joint, len(states)


if __name__ == "__main__":
    A, B, J, state_count = forward(3, 338737, 250000)
    ratio = J / (A * B)
    assert sum(mass for _, mass in final) == 1
    assert A == B == F(
        61411297517143580815758178681427865850755043993413352637412354230349071,
        122795459170429935064285641876073266310531207107649741138271979230349071,
    )
    assert J == F(
        98165737126121588162851143798577645472124641487150225540003239578368384735847863243887263,
        390550245340101205684483128834279067725761874234325902440875005226712346120843113243887263,
    )
    assert ratio == F(
        4855564111892455956092805516368768877596556949812351015397642671384843161567924095632796354092569469632672479793827082746421293752083,
        4831573690261450236194983360788841677454755224334976325333964271807293154511299928512650261025206842720195917293827082746421293752083,
    )
    assert state_count == 756
    print("PASS: independent forward DP", ratio, float(ratio), "states", state_count)
