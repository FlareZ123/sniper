"""Exact scalar proof certificate; no graph census or floating-point math."""
from fractions import Fraction as F

TARGET = F(11, 130)


def lower(B, H, u):
    N = 4 - B
    L = N + u
    a = u - H + 2
    l = max(F(0), F(a), F(2 * N, 3 * H + L))
    A = F(3 * H, 4) + F(27 * a, 20) - F(B, 4)
    C = F(4 * H - H * H - B + a, 4)
    K = F(B - a, 36)
    # Four nonnegative linear combinations of the universal constraints.
    dual = (K + F(11, 180) * l, K + C / 10 + l / 90,
            K + F(11, 288) * A, K + A / 99 + F(89, 990) * C)
    # Independent optimum of the one-variable piecewise-linear relaxation.
    q = max(l, min(5 * A / 8, 10 * (A - C) / 11))
    s = max(F(0), A - F(8, 5) * q, C - q / 2)
    assert max(dual) == K + F(11, 180) * q + s / 10
    return max(dual)


def main():
    vals = []
    for B in range(4):
        maxH = int(F(324, 5) * TARGET - F(22, 15) * B)
        for H in range(1, maxH + 1):
            maxu = int(F(H - 2) + 30 * (TARGET - F(B, 36)))
            if maxu < 0:
                continue
            row = [lower(B, H, u) for u in range(maxu + 1)]
            vals += [(v, B, H, u) for u, v in enumerate(row)]
            assert min(row) >= TARGET
            print(f'B={B} H={H} u=0..{maxu}: min {min(row)}')
    assert len(vals) == 33
    assert min(vals) == (TARGET, 0, 3, 0)
    assert TARGET - F(1, 12) == F(1, 780)
    print(f'PASS: {len(vals)} exact cases; minimum = {min(vals)}')


if __name__ == '__main__':
    main()
