from itertools import permutations


def max_weak_reachability(n, order):
    rank = {v: i for i, v in enumerate(order)}
    maximum = 0
    for v in range(n):
        size = 0
        for u in range(n):
            lo, hi = sorted((u, v))
            if rank[u] == min(rank[x] for x in range(lo, hi + 1)):
                size += 1
        maximum = max(maximum, size)
    return maximum


for n in range(1, 9):
    optimum = min(
        max_weak_reachability(n, order)
        for order in permutations(range(n))
    )
    exact = n.bit_length()  # ceil(log_2(n + 1))
    assert optimum == exact, (n, optimum, exact)
    print(f"n={n}: exact minimum maximum weak-reachability size = {optimum}")

print("PASS: all path orders through n=8 agree with ceil(log_2(n+1)).")