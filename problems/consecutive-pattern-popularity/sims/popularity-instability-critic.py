"""Exact independent checks for popularity-instability-critic.md (Python 3)."""
from collections import Counter, defaultdict
from fractions import Fraction


def rank(w):
    return tuple(1 + sum(y < x for y in w) for x in w)


def perms_allowed(A, nmax):
    m = len(next(iter(A)))
    states = [()]
    for n in range(1, nmax + 1):
        next_states = []
        for a in states:
            for v in range(1, n + 1):
                b = tuple(x + (x >= v) for x in a) + (v,)
                if n < m or rank(b[-m:]) in A:
                    next_states.append(b)
        states = next_states
        if n >= m:
            counts = Counter(rank(a[i:i+m]) for a in states
                             for i in range(n-m+1))
            yield n, len(states), counts


def cycle_words(h, M):
    return {''.join('1' if (j+i) % h == 0 else '0'
                    for j in range(M+1)) for i in range(h)}


def period_family(h, a, b):
    M = 2*h-1
    v = '0'*(h-1)+'1'+'0'*(h-1)
    u = ['0'*i+v[:M-i] for i in range(a+1)]
    w = [v[j:]+'0'*j for j in range(b+1)]
    return (cycle_words(h, M) | {'0'*(M+1)}
            | {u[i]+u[i-1][-1] for i in range(1, a+1)}
            | {w[j-1]+'0' for j in range(1, b+1)})


def graph_stats(W, T):
    M = len(next(iter(W)))-1
    vs = {x[:-1] for x in W} | {x[1:] for x in W}
    q = '0'*(M+1)
    state = {v: (1, 0) for v in vs}
    for t in range(1, T+1):
        ns = defaultdict(lambda: (0, 0))
        for e in W:
            a, b = state.get(e[:-1], (0, 0))
            c, d = ns[e[1:]]
            ns[e[1:]] = (a+c, b+d+(a if e == q else 0))
        state = ns
        yield t, sum(a for a, b in state.values()), sum(b for a, b in state.values())


def admissible(n):
    if n == 0:
        return [""]
    a = ["0", "1"]
    for _ in range(1, n):
        a = [s+"0" for s in a] + [s+"1" for s in a if s[-1] == "0"]
    return a


def tree_family(h, b):
    k = 1
    while len(admissible(k)) < b:
        k += 1
    M = h+k
    B = [s+"0"*h for s in admissible(k)]
    B = sorted(B, key=lambda s: (s.rfind("1"), s))[:b]
    assert all(v[1:]+"0" in B for v in B)
    W = {v+"0" for v in B} | cycle_words(h, M)
    return W, "1"+"0"*M, M


def main():
    external = {tuple(map(int, s)) for s in ("1234", "1342", "3412", "4231")}
    q, p = (1, 2, 3, 4), (1, 3, 4, 2)
    for n, a, c in perms_allowed(external, 12):
        r = n-4
        assert a == 2**r+3 and c[p] == 2**r
        assert c[q] == (Fraction(r, 2)-1)*2**r+2*r+2
    for n, a, c in perms_allowed(external-{p}, 12):
        assert a == 3 and c[q] == n-3
    A = {tuple(map(int, s)) for s in ("4321", "1243", "1324", "2143", "1423")}
    q4, p4, sink = (4, 3, 2, 1), (1, 2, 4, 3), (1, 4, 2, 3)
    for n, a, c in perms_allowed(A, 12):
        assert a == 5+(n % 2) and c[q4] == n-3
    for n, a, c in perms_allowed(A-{sink}, 12):
        assert a == 4 and c[p4] == 1 and c[q4] == n-3
    for n, a, c in perms_allowed(A-{sink, p4}, 12):
        assert a == 3 and c[q4] == n-3

    checks = 0
    for h in range(2, 12):
        for a in range(1, h):
            for b in range(1, h):
                W = period_family(h, a, b)
                assert all("11" not in e for e in W)
                assert len(W) == h+a+b+1
                for t, N, Q in graph_stats(W, 3*h+5):
                    if t > a+b:
                        C = sum((i+j-t) % h == 0 for i in range(1, a+1)
                                for j in range(1, b+1))
                        assert N == h+a+b+1+C and Q == t
                        checks += 1
    print("Agent 28 and external: 45 exact n-cases; new periodic construction:", checks, "exact checks")

    cases = 0
    for h in range(2, 13):
        for b in [2, 3, 4, 5, 8, 13, 23, 55, 100, 200]:
            W, p, M = tree_family(h, b)
            assert len(W) == b+h and p in W
            for t, N, Q in graph_stats(W, M+10):
                assert N == b+h
                if t > M:
                    assert b*(t-M) <= Q <= b*t
                cases += 1
            for t, N, Q in graph_stats(W-{p}, M+10):
                if t > M:
                    assert N == h+1 and Q == t
                cases += 1
    print("Tree family exact checks:", cases)


if __name__ == "__main__":
    main()
