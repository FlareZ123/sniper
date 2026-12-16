"""Exact replay of the doubled-difference obstruction; Python 3 stdlib only."""
from pathlib import Path
import re

text = Path(__file__).with_name("OuyangDoubledCritic.lean").read_text()
H, V = [int(re.search(r"def " + name + r"Packed : Nat := (\d+)", text)[1])
        for name in ("horizontal", "vertical")]
F = ((0, 0), (1, 0), (0, 1), (2, 1))
shape = sorted({(x-u, y-v) for x,y in F for u,v in F})
assert len(shape) == 13
pos = {q:i for i,q in enumerate(shape)}

def pot(table, index):
    return ((table >> (8*index)) & 255) - 128

def pack(z, points):
    return sum(((z >> pos[q]) & 1) << i for i,q in enumerate(points))

def defect(z, dx, dy, table):
    left = [q for q in shape if (q[0]+dx, q[1]+dy) in pos]
    right = [(q[0]+dx, q[1]+dy) for q in left]
    return pot(table, pack(z,left)) - pot(table, pack(z,right))

minimum = 10**9
zeros = 0
for z in range(1 << len(shape)):
    def b(q):
        return (z >> pos[q]) & 1
    center = b((0,0))
    empty = all(not b(q) for q in F)
    private = center and any(
        all(not b((u-x,v-y)) for u,v in F if (u,v)!=(x,y)) for x,y in F)
    reward = center + empty + private
    slack = 69 + defect(z,1,0,H) + defect(z,0,1,V) - 69*reward
    assert slack >= 0, (z,slack)
    minimum = min(minimum,slack)
    zeros += slack == 0
print(f"PASS: {1<<len(shape)} exact inequalities; minimum slack {minimum}; {zeros} tight patterns")
