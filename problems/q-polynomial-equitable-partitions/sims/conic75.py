"""Finite trace-certificate enumeration for integral-spectrum conic full-Q graphs.
The preceding manuscript proves n <= 16 from the variance bound.
No adjacency-matrix search is used here.
"""
from itertools import combinations


def candidates():
    out = []
    for n in range(5, 17):
        d = n // 2
        for k in range(2, (n - 1) // 2 + 1):
            if n*k % 2:
                continue
            for vals in combinations(range(-k, k), d):
                for terminal in ([None] if n % 2 else vals):
                    def moment(h):
                        return k**h + 2*sum(v**h for v in vals) - (0 if terminal is None else terminal**h)
                    if moment(1) == 0 and moment(2) == n*k and moment(3) % 6 == 0:
                        out.append((n, k, vals, terminal))
    return out


if __name__ == '__main__':
    result = candidates()
    print(*result, sep='\n')
    assert result == [(6, 2, (-2, -1, 1), -2), (7, 2, (-2, 0, 1), None)]
