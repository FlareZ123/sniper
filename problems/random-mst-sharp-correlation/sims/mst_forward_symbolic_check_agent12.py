"""Independent forward symbolic DP for the symmetric three-hub family.

Requires SymPy. Unlike mst_symbolic_three_hub.py, this propagates probability
mass forward on (partition, accepted-marked-edge-mask) states. It independently
recovers the exact rational pair ratio R(x).
"""
from collections import defaultdict

import sympy as sp

x = sp.symbols("x", positive=True)
n = 7
edges = [(0, 1, x), (2, 3, x)] + [
    (i, j, sp.Integer(1)) for i in range(4) for j in range(4, n)
]


def canonical(partition):
    labels = {}
    return tuple(labels.setdefault(block, len(labels)) for block in partition)


states = {(tuple(range(n)), 0): sp.Integer(1)}
for block_count in range(n, 1, -1):
    next_states = defaultdict(lambda: sp.Integer(0))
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
    for state, probability in next_states.items():
        states[state] = sp.cancel(probability)

final = [
    (mask, probability)
    for (partition, mask), probability in states.items()
    if len(set(partition)) == 1
]
A = sp.cancel(sum(probability for mask, probability in final if mask & 1))
B = sp.cancel(sum(probability for mask, probability in final if mask & 2))
J = sp.cancel(sum(probability for mask, probability in final if mask == 3))
R = sp.cancel(J / (A * B))
assert sp.cancel(sum(probability for _, probability in final) - 1) == 0

P13 = (
    8*x**13 + 764*x**12 + 33470*x**11 + 891117*x**10
    + 16087464*x**9 + 207798981*x**8 + 1972996972*x**7
    + 13918155967*x**6 + 72818408416*x**5 + 278613325875*x**4
    + 756688654278*x**3 + 1379787496416*x**2
    + 1512594922752*x + 752322867840
)
Q11 = (
    8*x**11 + 652*x**10 + 23886*x**9 + 519357*x**8
    + 7444620*x**7 + 73772244*x**6 + 514631632*x**5
    + 2521780643*x**4 + 8492452062*x**3 + 18707037264*x**2
    + 24275261952*x + 14087779200
)
N = ((x + 4)*(x + 8)*(x + 9)*(x + 10)*(x + 11)*(x + 12)
     *(2*x + 7)*(2*x + 9)*(2*x + 11)*P13)
assert sp.factor(R - N / Q11**2) == 0
assert A == B
assert len(states) == 756

print("PASS: independent forward symbolic DP recovers R(x)")
print("forward partition/flag states:", len(states))
print("R numerator degree:", sp.degree(sp.fraction(R)[0], x))
print("R denominator degree:", sp.degree(sp.fraction(R)[1], x))
