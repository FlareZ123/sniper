from itertools import permutations


def weak_width(order):
    """Largest directed-weak reachability set in a coherently oriented path."""
    n = len(order)
    pos = [0] * n
    for rank, vertex in enumerate(order):
        pos[vertex] = rank
    worst = 0
    for y in range(n):
        count = 0
        for x in range(n):
            lo, hi = sorted((x, y))
            if pos[x] == min(pos[lo:hi + 1]):
                count += 1
        worst = max(worst, count)
    return worst


def expected_width(n):
    # ceil(log_2(n+1)), with integer arithmetic only.
    return n.bit_length()


def check_orientation_plus(n, bits):
    # Bit i orients edge i--(i+1): 0 is i -> i+1, 1 is i+1 -> i.
    indeg = [0] * n
    out = [[] for _ in range(n)]
    arcs = []
    for i in range(n - 1):
        u, v = (i, i + 1) if not (bits >> i) & 1 else (i + 1, i)
        out[u].append(v)
        indeg[v] += 1
        arcs.append((u, v))
    queue = [v for v in range(n) if indeg[v] == 0]
    order = []
    while queue:
        u = queue.pop()
        order.append(u)
        for v in out[u]:
            indeg[v] -= 1
            if indeg[v] == 0:
                queue.append(v)
    assert len(order) == n
    pos = [0] * n
    for rank, vertex in enumerate(order):
        pos[vertex] = rank
    assert all(pos[v] > pos[u] for u, v in arcs)

    for y in range(n):
        seen = {y}
        stack = [y]
        while stack:
            u = stack.pop()
            for v in out[u]:
                if v not in seen:
                    seen.add(v)
                    stack.append(v)
        plus = {x for x in seen if pos[x] <= pos[y]}
        assert plus == {y}, (n, bits, y, order, plus)


def main():
    for n in range(2, 9):
        target = expected_width(n)
        best = n + 1
        count = 0
        for order in permutations(range(n)):
            best = min(best, weak_width(order))
            count += 1
        assert best == target, (n, best, target)
        for bits in range(1 << (n - 1)):
            check_orientation_plus(n, bits)
        print(f"n={n}: exact two-sided width={best}, expected={target}; "
              f"{count} orders and {1 << (n - 1)} orientations PASS")
    print("all path-family checks PASS")


if __name__ == "__main__":
    main()
