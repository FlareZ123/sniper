"""Exact standalone verification of the explicit K5^3 obstruction."""
from itertools import product, combinations

BITS = (
    "1",
    "0100",
    "1011101001101001",
    "0110110101001000000101101010010111000011100101110110100001011011",
)
words = {
    w: int(bit)
    for k, bits in enumerate(BITS)
    for w, bit in zip(product(range(1, 5), repeat=k), bits, strict=True)
}
vertices = list(product(range(5), repeat=3))
index = {v: i for i, v in enumerate(vertices)}
colors = [words[tuple(a for a in v if a)] for v in vertices]
adj = [{} for _ in vertices]
for j in range(3):
    for y in product(range(5), repeat=2):
        line = [index[y[:j] + (a,) + y[j:]] for a in range(5)]
        for u, v in combinations(line, 2):
            witnesses = {
                w for w in line
                if w not in (u, v) and colors[u] == colors[v] == colors[w]
            }
            if witnesses:
                adj[u][v] = adj[v][u] = witnesses

def has_sdr(sets, used=frozenset()):
    if not sets:
        return True
    return any(has_sdr(sets[1:], used | {w}) for w in sets[0] - used)

cycles = decorated = 0

def dfs(path):
    global cycles, decorated
    first = path[0]
    if len(path) == 6:
        if first not in adj[path[-1]] or path[1] > path[-1]:
            return
        cycles += 1
        sets = [
            adj[u][v] - set(path)
            for u, v in zip(path, path[1:] + path[:1])
        ]
        if has_sdr(sorted(sets, key=len)):
            decorated += 1
        return
    for v in adj[path[-1]]:
        if v > first and v not in path:
            dfs(path + [v])

for u in range(len(vertices)):
    dfs([u])
assert (cycles, decorated) == (205, 0), (cycles, decorated)
print(f"vertices={len(vertices)} rich six-cycles={cycles} decorated={decorated} PASS")
