"""Exact finite remainder for even-order punctured 1-designs (stdlib only)."""
from itertools import combinations
from math import prod


def types(n, lo=1):
    """Invariant factors d1|...|dr, all di>=2, product n."""
    if n == 1:
        yield ()
    for d in range(max(lo, 2), n + 1):
        if n % d == 0 and d % lo == 0:
            for rest in types(n // d, d):
                yield (d,) + rest


def add_table(ds):
    n = prod(ds)
    coords = []
    for x in range(n):
        c = []
        for d in ds:
            c.append(x % d)
            x //= d
        coords.append(c)

    def index(c):
        s = 0
        for x, d in reversed(list(zip(c, ds))):
            s = s*d + x
        return s

    return [[index([(x+y) % d for x, y, d in zip(a, b, ds)])
             for b in coords] for a in coords]


def scan(ds):
    n = prod(ds)
    K = n//2 - 1  # complement in the n-1 point ground set
    add = add_table(ds)
    dp = [[0]*n for _ in range(K+1)]
    dp[0][0] = 1
    for a in range(1, n):
        perm = add[a]
        for k in range(K, 0, -1):
            old, new = dp[k-1], dp[k]
            for x, y in enumerate(perm):
                new[y] += old[x]
    candidates = [[dp[k][x] > 0 and k*dp[k][x] % (n-1) == 0
                   for x in range(n)] for k in range(K+1)]
    for a in range(1, n):
        perm = add[a]
        prev = [1] + [0]*(n-1)  # D_a(0,x)
        for k in range(1, K+1):
            included = [0]*n
            for x, y in enumerate(perm):
                included[y] = prev[x]  # D_a(k-1,y-a)
            for x in range(n):
                if candidates[k][x] and (n-1)*included[x] != k*dp[k][x]:
                    candidates[k][x] = False
            prev = [d-i for d, i in zip(dp[k], included)]
            assert min(prev) >= 0
            # Independent literal subset loop for small cases.
            if n <= 12:
                literal = [0]*n
                for B in combinations((u for u in range(1,n) if u != a), k-1):
                    s = a
                    for u in B:
                        s = add[s][u]
                    literal[s] += 1
                assert included == literal
    nonempty = sum(dp[k][x] > 0 for k in range(2,K+1) for x in range(n))
    return ([(k,x,dp[k][x]) for k in range(2,K+1) for x in range(n)
             if candidates[k][x]], nonempty)


if __name__ == '__main__':
    groups = binary = parameters = 0
    for n in range(4,72,2):
        seen = set()
        for ds in types(n):
            assert ds not in seen and prod(ds) == n
            assert all(b % a == 0 for a,b in zip(ds,ds[1:]))
            seen.add(ds)
            groups += 1
            ans, nonempty = scan(ds)
            parameters += nonempty
            if ds[-1] == 2:
                binary += len(ans)
                assert all(x == 0 for k,x,b in ans)
                assert [k for k,x,b in ans] == list(range(3,n//2))
            else:
                assert not ans, (ds,ans)
    assert groups == 81 and binary == 48
    print(f'PASS even_groups={groups} nonempty_reduced_parameters={parameters} '
          f'binary_positives={binary} non_elementary_positives=0')
