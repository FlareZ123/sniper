"""Independent exact one-edge-extension replay for Ross's four families.
Python 3 / NetworkX 3.6.1. No random choices.
Each good edge-card is identified by its degree deficits and unique regular
completion. Family recognizers use complement structure, not the proof's
bound on common cards or transfer topology. All nonedges of one representative
of every card orbit are tried. All edge deletions of every rival are tested.
"""
from collections import Counter
from itertools import combinations
import networkx as nx


def make(kind, n):
    if kind == 'KM':
        g = nx.complete_graph(n)
        g.remove_edges_from((i, i + 1) for i in range(0, n, 2))
    elif kind == 'KC':
        g = nx.complement(nx.cycle_graph(n))
    elif kind == 'BM':
        g = nx.complete_bipartite_graph(n, n)
        g.remove_edges_from((i, n + i) for i in range(n))
    elif kind == 'BC':
        g = nx.complete_bipartite_graph(n, n)
        g.remove_edges_from((i, n + j) for i in range(n) for j in (i, (i - 1) % n))
    else:
        raise ValueError(kind)
    return g


def regular_completion_type(g, kind, n, deleted_edge=None):
    """Return False for wrong family, True or chord-distance label otherwise."""
    if kind in ('KM', 'KC'):
        h = nx.complement(g)
        if kind == 'KM':
            return all(d == 1 for _, d in h.degree())
        if not (all(d == 2 for _, d in h.degree()) and nx.is_connected(h)):
            return False
        return True if deleted_edge is None else nx.shortest_path_length(h, *deleted_edge)
    if kind == 'BM' and n == 2 or kind == 'BC' and n == 3:
        return all(d == 1 for _, d in g.degree())
    if not nx.is_connected(g) or not nx.is_bipartite(g):
        return False
    a, b = nx.bipartite.sets(g)
    if len(a) != n or len(b) != n:
        return False
    h = nx.Graph()
    h.add_nodes_from(g)
    h.add_edges_from((i, j) for i in a for j in b if not g.has_edge(i, j))
    if kind == 'BM':
        return all(d == 1 for _, d in h.degree())
    if not (all(d == 2 for _, d in h.degree()) and nx.is_connected(h)):
        return False
    return True if deleted_edge is None else nx.shortest_path_length(h, *deleted_edge)


def card_type(g, kind, n, r):
    low = []
    for v, d in g.degree():
        if d == r - 1:
            low.append(v)
        elif d != r:
            return False
    if len(low) != 2 or g.has_edge(*low):
        return False
    h = g.copy()
    h.add_edge(*low)
    return regular_completion_type(h, kind, n, low)


def verify(kind, n):
    target = make(kind, n)
    r = next(iter(dict(target.degree()).values()))
    cards = {}
    caps = Counter()
    for e in target.edges():
        t = regular_completion_type(target, kind, n, e)
        assert t is not False
        caps[t] += 1
        if t not in cards:
            cards[t] = target.copy()
            cards[t].remove_edge(*e)
            assert card_type(cards[t], kind, n, r) == t
    ambiguous = set()
    attempts = 0
    tested = 0
    for a in cards.values():
        for f in nx.non_edges(a):
            attempts += 1
            h = a.copy()
            h.add_edge(*f)
            if regular_completion_type(h, kind, n):
                continue
            tested += 1
            v = Counter()
            for e in list(h.edges()):
                h.remove_edge(*e)
                t = card_type(h, kind, n, r)
                h.add_edge(*e)
                if t is not False:
                    v[t] += 1
            ambiguous.add(tuple(min(v[t], caps[t]) for t in cards))
    maximal = sorted(v for v in ambiguous if not any(v != w and all(x <= y for x, y in zip(v, w)) for w in ambiguous))
    expected = sorted(tuple(2 if i == j else 0 for i in range(len(cards))) for j in range(len(cards)))
    assert maximal == expected, (kind, n, maximal, expected)
    print(kind, n, 'types', list(cards), 'extensions', attempts, 'non-target', tested, 'maximal', maximal, flush=True)
    return attempts, tested


if __name__ == '__main__':
    trials = [('KM', n) for n in range(4, 25, 2)] + [('KC', n) for n in range(4, 20)]
    trials += [('BM', n) for n in range(2, 14)] + [('BC', n) for n in range(3, 12)]
    sums = [0, 0]
    for kind, n in trials:
        a, b = verify(kind, n)
        sums[0] += a
        sums[1] += b
    print('PASS', len(trials), 'parameter choices', sums[0], 'extensions', sums[1], 'non-target')
