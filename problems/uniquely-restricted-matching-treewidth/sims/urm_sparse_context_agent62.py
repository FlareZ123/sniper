from itertools import permutations
from functools import lru_cache

# Rows are b vertices, columns a vertices; all diagonals present.
# Direct capped permanent, deliberately independent of directed cycle tests.
def unique(rows):
    n = len(rows)
    @lru_cache(None)
    def p(mask):
        if not mask:
            return 1
        i = n - mask.bit_count()
        total = 0
        opts = mask & rows[i]
        while opts:
            bit = opts & -opts
            opts ^= bit
            total += p(mask ^ bit)
            if total >= 2:
                return 2
        return total
    return p((1 << n) - 1) == 1


def instance(pi, sigma=None, reverse_pair=None, stretch=1):
    k = len(pi)
    arcs = []
    n = k
    def subdivide(u, v, length):
        nonlocal n
        for _ in range(length - 1):
            arcs.append((u, n))
            u = n
            n += 1
        arcs.append((u, v))
    for i, j in zip(pi, pi[1:]):
        subdivide(i, j, stretch)
    if sigma is not None:
        for i, j in zip(sigma, sigma[1:]):
            subdivide(i, j, max(2, stretch))
    if reverse_pair is not None:
        i, j = reverse_pair
        subdivide(j, i, max(2, stretch))
    rows = [1 << i for i in range(n)]
    for i, j in arcs:
        assert i != j and not (rows[i] >> j) & 1
        rows[i] |= 1 << j
    assert max(map(int.bit_count, rows)) <= 3
    assert max(sum((r >> j) & 1 for r in rows) for j in range(n)) <= 3
    return rows


def main():
    rank = comparison = stretched = 0
    for k in range(2, 8):
        perms = list(permutations(range(k)))
        firsts = perms if k <= 4 else perms[:1]
        for pi in firsts:
            for sigma in perms:
                assert unique(instance(pi, sigma)) == (pi == sigma)
                rank += 1
        for pi in perms if k <= 6 else perms[:1]:
            position = {v: i for i, v in enumerate(pi)}
            for i in range(k):
                for j in range(k):
                    if i != j:
                        assert unique(instance(pi, reverse_pair=(i,j))) == (position[j] < position[i])
                        comparison += 1
    for k in range(2, 5):
        for pi in permutations(range(k)):
            for sigma in permutations(range(k)):
                assert unique(instance(pi, sigma, stretch=3)) == (pi == sigma)
                stretched += 1
    print('PASS identity queries', rank, 'three-edge comparison queries', comparison, 'stretched identity queries', stretched)

if __name__ == '__main__':
    main()
