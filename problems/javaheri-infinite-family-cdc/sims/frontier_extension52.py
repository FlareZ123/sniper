#!/usr/bin/env python3
"""Finite frontier criterion for extending prescribed cycle families.

Only local half-edge pairings are enumerated. The state retains endpoint
matching, conflicts between paths containing copies of one original edge,
and a marked subset of paths for the finite-closure acceptance condition.
No enumeration of candidate cycles is used by the frontier solver.

All original edge identifiers are integers. Port = (edge, copy, end).
The standalone regressions also use a brute-force finite even-set oracle.
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import combinations, product


@dataclass(frozen=True, order=True)
class State:
    paths: tuple = ()
    conflicts: tuple = ()
    marked: tuple = ()


def canonical(paths, conflicts=(), marked=()):
    """Normalize a path list and reindex its unordered conflict pairs."""
    norm = [tuple(sorted(p)) for p in paths]
    order = sorted(range(len(norm)), key=norm.__getitem__)
    ind = {j: i for i, j in enumerate(order)}
    return State(tuple(norm[j] for j in order),
                 tuple(sorted({tuple(sorted((ind[i], ind[j])))
                               for i, j in conflicts})),
                 tuple(sorted({ind[i] for i in marked})))


@lru_cache(None)
def pairings(n):
    """Perfect matchings of n distinct port positions (n even)."""
    if n == 0:
        return ((),)
    if n % 2:
        return ()
    result = []
    for j in range(1, n):
        rest = [i for i in range(1, n) if i != j]
        for p in pairings(n - 2):
            result.append(((0, j),) + tuple((rest[a], rest[b]) for a, b in p))
    return tuple(result)


def step(state, new_edges, local_ports, reset=False):
    """Process one vertex, given all its ports and newly introduced copies.

    new_edges = list of (edge_id, multiplicity) for edges first met here.
    Both endpoints of every new copy are introduced simultaneously.
    local_ports specifies every half-edge incident with the processed vertex.
    All other current endpoints are the new frontier.
    Returns a set of exact next interface states.
    """
    paths = list(state.paths)
    conflicts = list(state.conflicts)
    marked = set(state.marked)
    if reset and not marked:
        marked = set(range(len(paths)))
    for e, multiplicity in new_edges:
        assert multiplicity in (1, 2)
        if multiplicity == 2:
            conflicts.append((len(paths), len(paths) + 1))
        for k in range(multiplicity):
            paths.append(((e, k, 0), (e, k, 1)))
    port_to_path = {}
    for i, p in enumerate(paths):
        for x in p:
            assert x not in port_to_path
            port_to_path[x] = i
    local_ports = tuple(sorted(local_ports))
    assert len(set(local_ports)) == len(local_ports)
    assert set(local_ports) <= set(port_to_path)
    future_ports = set(port_to_path) - set(local_ports)
    local_indices = [port_to_path[p] for p in local_ports]
    out = set()
    for matching in pairings(len(local_ports)):
        parent = list(range(len(paths)))

        def find(i):
            while parent[i] != i:
                i = parent[i]
            return i

        for i, j in matching:
            a, b = find(local_indices[i]), find(local_indices[j])
            parent[a] = b
        roots = [find(i) for i in range(len(paths))]
        # Both copies of an original edge may never lie in one component.
        if any(roots[i] == roots[j] for i, j in conflicts):
            continue
        endpoints = {}
        for port in future_ports:
            endpoints.setdefault(roots[port_to_path[port]], []).append(port)
        assert all(len(p) == 2 for p in endpoints.values())
        # A component with zero future ports is a closed finite trail.
        live = list(endpoints)
        ind = {root: i for i, root in enumerate(live)}
        nxt_paths = [endpoints[root] for root in live]
        nxt_conflicts = [(ind[roots[i]], ind[roots[j]]) for i, j in conflicts
                         if roots[i] in ind and roots[j] in ind]
        nxt_marked = [ind[roots[i]] for i in marked if roots[i] in ind]
        out.add(canonical(nxt_paths, nxt_conflicts, nxt_marked))
    return out


def finite_frontier(vertices, edges):
    """Finite feasibility, with edges triples (u,v,remaining multiplicity)."""
    vertices = list(vertices)
    index = {v: i for i, v in enumerate(vertices)}
    schedule = [[] for _ in vertices]
    local = [[] for _ in vertices]
    for e, (u, v, r) in enumerate(edges):
        a, b = index[u], index[v]
        schedule[min(a, b)].append((e, r))
        for k in range(r):
            local[a].append((e, k, 0))
            local[b].append((e, k, 1))
    states = {State()}
    for new_edges, ports in zip(schedule, local):
        states = {s2 for s in states for s2 in step(s, new_edges, ports)}
        if not states:
            return False
    assert all(not s.paths and not s.conflicts for s in states)
    return bool(states)


def finite_oracle(vertices, edges):
    """Independent exact cover oracle enumerating all nonempty even edge sets."""
    index = {v: i for i, v in enumerate(vertices)}
    masks = []
    for u, v, r in edges:
        masks.append((1 << index[u]) ^ (1 << index[v]))
    circuits = []
    for subset in range(1, 1 << len(edges)):
        boundary = 0
        for i, m in enumerate(masks):
            if subset >> i & 1:
                boundary ^= m
        if not boundary:
            circuits.append(tuple(i for i in range(len(edges)) if subset >> i & 1))
    incidences = [[c for c in circuits if i in c] for i in range(len(edges))]

    @lru_cache(None)
    def search(r):
        if not any(r):
            return True
        i = next(i for i, n in enumerate(r) if n)
        for c in incidences[i]:
            if all(r[j] for j in c):
                new_r = list(r)
                for j in c:
                    new_r[j] -= 1
                if search(tuple(new_r)):
                    return True
        return False
    return search(tuple(r for u, v, r in edges))


def reindex(state, rename):
    return canonical([tuple(rename(p) for p in path) for path in state.paths],
                     state.conflicts, state.marked)


def normalize_radial(state):
    """Quotient by independent swaps of two identical radial copies.

    The ring transition is equivariant under each swap; use the least orbit
    representative, retaining conflicts and marks. This is only an optional
    performance optimization for the annular example.
    """
    return min(reindex(state, lambda p: (p[0], p[1] ^ mask[p[0]], p[2]))
               for mask in product((0, 1), repeat=3))


def process_batch(states, schedule, local):
    """One reset phase at the start of a finite vertex batch."""
    for k, (new_edges, ports) in enumerate(zip(schedule, local)):
        states = {s2 for s in states for s2 in step(s, new_edges, ports, reset=(k == 0))}
        if not states:
            break
    return states


def ring_schedule(selected, cap=False):
    """Three radial edges, triangular cap or alternating-port hexagonal ring.

    Incoming edges have identifiers 0,1,2; outgoing edges 3,4,5.
    Ring edges have identifiers 6+i. Outgoing radial copies have port end 0
    here and end 1 in the next ring. Incoming ports are already introduced.
    """
    n = 3 if cap else 6
    schedule = [[] for _ in range(n)]
    local = [[] for _ in range(n)]
    r = 1 if selected else 2
    for i in range(n):
        j = (i + 1) % n
        e = 6 + i
        schedule[min(i, j)].append((e, r))
        for k in range(r):
            local[i].append((e, k, 0))
            local[j].append((e, k, 1))
    for i in range(3):
        if not cap:
            local[2*i].extend((i, k, 1) for k in range(2))
        v = i if cap else 2*i+1
        schedule[v].append((3+i, 2))
        local[v].extend((3+i, k, 0) for k in range(2))
    return schedule, local


def finish_ring(states):
    return {normalize_radial(reindex(s, lambda p: (p[0]-3, p[1], p[2]))) for s in states}


def cap_states(selected):
    return finish_ring(process_batch({State()}, *ring_schedule(selected, cap=True)))


@lru_cache(None)
def ring_next(state, selected):
    return frozenset(finish_ring(process_batch({state}, *ring_schedule(selected))))


def annular_word_states(word, cap_selected=False):
    states = cap_states(cap_selected)
    for b in word:
        states = {s2 for s in states for s2 in ring_next(s, b)}
    return states


def annular_automaton():
    """Finite two-letter nondeterministic Buchi automaton for the whole family."""
    initial = cap_states(False) | cap_states(True)
    states = set(initial)
    todo = list(states)
    transitions = {}
    while todo:
        s = todo.pop()
        for b in (False, True):
            out = ring_next(s, b)
            transitions[s, b] = out
            for t in out - states:
                states.add(t)
                todo.append(t)
    return initial, states, transitions


def periodic_accept(initial, period, transition):
    """Accept iff a reachable cyclic SCC contains an unmarked state."""
    # For each possible accepting vertex, test reachability back to itself.
    # The explicit graph has finite vertices (phase,state).
    start = {(0, s) for s in initial}
    todo = list(start)
    reached = set(start)
    adj = {}
    while todo:
        v = todo.pop()
        phase, s = v
        out = {((phase + 1) % len(period), t)
               for t in transition(s, period[phase])}
        adj[v] = out
        for u in out - reached:
            reached.add(u)
            todo.append(u)
    for v in reached:
        if v[1].marked:
            continue
        seen = set()
        queue = list(adj[v])
        while queue:
            u = queue.pop()
            if u == v:
                return True
            if u not in seen:
                seen.add(u)
                queue.extend(adj[u] - seen)
    return False


def regressions():
    # All simple graphs on four labelled vertices with each pair absent,
    # demand 1, or demand 2. Compare independent finite oracle, even when
    # demands do not arise from prescribed cycles.
    V = range(4)
    pairs = list(combinations(V, 2))
    checked = 0
    for weights in product((0, 1, 2), repeat=len(pairs)):
        edges = [(u, v, r) for (u, v), r in zip(pairs, weights) if r]
        a = finite_frontier(V, edges)
        b = finite_oracle(V, edges)
        assert a == b, (edges, a, b)
        checked += 1
    # Parallel edges, loops, an edge doubled but no other edge: the last
    # must be rejected (a 2-copy trail is not an original even edge set).
    for edges in [[(0, 0, 2)], [(0, 1, 2)], [(0, 1, 1), (0, 1, 1)],
                  [(0, 1, 2), (0, 1, 2)], [(0, 0, 1), (0, 1, 2)],
                  [(0, 0, 2), (0, 1, 1), (0, 1, 1), (1, 1, 2)]]:
        assert finite_frontier(range(2), edges) == finite_oracle(range(2), edges)
    print(f'finite exact-oracle regression: {checked} weighted simple graphs plus six multigraphs PASS', flush=True)


# Nested squares: independent choice of selection and attachment type.
def normalize_square(state):
    return min(reindex(state, lambda p: (p[0], p[1] ^ mask[p[0]], p[2]))
               for mask in product((0, 1), repeat=2))


def square_schedule(selected, reflecting=False, cap=False):
    n = 4
    schedule = [[] for _ in range(n)]
    local = [[] for _ in range(n)]
    r = 1 if selected else 2
    for i in range(n):
        j = (i + 1) % n
        e = 4+i
        schedule[min(i,j)].append((e,r))
        for k in range(r):
            local[i].append((e,k,0))
            local[j].append((e,k,1))
    inward = (0, 1) if reflecting and not cap else (0, 2)
    outward = tuple(i for i in range(4) if i not in inward)
    for i, v in enumerate(inward):
        if cap:
            if i == 0:
                schedule[v].append((8,2))
            local[v].extend((8,k,i) for k in range(2))
        else:
            local[v].extend((i,k,1) for k in range(2))
    for i, v in enumerate(outward):
        schedule[v].append((2+i,2))
        local[v].extend((2+i,k,0) for k in range(2))
    return schedule, local


def finish_square(states):
    return {normalize_square(reindex(s, lambda p: (p[0]-2,p[1],p[2]))) for s in states}


def square_initial(selected):
    return finish_square(process_batch({State()}, *square_schedule(selected, cap=True)))


@lru_cache(None)
def square_next(state, letter):
    return frozenset(finish_square(process_batch({state}, *square_schedule(*letter))))


def square_automaton():
    initial = square_initial(False) | square_initial(True)
    states = set(initial)
    todo = list(states)
    trans = {}
    alphabet = list(product((False, True), repeat=2))
    while todo:
        s = todo.pop()
        for a in alphabet:
            out = square_next(s,a)
            trans[s,a] = out
            for t in out-states:
                states.add(t)
                todo.append(t)
    return initial,states,trans


def check_annular():
    initial, states, trans = annular_automaton()
    assert cap_states(False) == cap_states(True) == initial
    assert len(initial) == 1 and len(states) == 8
    # The canonical endpoint matching and complete conflict graph are fixed.
    assert len({(s.paths, s.conflicts) for s in states}) == 1
    assert {s.marked for s in states} == {
        tuple(i for i in range(3) if mask >> i & 1) for mask in range(8)}
    for s in states:
        assert any(not t.marked for t in trans[s,False])
        expected = len(s.marked) or 3
        assert trans[s,True] and all(len(t.marked) == expected for t in trans[s,True])
    print('annular automaton:', len(initial), 'initial,', len(states), 'reachable states,',
          sum(len(t) for t in trans.values()), 'labelled transitions; exact language proof PASS')
    cases = 0
    for n in range(1,5):
        for period in product((False,True),repeat=n):
            for cap_selected in (False,True):
                assert periodic_accept(cap_states(cap_selected),period,ring_next) == (False in period)
                cases += 1
    print(f'annular periodic regression: {cases} cases PASS')


def check_square():
    initial, states, trans = square_automaton()
    assert square_initial(False) == square_initial(True) == initial
    assert len(initial) == 1 and len(states) == 3
    assert len({(s.paths,s.conflicts) for s in states}) == 1
    assert {len(s.marked) for s in states} == {0,1,2}
    for s in states:
        q = len(s.marked)
        for selected,reflecting in product((False,True),repeat=2):
            if not selected:
                expected = {0,1} if q==1 or reflecting else {0,2}
            elif reflecting:
                expected = {0,1} if q==1 else {1}
            else:
                expected = {1} if q==1 else {2}
            assert {len(t.marked) for t in trans[s,(selected,reflecting)]} == expected
    print('square automaton:', len(initial), 'initial,', len(states), 'reachable states,',
          sum(len(t) for t in trans.values()), 'labelled transitions; exact table PASS')
    cases = 0
    for n in range(1,4):
        for period in product(tuple(product((False,True),repeat=2)),repeat=n):
            for cap_selected in (False,True):
                expected = any(not selected or reflecting for selected,reflecting in period)
                assert periodic_accept(square_initial(cap_selected),period,square_next) == expected
                cases += 1
    print(f'square periodic regression: {cases} cases PASS')


if __name__ == '__main__':
    import sys
    regressions()
    if '--annular' in sys.argv or '--all' in sys.argv:
        check_annular()
    if '--square' in sys.argv or '--all' in sys.argv:
        check_square()
