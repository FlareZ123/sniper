"""Regenerate the blue-track/red-core path replacement coefficients.

For each red edge F, delete F to obtain the 7-edge red core path. Each blue
track uv is bounded above by the red-core u-v subpath by longest-path
maximality. Summing these eight inequalities counts each red-core edge once
per blue edge crossing the corresponding path cut.
"""

RED = [(i, (i + 1) % 8) for i in range(8)]
BLUE = [(0, 1), (1, 6), (6, 7), (7, 5), (5, 3), (3, 4), (4, 2), (2, 0)]
EXPECTED = {
    (0, 1): [2, 4, 6, 4, 4, 4, 2],
    (1, 2): [2, 4, 2, 2, 4, 2, 2],
    (2, 3): [2, 2, 2, 4, 2, 4, 2],
    (3, 4): [2, 4, 6, 4, 6, 4, 2],
    (4, 5): [2, 4, 2, 4, 2, 2, 2],
    (5, 6): [2, 2, 4, 2, 2, 4, 2],
    (6, 7): [2, 4, 4, 4, 6, 4, 2],
    (7, 0): [2, 2, 2, 4, 2, 2, 2],
}


def coefficients(f):
    i = RED.index(f)
    # The core path starts at the head of F and follows the red cycle to its tail.
    start = (i + 1) % 8
    path = [(start + j) % 8 for j in range(8)]
    position = {v: j for j, v in enumerate(path)}
    coeff = [0] * 7
    for u, v in BLUE:
        lo, hi = sorted((position[u], position[v]))
        for j in range(lo, hi):
            coeff[j] += 1
    return path, coeff


def main():
    for f in RED:
        path, coeff = coefficients(f)
        assert coeff == EXPECTED[f], (f, path, coeff, EXPECTED[f])
        core_edges = list(zip(path, path[1:]))
        print(f"F={f}: core={core_edges}; coefficients={coeff}")


if __name__ == "__main__":
    main()
