#!/usr/bin/env python3
"""No-birth local saturation for three-port all-selected annular graphs.

Python 3 standard library only.  Independently enumerate local edge choices;
then construct actual alternating circuits for the mixed counterexample.
"""
from collections import Counter, deque
from itertools import combinations, product

PAIRS = tuple(combinations(range(3), 2))
STATES = tuple(s for s in product(range(3), repeat=3)
               if max(s[0]+s[1], s[0]+s[2], s[1]+s[2]) <= 2)
FULL = (1, 1, 1)
EMPTY = (0, 0, 0)


def edge(a, b):
    return tuple(sorted((a, b)))


def transitions(I, shift, state):
    """All no-birth successors, allowing repeated pair types, never edges."""
    I = tuple(I)
    O = tuple(v for v in range(6) if v not in I)
    paths = [PAIRS[p] for p in range(3) for _ in range(state[p])]
    result = set()
    for bits in product((-1, 1), repeat=2*len(paths)):
        used = set()
        carried = []
        for k, (i, j) in enumerate(paths):
            a, b = I[i], I[j]
            x, y = (a+bits[2*k]) % 6, (b+bits[2*k+1]) % 6
            if x == b and y == a:
                es = {edge(a, b)}
            elif x in O and y in O and x != y:
                es = {edge(a, x), edge(b, y)}
                carried.append(PAIRS.index(edge((O.index(x)+shift)%3,
                                                (O.index(y)+shift)%3)))
            else:
                break
            if used & es:
                break
            used |= es
        else:
            counts = Counter(carried)
            nxt = tuple(counts[k] for k in range(3))
            assert nxt in STATES
            result.add(nxt)
    return tuple(sorted(result))


def shortest(I, shift):
    parent = {FULL: None}
    q = deque([FULL])
    while q:
        st = q.popleft()
        if st == EMPTY:
            path = []
            while st is not None:
                path.append(st)
                st = parent[st]
            return path[::-1]
        for x in transitions(I, shift, st):
            if x not in parent:
                parent[x] = st
                q.append(x)
    # All reachable states were explored, not merely a bounded prefix.
    assert EMPTY not in parent
    assert all(t in parent for s in parent for t in transitions(I, shift, s))
    return None


# Actual graph witness: cap vertices (0,i), hexagon vertices (n,v), n>=1.
I, O = (0, 1, 3), (2, 4, 5)


def make_partial(N):
    """Saturate cap, rings 1..N and interfaces 0..N using <=N+4 rings."""
    paths = {p: [(1, I[p[0]]), (0, p[0]), (0, p[1]), (1, I[p[1]])]
             for p in PAIRS}
    circuits = []

    def close(p):
        seq = paths.pop(p)
        circuits.append(seq + [seq[0]])

    def carry(p, out_left, out_right, n, nxt):
        seq = paths.pop(p)
        assert seq[0] == (n, I[p[0]]) and seq[-1] == (n, I[p[1]])
        a, b = out_left, out_right
        seq = [(n+1, I[a]), (n, O[a])] + seq + [(n, O[b]), (n+1, I[b])]
        if a > b:
            seq.reverse()
        key = edge(a, b)
        assert key not in nxt
        nxt[key] = seq

    def full_layer(n, birth):
        assert set(paths) == set(PAIRS)
        close((0, 1))
        nxt = {}
        carry((0, 2), 2, 0, n, nxt)
        carry((1, 2), 0, 1, n, nxt)
        assert not paths
        if birth:
            nxt[(1, 2)] = [(n+1, I[1]), (n, O[1]), (n, O[2]), (n+1, I[2])]
        paths.update(nxt)

    for n in range(1, N+1):
        full_layer(n, True)
    full_layer(N+1, False)
    close((0, 1))
    nxt = {}
    carry((0, 2), 2, 1, N+2, nxt)
    paths.update(nxt)
    nxt = {}
    carry((1, 2), 0, 1, N+3, nxt)
    paths.update(nxt)
    close((0, 1))
    assert not paths
    return circuits


def verify_partial(N):
    circuits = make_partial(N)
    used = Counter()
    fixed = edge((0, 0), (0, 2))
    fixed_len = None
    for C in circuits:
        assert C[0] == C[-1] and len(set(C[:-1])) == len(C)-1
        kinds = []
        for a, b in zip(C, C[1:]):
            assert max(a[0], b[0]) <= N+4
            if a[0] == b[0]:
                assert (a[1]-b[1]) % (3 if a[0] == 0 else 6) in (
                    1, 2 if a[0] == 0 else 5)
                kinds.append(0)
            else:
                u, v = sorted((a, b))
                assert v[0] == u[0]+1
                assert v[1] == I[u[1] if u[0] == 0 else O.index(u[1])]
                kinds.append(1)
            e = edge(a, b)
            used[e] += 1
            assert used[e] <= 1+kinds[-1]
            if e == fixed:
                fixed_len = len(C)-1
        assert all(kinds[i] != kinds[(i+1) % len(kinds)] for i in range(len(kinds)))
    for n in range(N+1):
        d = 3 if n == 0 else 6
        for i in range(d):
            assert used[edge((n, i), (n, (i+1)%d))] == 1
        for j in range(3):
            assert used[edge((n, j if n == 0 else O[j]), (n+1, I[j]))] == 2
    assert fixed_len is not None and fixed_len >= 4*(N+1)
    return len(circuits), fixed_len


def main():
    assert len(STATES) == 11
    totals = Counter()
    for I0 in combinations(range(6), 3):
        gap = tuple(sorted((I0[(i+1)%3]-I0[i]) % 6 for i in range(3)))
        yes = 0
        for shift in range(3):
            path = shortest(I0, shift)
            length = len(path)-1 if path else -1
            totals[gap, length] += 1
            yes += path is not None
        assert yes == {(2,2,2): 0, (1,1,4): 2, (1,2,3): 1}[gap]
    assert totals == Counter({((2,2,2),-1): 6, ((1,1,4),-1): 6,
                              ((1,1,4),2): 12, ((1,2,3),-1): 24,
                              ((1,2,3),4): 12})
    assert shortest(I, 0) == [FULL, (1,1,0), (0,0,1), (1,0,0), EMPTY]
    print('60 inputs, 24 locally saturable: 12 clustered (2 layers), 12 mixed (4 layers).')
    for n in [0,1,2,3,4,5,10,20,50,100,200,500,1000]:
        c, l = verify_partial(n)
        print(f'prefix={n}, finite circuits={c}, fixed cap circuit length={l}')
    print('All graph witnesses passed exact coverage, simplicity and alternation.')


if __name__ == '__main__':
    main()
