from itertools import combinations

N = 6
EDGES = tuple(range(N))

def selected_components(mask):
    selected = {i for i in EDGES if (mask >> i) & 1}
    if not selected:
        return 0
    if len(selected) == N:
        return 1
    return sum(1 for i in selected if (i - 1) % N not in selected)

def polynomial_power(base, exponent):
    out = [1]
    for _ in range(exponent):
        nxt = [0] * (len(out) + len(base) - 1)
        for i, a in enumerate(out):
            for j, b in enumerate(base):
                nxt[i + j] += a * b
        out = nxt
    return out

def main():
    exceptional = []
    for k in range(N + 1):
        for subset in combinations(EDGES, k):
            mask = sum(1 << i for i in subset)
            b_edges = N - k
            components = selected_components(mask)
            if b_edges == 3 and components == 3:
                exceptional.append(tuple(subset))
            elif b_edges == 3:
                assert components <= 2, (subset, components)
            elif b_edges >= 4:
                assert components <= 2, (subset, b_edges, components)
            # For b_edges <= 2, loop/parallel B-relations reduce to a forest.
    assert exceptional == [(0, 2, 4), (1, 3, 5)], exceptional
    print("subset classification: PASS; exceptional D-edge sets:", exceptional)
    for m in range(4, 13):
        F = [1] * (m - 2)  # 1 + t + ... + t^(m-3)
        coeffs = polynomial_power(F, 3)
        multiplicities = [2 * c for c in coeffs]
        start = 5 * (m - 2)
        assert sum(multiplicities) == 2 * (m - 2) ** 3
        assert all(c > 0 for c in multiplicities)
        assert len(multiplicities) == 3 * (m - 3) + 1
        print(f"m={m}: factor={m*(m-2)}, delta=[{start},{start+len(coeffs)-1}], multiplicities={multiplicities}, total={sum(multiplicities)}")

if __name__ == "__main__":
    main()