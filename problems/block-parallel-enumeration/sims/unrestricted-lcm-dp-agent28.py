"""Agent28: unrestricted cyclic schedule counting via attainable lcm states.

Supports the analytic poly(n)*W(n) reduction. W(n) counts distinct orders
of permutations on n letters, not integer partitions. The DP stores integer
BP0 counts by period; global cyclic profile-prefix blocks divide each entire
integer block by its full lcm. No expanded trace is used by this algorithm.
"""

from collections import defaultdict
from math import comb, factorial, lcm
import json


def build_dp(N):
    # D[j][s][L]: BP0 schedules on fixed s labels, lengths at most j, period L.
    D = [[{} for _ in range(N+1)] for _ in range(N+1)]
    D[0][0][1] = 1
    fac = [factorial(i) for i in range(N+1)]
    for j in range(1, N+1):
        for s in range(N+1):
            cur = defaultdict(int, D[j-1][s])
            for m in range(1, s//j+1):
                local = comb(s, j*m)*fac[j*m]//fac[m]**j
                for L, value in D[j-1][s-j*m].items():
                    cur[lcm(L, j)] += local*value
            D[j][s] = dict(cur)
    return D


def cyclic_total(D, n):
    value = 0
    for L, count in D[n][n].items():
        q, r = divmod(count, L)
        assert r == 0
        value += q
    return value


def prefix_block(D, prefix, n):
    # Prefix fixes multiplicities for lengths n,n-1,..., not actual labels.
    j, s, b, M = n, n, 1, 1
    for m in prefix:
        assert 0 <= j*m <= s
        if m:
            M *= comb(s, j*m)*factorial(j*m)//factorial(m)**j
            b = lcm(b, j)
        s -= j*m
        j -= 1
    total = 0
    for L, value in D[j][s].items():
        q, r = divmod(M*value, lcm(b, L))
        assert r == 0, (n, prefix, M, value, b, L)
        total += q
    return total


def select_profile(D, n, rank):
    # Increasing multiplicities within the descending-length profile order.
    assert 0 <= rank < cyclic_total(D, n)
    pre, remaining = [], n
    for j in range(n, 0, -1):
        for m in range(remaining//j+1):
            size = prefix_block(D, pre+[m], n)
            if rank < size:
                pre.append(m)
                remaining -= j*m
                break
            rank -= size
        else:
            raise AssertionError("rank interval exhausted")
    assert remaining == 0
    return tuple(pre), rank


def profiles(n):
    # Algebraic verifier only: enumerate all multiplicity profiles, not used
    # by the new algorithm or its claimed complexity.
    def rec(j, s, pre):
        if not j:
            if not s:
                yield tuple(pre)
            return
        for m in range(s//j+1):
            yield from rec(j-1, s-j*m, pre+[m])
    yield from rec(n, n, [])


def closed_profile_count(n, p):
    denominator = 1
    period = 1
    for i, m in enumerate(p):
        j = n-i
        denominator *= factorial(m)**j
        if m:
            period = lcm(period, j)
    q, r = divmod(factorial(n), denominator*period)
    assert r == 0
    return q


def check():
    N = 40
    D = build_dp(N)
    summaries = []
    prefix_states = 0
    ranks = 0
    for n in range(1, N+1):
        expected = 0
        count_profiles = 0
        all_prefixes = defaultdict(int)
        total = cyclic_total(D, n)
        for p in profiles(n):
            weight = closed_profile_count(n, p)
            expected += weight
            count_profiles += 1
            if n <= 12:
                for h in range(n+1):
                    all_prefixes[p[:h]] += weight
        assert total == expected, n
        for pre, value in all_prefixes.items():
            assert prefix_block(D, pre, n) == value, (n, pre)
            prefix_states += 1
        if n <= 7:
            want = []
            for p in profiles(n):
                want.extend((p, r) for r in range(closed_profile_count(n,p)))
            assert len(want) == total
            for r, pair in enumerate(want):
                assert select_profile(D, n, r) == pair
                ranks += 1
        if n <= 10 or n % 5 == 0:
            summaries.append({"n":n,"period_states":len(D[n][n]),
                              "integer_partitions":count_profiles,
                              "cyclic_count":str(total)})
    return {"status":"PASS","max_n":N,
            "all_profile_prefix_checks":prefix_states,
            "all_small_rank_checks":ranks,"summary":summaries}


if __name__ == "__main__":
    print(json.dumps(check(), indent=2))
