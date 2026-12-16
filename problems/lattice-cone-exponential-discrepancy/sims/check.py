from math import isqrt


def row_sum(m: int) -> int:
    n = isqrt(m // 2)
    f = [isqrt(m - k*k) - k for k in range(n+1)]
    assert f[-1] >= 0
    assert all(1 <= a-b <= 2 for a, b in zip(f, f[1:]))
    s = sum(x % 2 == 0 for x in f)
    assert 2*s >= 2*n - isqrt(m)
    return s


def brute(m: int) -> int:
    return sum((-1)**(x-k) for k in range(isqrt(m//2)+1)
               for x in range(k, isqrt(m-k*k)+1))


for m in range(10001):
    a = row_sum(m)
    if m <= 1000:
        assert a == brute(m)
for r in (100, 1000, 10000, 100000):
    print(r, row_sum(r*r))
print('PASS: 10001 squared-radius checks, 1001 independent brute-force sums, 4 large-radius checks.')
