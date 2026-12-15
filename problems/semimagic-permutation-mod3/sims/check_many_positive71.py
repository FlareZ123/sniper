#!/usr/bin/env python3
"""Exact witnesses for the new C-zero-up branch, with h=3r and r=1 mod 3.
Not an implementation of arbitrary-instance polytope rounding; the theorem is analytic.
"""


def cyclic_positions(total_slots, counts):
    start = 0
    for count in counts:
        assert 0 <= count <= total_slots
        yield [(start + j) % total_slots for j in range(count)]
        start = (start + count) % total_slots


def build(n, b, r):
    assert n % 3 == 0 and b >= 7 and b % 3 == 1 and r >= 1 and r % 3 == 1
    k, l, h = n // 3, (b - 1) // 3, 3 * r
    g, m = n - h, n - b - 2
    M = max(27, 2 * r)
    assert 2 * g >= b * (h + 4) and n >= 4 * M + b + 10 and k >= 4 * b + 13
    assert k >= 2 * l + 2 and m >= k
    # r copies of three residual types. Only the first type has negative demand.
    row0 = [-1] * b + [0] * (m + 2)
    row1 = [1] * (b + m) + [-1, -1]
    row2 = [-1] * b + [1] * m + [0, 0]
    template = [1] * b + [-1] * (n - b)
    residual = [row0[:] for _ in range(r)] + [row1[:] for _ in range(r)] + [row2[:] for _ in range(r)]
    orig = [x[:] for x in residual] + [template[:] for _ in range(g)]
    assert all(sum(x) % 3 == 2 for x in orig)
    assert all(sum(col) % 3 == 2 for col in zip(*orig))
    # The first r rows have q=b, p=0, no C negatives, and up-demand l-1>0.
    # Each B column is zero-free with q=2r and p=r; its available up budget
    # is immaterial here: no B negative correction is used by this lift.
    assert all(not any(x == -1 for x in row[b:]) and (sum(row)-(-4))//3 == -(l-1) for row in residual[:r])
    demands = [l - 1] * r + [k] * r + [k - 2*l] * r
    assert sum(demands) == r * (2*k-l-1) <= r*m
    for i, inds in enumerate(cyclic_positions(m, demands)):
        for j in inds:
            residual[i][b+j] += 3 if i < r else -3
    assert all(sum(row) == -4 and sum(max(0,x) for x in row) <= 2*k-2 for row in residual)
    apos, fneg = [], []
    for j, col in enumerate(zip(*residual)):
        P, N = sum(max(0,x) for x in col), sum(max(0,-x) for x in col)
        R = P-N
        if j < b:
            assert 2*P+N <= 2*h-2 and (g+R+4) % 3 == 0
            a = (g+R+4)//3
            assert 0 <= a <= g
            apos.append(a)
        else:
            assert P+2*N <= 2*h+2 and (g-4-R) % 3 == 0
            f = (g-4-R)//3
            assert 0 <= f <= g
            fneg.append(f)
    assert sum(fneg)-sum(apos) == g*(k-2*l-2)
    assert sum(apos) <= (l+1)*g
    # Balanced cyclic slots use the same starting row in both blocks.
    lifts = [template[:] for _ in range(g)]
    for j, inds in enumerate(cyclic_positions(g, apos)):
        for i in inds:
            lifts[i][j] -= 3
    for j, inds in enumerate(cyclic_positions(g, fneg), b):
        for i in inds:
            lifts[i][j] += 3
    A = residual+lifts
    for line in A + list(zip(*A)):
        P, N = sum(max(0,x) for x in line), sum(max(0,-x) for x in line)
        assert P-N == -4 and P <= 2*k-2 and N <= 2*k+2
    assert all((x-y)%3 == 0 for row1,row2 in zip(A,orig) for x,y in zip(row1,row2))
    previous_quadratic = 2*n >= 6*h*h+h*(b+4)
    print(f'PASS n={n} b={b} h={h} zero_up={r*(l-1)} earlier_quadratic_condition={previous_quadratic}')


if __name__ == '__main__':
    for b,r in [(7,1),(10,1),(13,1),(22,1),(7,31),(10,31),(13,31),(22,10)]:
        h=3*r
        threshold=max((b*(h+4)+2*h+1)//2,4*max(27,2*r)+b+10,12*b+39)
        n=3*((threshold+2)//3)
        build(n,b,r)
