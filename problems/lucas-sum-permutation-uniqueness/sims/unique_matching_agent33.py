"""Independent alternating-cycle checker for Lucas and Fibonacci uniqueness."""
from bisect import bisect_right

def targets(kind, limit):
    v = [2, 1] if kind == "Lucas" else [0, 1]
    while max(v) <= limit:
        v.append(v[-1]+v[-2])
    return sorted(set(v)-{0}), v

def greedy(k, S):
    p = [0]*(k+1)
    while k:
        s = S[bisect_right(S, 2*k)-1]
        t = s-k-1
        assert 0 <= t < k
        for i in range(t+1, k+1):
            p[i] = s-i
        k = t
    return p

def unique(k,S):
    p = greedy(k,S)
    assert sorted(p[1:]) == list(range(1,k+1))
    deg = [0]*(k+1)
    adj = [[] for _ in range(k+1)]
    for i in range(1,k+1):
        for s in S:
            j = s-i
            if j > k:
                break
            if j >= 1 and p[j] != i:
                adj[i].append(p[j])
                deg[p[j]] += 1
    queue = [i for i in range(1,k+1) if deg[i]==0]
    for i in queue:
        for j in adj[i]:
            deg[j] -= 1
            if deg[j]==0:
                queue.append(j)
    return len(queue)==k

if __name__ == "__main__":
    N=1499
    luc, _ = targets("Lucas", 4*N)
    fib, F = targets("Fibonacci", 4*N)
    expected_luc = {1} | {F[j+1]-int(j%4 in (1,2)) for j in range(3,len(F)-1)}
    # Hughes's independently established Layman recurrence
    w = [0,1,2]
    for n in range(3,len(F)-2):
        w.append(F[n+2]-w[n-2]-1)
    for S, expected, label in ((luc,expected_luc,"Lucas"),(fib,set(w),"Fibonacci")):
        actual = []
        for k in range(1,N+1):
            u = unique(k,S)
            assert u == (k in expected), (label,k)
            if u:
                actual.append(k)
        print(label, "PASS through", N, actual)
