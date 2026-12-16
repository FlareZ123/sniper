"""Exact four-width terrace patch and literal corral verifier."""
from itertools import accumulate


def verify_terrace(n, T):
    assert len(T) == n - 1 and sorted(T) == list(range(1, n))
    assert sorted((b-a) % n for a, b in zip(T, T[1:] + T[:1])) == list(range(1, n))


def corral(n, p, q, T):
    assert n % 2 and q > 0 and p > 0 and p + 3*q < n
    h = (n+1)//2
    W = h*n
    verify_terrace(n, T)
    v = [-q, -p-q, -p, -p-2*q, -p-3*q]
    u = T.index(v[0] % n)
    T = T[u:] + T[:u]
    assert T[:5] == [x % n for x in v]
    A, B, C, D, N = n-p, q, n-2*q, n-q, n
    assert len({A, B, C, D, N}) == 5 and min(A, B, C, D) > 0
    pair = [[A,N,B,C,D], [B,N,A,C,D]]
    triple = [[A,N,D,B,C], [B,A,N,C,D], [B,N,A,C,D]]
    rows = (triple if h % 2 else []) + pair*((h-(3 if h % 2 else 0))//2)
    assert len(rows) == h
    tail = [(b-a) % n for a,b in zip(T[4:], T[5:] + T[:1])]
    seen = set()
    answer = []
    for k, r in enumerate(rows):
        row = r + tail
        assert sorted(row) == list(range(1, n+1))
        start = -q+k*n
        joints = [(start+s) % W for s in [0] + list(accumulate(row))[:-1]]
        assert len(set(joints)) == n and not seen.intersection(joints)
        seen.update(joints)
        answer.append((start % W, row))
    assert len(seen) == W
    return answer


def graceful_to_terrace(g):
    m = len(g)
    assert sorted(g) == list(range(1, m+1))
    assert sorted(abs(a-b) for a,b in zip(g,g[1:])) == list(range(1,m))
    return g + [x+m for x in g[::-1]]


if __name__ == "__main__":
    seeds = [
        (3,4,[6,2,5,7,1,8,3,4]),
        (3,5,[8,3,6,2,9,1,10,4,5,7]),
        (5,7,[10,3,8,4,12,2,13,1,14,5,11,9,6,7]),
        (6,8,[11,3,9,6,13,1,16,2,15,4,14,5,10,12,8,7]),
        (5,9,[14,5,10,2,17,1,18,4,15,3,16,6,13,7,8,12,9,11]),
        (5,10,[16,6,11,2,20,1,18,3,19,5,17,4,15,7,14,8,9,13,10,12]),
        (6,11,[17,6,12,2,22,1,20,3,21,5,18,4,19,7,16,8,15,10,9,13,11,14]),
        (6,12,[19,7,13,2,24,1,22,4,23,3,20,6,21,5,18,8,17,9,16,11,10,14,12,15]),
        (7,13,[20,7,14,2,26,1,24,3,25,5,23,4,21,6,22,8,19,9,18,10,16,11,12,15,13,17]),
        (7,14,[22,8,15,2,28,1,26,3,27,5,25,4,23,7,24,6,21,9,20,10,19,11,17,12,13,16,14,18]),
    ]
    for p,q,g in seeds:
        n = 4*q+1
        rows = corral(n,p,q,graceful_to_terrace(g))
        print("PASS", (n+1)//2, n, len(rows)*n)
