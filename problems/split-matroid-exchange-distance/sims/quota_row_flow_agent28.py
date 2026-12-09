"""Exact d-exchange specified-row criterion for weak disjoint colour quotas.
No external dependencies. A unit flow gives donor assignments; literal swap
construction never changes previously corrected pivot memberships.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations, combinations_with_replacement
from random import Random


def counts(B, col):
    return Counter(col[a] for a in B)


def legal(B, caps, col):
    return all(v <= caps[c] for c, v in counts(B, col).items())


def saturated_pair(B, caps, col):
    N = counts(B, col)
    ts = tuple(sorted(c for c, u in enumerate(caps) if N[c] == u))
    return ts if len(ts) == 2 else None


class Flow:
    def __init__(self):
        self.adj = defaultdict(dict)
        self.cap = {}

    def edge(self, u, v, n):
        assert (u, v) not in self.cap
        if n == 0:
            return
        self.cap[u, v] = n
        self.adj[u][v] = self.adj[u].get(v, 0) + n
        self.adj[v].setdefault(u, 0)

    def maxflow(self, s, t):
        value = 0
        while True:
            par = {s: None}
            q = deque([s])
            while q and t not in par:
                u = q.popleft()
                for v, n in self.adj[u].items():
                    if n and v not in par:
                        par[v] = u
                        q.append(v)
            if t not in par:
                # Explicit residual min-cut certificate.
                cut = sum(n for (u, v), n in self.cap.items()
                          if u in par and v not in par)
                assert value == cut
                return value, set(par)
            n = None
            v = t
            while v != s:
                u = par[v]
                n = self.adj[u][v] if n is None else min(n, self.adj[u][v])
                v = u
            value += n
            v = t
            while v != s:
                u = par[v]
                self.adj[u][v] -= n
                self.adj[v][u] += n
                v = u

    def used(self, u, v):
        # Only called for edges that have no original reverse arc.
        return self.cap.get((u, v), 0) - self.adj[u].get(v, 0)


def assignment(B, T, caps, col, pivot=0, respect_lock=True):
    """Return max static assignment, min-cut, donor pairs, and locked flag.

    Only the unrestricted static flow (respect_lock=False) is used for
    optional lower-bound potential calculations. The exact d-step criterion
    requires respect_lock=True.
    """
    P = B[pivot]
    A, Z = sorted(P - T), sorted(T - P)
    d = len(A)
    assert len(Z) == d
    pair = saturated_pair(P, caps, col)
    locked = respect_lock and pair is not None and pair == saturated_pair(T, caps, col)
    f = Flow()
    s, t = ('s',), ('t',)
    large = d + 1
    for a in A:
        f.edge(s, ('a', a), 1)
    for z in Z:
        f.edge(('z', z), t, 1)
    for j, R in enumerate(B):
        if j == pivot:
            continue
        N = counts(R, col)
        for a in A:
            if a not in R:
                f.edge(('a', a), ('j', j, col[a]), large)
        for z in Z:
            if z in R:
                f.edge(('j', j, col[z]), ('z', z), large)
        if not locked:
            for c, u in enumerate(caps):
                f.edge(('j', j, c), ('h', j), u - N[c])
                f.edge(('h', j), ('j', j, c), large)
    m, cut = f.maxflow(s, t)
    pairs = []
    for j, R in enumerate(B):
        if j == pivot:
            continue
        add = [a for a in A if a not in R and f.used(('a', a), ('j', j, col[a]))]
        rem = [z for z in Z if z in R and f.used(('j', j, col[z]), ('z', z))]
        assert len(add) == len(rem)
        assert legal((R - set(rem)) | set(add), caps, col)
        # Match equal colours FIRST: remaining donor count trajectories are
        # monotone in each colour and stay within the final/initial quotas.
        unmatched_add, unmatched_rem = set(add), set(rem)
        for c in range(len(caps)):
            aa = [a for a in add if col[a] == c]
            zz = [z for z in rem if col[z] == c]
            for a, z in zip(aa, zz):
                pairs.append((j, a, z))
                unmatched_add.remove(a)
                unmatched_rem.remove(z)
        assert not locked or not unmatched_add
        for a, z in zip(sorted(unmatched_add), sorted(unmatched_rem)):
            pairs.append((j, a, z))
    assert len(pairs) == m
    assert len({a for j, a, z in pairs}) == m
    assert len({z for j, a, z in pairs}) == m
    return m, cut, pairs, locked


def exact_d_path(B, T, caps, col, pivot=0):
    """Find d swaps if possible, otherwise None (an exact decision)."""
    P = B[pivot]
    d = len(P - T)
    m, _, pending, locked = assignment(B, T, caps, col, pivot)
    if m != d:
        return None
    B = list(map(set, B))
    path = []
    # If T is double tight and P is not locked in the same pair, save one
    # outgoing outside-pair label until last. This keeps at least one of the
    # two target colours slack until all other pending swaps are done.
    target_pair = saturated_pair(T, caps, col)
    reserved = None
    if target_pair is not None and not locked:
        reserved = next((p for p in pending if col[p[1]] not in target_pair), None)
        assert reserved is not None
    while pending:
        chosen = None
        for p in pending:
            j, a, z = p
            if p == reserved and len(pending) > 1:
                continue
            assert a in B[pivot] and a not in B[j]
            assert z in B[j] and z not in B[pivot]
            assert legal((B[j] - {z}) | {a}, caps, col)
            if legal((B[pivot] - {a}) | {z}, caps, col):
                chosen = p
                break
        assert chosen is not None
        j, a, z = chosen
        B[pivot].remove(a); B[pivot].add(z)
        B[j].remove(z); B[j].add(a)
        pending.remove(chosen)
        path.append(chosen)
    assert B[pivot] == T and len(path) == d
    return path


def brute_d(B, T, caps, col, pivot=0):
    """Independent exact monotone search (only used in small cases)."""
    memo = {}
    def go(S):
        key = tuple(frozenset(R) for R in S)
        if key in memo:
            return memo[key]
        P = S[pivot]
        if P == T:
            return True
        for j, R in enumerate(S):
            if j == pivot:
                continue
            for a in (P - T) - R:
                for z in (T - P) & R:
                    P1, R1 = (P - {a}) | {z}, (R - {z}) | {a}
                    if legal(P1, caps, col) and legal(R1, caps, col):
                        S1 = list(S)
                        S1[pivot], S1[j] = P1, R1
                        if go(S1):
                            memo[key] = True
                            return True
        memo[key] = False
        return False
    return go(B)


def tests(exhaustive=True, random=True):
    # Full static donor assignment, but two tight colours lock all
    # colour-changing direct swaps. This must be rejected by our criterion.
    caps = [2, 2, 2]
    col = [0, 0, 0, 1, 1, 1, 2, 2]
    X = [{0, 1, 3, 4}, {0, 2, 6, 7}, {3, 5, 6, 7}]
    T = {1, 2, 4, 5}
    assert assignment(X, T, caps, col, respect_lock=False)[0] == 2
    assert assignment(X, T, caps, col)[0] == 0
    assert exact_d_path(X, T, caps, col) is None and not brute_d(X, T, caps, col)
    # Feasible compatible destination: crossed static donor assignments.
    Y = [T, {0, 3, 6, 7}, {0, 3, 6, 7}]
    assert all(legal(R, caps, col) for R in X + Y)
    assert Counter(a for R in X for a in R) == Counter(a for R in Y for a in R)
    stats = Counter()
    # Exhaustive small ordered tuples and feasible pivot targets. Donor order
    # does not affect the decision, so enumerate donor multisets instead.
    for col, caps, r in ([] if not exhaustive else [([0,0,1,1,2], [1,1,1], 2),
                          ([0,0,1,1,2,2], [1,2,2], 3),
                          ([0,0,1,1,2,2], [2,2,2], 3),
                          ([0,0,0,1,1,1,2], [2,2,2], 4)]):
        bases = [set(R) for R in combinations(range(len(col)), r) if legal(R, caps, col)]
        for P in bases:
            for R, S in combinations_with_replacement(bases, 2):
                B = [P, R, S]
                for T in bases:
                    m, _, _, locked = assignment(B, T, caps, col)
                    q = exact_d_path(B, T, caps, col)
                    assert (q is not None) == brute_d(B, T, caps, col)
                    assert (m == len(P - T)) == (q is not None)
                    stats['exhaustive'] += 1
                    stats['yes'] += q is not None
                    stats['locked'] += locked
                    if locked and m < len(P-T):
                        n = assignment(B,T,caps,col,respect_lock=False)[0]
                        stats['lock_essential'] += n == len(P-T)
    print('PASS exhaustive', dict(stats), flush=True)
    rng = Random(281208)
    st = Counter()
    for trial in range(12000 if random else 0):
        r = rng.randrange(2, 7)
        nc = rng.randrange(2, 6)
        u = rng.randrange(1, r//2 + 1)
        caps = [u] + [rng.randrange(r-u, r+1) for _ in range(nc-1)]
        rng.shuffle(caps)
        n = r * 2 + rng.randrange(2, 6)
        col = [rng.randrange(nc) for _ in range(n)]
        k = rng.randrange(2, 6)
        B = []
        for _ in range(k+1):
            for attempt in range(100):
                R = set(rng.sample(range(n),r))
                if legal(R,caps,col):
                    B.append(R); break
            else:
                break
        if len(B) != k+1: continue
        T = B.pop(); m, _, _, locked = assignment(B,T,caps,col)
        q = exact_d_path(B,T,caps,col)
        assert (q is not None) == brute_d(B,T,caps,col)
        st['random'] += 1; st['yes'] += q is not None; st['locked'] += locked
        if locked and m < len(B[0]-T):
            st['lock_essential'] += assignment(B,T,caps,col,respect_lock=False)[0] == len(B[0]-T)
    print('PASS random', dict(st))


if __name__ == '__main__':
    import sys
    tests(exhaustive='--random-only' not in sys.argv,
          random='--exhaustive-only' not in sys.argv)
