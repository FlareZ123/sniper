#!/usr/bin/env python3
"""Independent exact tests for MeteredRelocation2.lean and manuscript.
The proofs are unbounded; this is a finite semantic and minimality regression.
"""
from collections import deque
from itertools import combinations, product


def vacancies(n, q):
    return set(range(1, n + 1)) - {x for p, x in q}


def greedy(n, q, p):
    """Return pre-departure state and relocation count, or None."""
    q = list(q)
    moves = 0
    while True:
        holes = vacancies(n, q)
        candidates = [x for x in holes if x >= p]
        if candidates:
            return ((p, min(candidates)), *q), moves
        if not holes:
            return None
        f = max(holes)
        cs = [(x, i) for i, (a, x) in enumerate(q) if a <= f < x]
        if not cs:
            return None
        g, i = max(cs)
        q[i] = q[i][0], f
        moves += 1


def bfs(n, q, p):
    """All individual moves, including moves to the right."""
    todo = deque([(q, 0)])
    seen = {q}
    while todo:
        state, d = todo.popleft()
        holes = vacancies(n, state)
        if any(x >= p for x in holes):
            return d
        for i, (a, x) in enumerate(state):
            for f in holes:
                if a <= f:
                    r = state[:i] + ((a, f),) + state[i+1:]
                    if r not in seen:
                        seen.add(r)
                        todo.append((r, d+1))
    return None


def hall(n, ps):
    return all(a <= n - i for i, a in enumerate(sorted(ps, reverse=True)))


def run(n, t, word, repaired):
    q = ()
    trace = []
    for p in word:
        if repaired:
            z = greedy(n, q, p)
            if z is None:
                return None
            q, _ = z
        else:
            hole = min((x for x in vacancies(n, q) if x >= p), default=None)
            if hole is None:
                return None
            q = ((p, hole), *q)
        trace.append(q)
        q = q[:t]
    return trace


def main():
    cases = 0
    for n in range(1, 6):
        for k in range(n + 1):
            for xs in combinations(range(1, n+1), k):
                for ps in product(*(range(1,x+1) for x in xs)):
                    q = tuple(zip(ps, xs))
                    for p in range(1, n+1):
                        z = greedy(n, q, p)
                        b = bfs(n, q, p)
                        assert (z is not None) == hall(n, (*ps,p))
                        assert (z[1] if z else None) == b
                        if z:
                            out, moves = z
                            assert moves <= k
                            assert tuple(a for a, _ in out) == (p, *ps)
                            assert len({x for _,x in out}) == len(out)
                            assert all(1 <= a <= x <= n for a,x in out)
                        cases += 1
    words = 0
    for n, maxm in [(1,9), (2,9), (3,7), (4,6), (5,5)]:
        for m in range(maxm+1):
            for w in product(range(1,n+1),repeat=m):
                prev = True
                for t in range(n+2):
                    new = run(n,t,w,True)
                    old = run(n,t,w,False)
                    w_ok = all(hall(n,w[max(0,i-t):i+1]) for i in range(m))
                    assert (new is not None) == w_ok
                    assert not w_ok or prev
                    if old is not None:
                        assert new == old
                    prev = w_ok
                    words += 1
    for t in range(1, 41):
        n = t+1
        prefix = (1, *range(1,t+1))
        tr = run(n,t,prefix,False)
        q = tr[-1][:t]
        assert q == tuple((i,i+1) for i in range(t,0,-1))
        assert greedy(n,q,t+1)[1] == t
    print(f'PASS {cases:,} exhaustive state/entrant cases against BFS, '
          f'{words:,} word/meter trace+capacity+nesting cases, 40 sharp chains')

if __name__ == '__main__':
    main()
