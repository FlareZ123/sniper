from itertools import combinations, permutations
def partitions(n, cap):
    if n == 0:
        yield ()
    for x in range(min(n, cap), 0, -1):
        for p in partitions(n-x, x):
            yield (x,) + p
def configurations():
    for p in partitions(13, 13):
        if sum(x*x for x in p) < 65:
            continue
        k = len(p)
        for r in range(min(k-1, 5)+1):
            if k > 2**r:
                continue
            base = [0] + [1<<i for i in range(r)]
            pool = [i for i in range(2**r) if i not in base]
            seen = set()
            for extra in combinations(pool, k-r-1):
                supp = base + list(extra)
                for tail in set(permutations(p[1:])):
                    weights = (p[0],) + tail
                    shift = 0
                    for a,w in zip(supp,weights):
                        if w % 2:
                            shift ^= a
                    f = [0]*32
                    for a,w in zip(supp,weights):
                        f[a^shift] = w
                    seen.add(tuple(f))
            yield from sorted(seen)
if __name__ == "__main__":
    rows = list(configurations())
    assert len(rows) == len(set(rows)) == 95
    for row in rows:
        print(*row)
