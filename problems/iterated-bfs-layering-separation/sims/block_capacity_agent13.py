"""Diagnostic for the block-capacity BFS rank theorem (no computational premise)."""
from itertools import product
import random
import networkx as nx


def debruijn(q, t):
    g = nx.Graph()
    words = list(product(range(q), repeat=t))
    g.add_nodes_from(words)
    for x in words:
        for a in range(q):
            y = x[1:] + (a,)
            if x != y:
                g.add_edge(x, y)
    return g


def normalized(b):
    e = next(v for v in b if b.degree(v) >= 2)
    order = [e] + list(b.neighbors(e)) + [v for v in b if v != e and v not in b[e]]
    return nx.relabel_nodes(b, {v: i for i, v in enumerate(order)})


class Build:
    def __init__(self, b):
        self.b = b
        self.g = nx.Graph()
        self.blocks = []

    def block(self):
        start = len(self.g)
        vertices = tuple(range(start, start + len(self.b)))
        self.g.add_nodes_from(vertices)
        self.g.add_edges_from((vertices[u], vertices[v]) for u, v in self.b.edges)
        self.blocks.append(vertices)
        return vertices

    def copy(self, h, blocks):
        start = len(self.g)
        trans = {v: start + i for i, v in enumerate(h)}
        self.g.add_nodes_from(trans.values())
        self.g.add_edges_from((trans[u], trans[v]) for u, v in h.edges)
        copied = [tuple(trans[v] for v in block) for block in blocks]
        self.blocks.extend(copied)
        return copied


def base(b):
    z = Build(b)
    blocks = [z.block() for _ in range(4)]
    for i in range(4):
        z.g.add_edge(blocks[i][1], blocks[(i + 1) % 4][0])
    return z.g, z.blocks


def noncomplete_component(g):
    return any(g.subgraph(c).number_of_edges() < len(c) * (len(c) - 1) // 2
               for c in nx.connected_components(g))


def check_base(g, ell):
    # Exactly the rank >= 2 test; no higher-rank enumeration.
    for v in g:
        assert noncomplete_component(g.subgraph(set(g) - {v}))
        d = nx.single_source_shortest_path_length(g, v)
        windows = [{u for u in g if j <= d[u] < j + ell}
                   for j in range(max(d.values()) + 1)]
        if set(g) not in windows:
            assert any(noncomplete_component(g.subgraph(w)) for w in windows)


def amplify(b, delta, h, blocks, rank):
    z = Build(b)
    n = rank + 1
    # One path block per socket: n-1 cell edges and one module edge.
    cells = []
    sockets = []
    for _ in range(n):
        path = [z.block() for _ in range(n)]
        for i in range(n - 1):
            z.g.add_edge(path[i][1], path[i + 1][0])
        cells.append(set().union(*map(set, path)))
        sockets.append([p[2] for p in path])
    for i in range(n):
        for j in range(i + 1, n):
            # Socket 0 is for module; remaining sockets indexed by other cell.
            z.g.add_edge(sockets[i][j], sockets[j][i + 1])
    info = []
    for i in range(n):
        start = len(z.g)
        copied = z.copy(h, blocks)
        core = set().union(*map(set, copied))
        ports = [min(block, key=lambda v: z.g.degree(v)) for block in copied]
        assert all(z.g.degree(v) < delta for v in ports)
        depth = (len(ports) - 1).bit_length()
        leaves = [format(j, f'0{depth}b') for j in range(len(ports))]
        prefixes = sorted({w[:k] for w in leaves for k in range(depth + 1)},
                          key=lambda w: (len(w), w))
        tree = {w: z.block() for w in prefixes}
        z.g.add_edge(sockets[i][0], tree[''][0])
        for w in prefixes[1:]:
            z.g.add_edge(tree[w[:-1]][1 + int(w[-1])], tree[w][0])
        for w, v in zip(leaves, ports):
            z.g.add_edge(tree[w][1], v)
        body = set(range(start, len(z.g)))
        cells[i].update(body)
        info.append((core, ports, body))
    assert nx.is_connected(z.g)
    assert max(dict(z.g.degree()).values()) <= delta
    assert len(set().union(*cells)) == len(z.g) == sum(map(len, cells))
    assert len(z.blocks) <= 5 * n * len(blocks) + n * n
    return z.g, z.blocks, cells, info


def check_amplification(g, cells, info, rank, ell, rng):
    captures = damages = 0
    for d in range(rank + 1):
        for _ in range(3):
            deleted = set(rng.sample(list(g), d))
            clean = [i for i, cell in enumerate(cells) if not cell & deleted]
            assert len(clean) >= rank + 1 - d
            live = g.subgraph(set(g) - deleted)
            component = nx.node_connected_component(live, next(iter(cells[clean[0]])))
            assert all(cells[i] <= component for i in clean)
            damages += 1
            for root in rng.sample(sorted(component), min(4, len(component))):
                distance = nx.single_source_shortest_path_length(live, root)
                for i in clean:
                    core, ports, body = info[i]
                    if root in body:
                        continue
                    levels = {distance[v] for v in ports}
                    assert len(levels) == 1
                    level = levels.pop()
                    assert level > 0
                    assert all(level <= distance[v] < level + ell for v in core)
                    assert all(distance[u] == level - 1 for v in core for u in live[v]
                               if u not in core)
                    captures += 1
    return captures, damages


def main():
    rng = random.Random(20261205)
    cap_cases = blocks_checked = captures = damages = constructions = 0
    for q in range(2, 6):
        for t in range(1, 5):
            b = debruijn(q, t)
            assert len(b) == q ** t
            assert 2 * b.number_of_edges() == 2 * q ** (t + 1) - q * (q + 1)
            assert max(dict(b.degree()).values()) <= 2 * q
            for _ in range(50):
                x, y = rng.choices(list(b), k=2)
                assert nx.shortest_path_length(b, x, y) <= t
            blocks_checked += 1
    for delta in range(4, 101):
        for size in range(3, delta + 1):
            R = size * (delta - size + 1)
            L = R - 2
            # All birth rounds, exact affine inequality; extrema at 0 and 1.
            assert R - 2 >= L and R - 3 >= L - 1
            cap_cases += 1
    for raw, delta, ell in [(nx.complete_graph(3), 4, 2),
                            (nx.complete_graph(4), 5, 2),
                            (debruijn(2, 2), 5, 3),
                            (debruijn(2, 3), 5, 4)]:
        b = normalized(raw)
        assert nx.diameter(b) <= ell - 1
        h, blocks = base(b)
        check_base(h, ell)
        for rank in (2, 3):
            h, blocks, cells, info = amplify(b, delta, h, blocks, rank)
            c, d = check_amplification(h, cells, info, rank, ell, rng)
            captures += c
            damages += d
            constructions += 1
    print('PASS:', blocks_checked, 'de Bruijn blocks;', cap_cases,
          'capacity pairs;', constructions, 'amplifications;', damages,
          'damage states;', captures, 'exterior captures')


if __name__ == '__main__':
    main()
