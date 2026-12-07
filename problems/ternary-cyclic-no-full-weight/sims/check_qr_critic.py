#!/usr/bin/env python3
"""Direct integer verifier for the eight QR full-weight witnesses."""
from pathlib import Path
import re

CASES = [
    (181, 45, 59, 5, '1211221121222222211222211112111222222'),
    (229, 57, 169, 38, '1121222'),
    (277, 69, 113, 46, '1122222'),
    (421, 105, 67, 10, '1111212111212121221211211121122112112222222'),
    (541, 135, 313, 10, '1112111111122221222211122212111221211121111111111111111'),
    (733, 183, 477, 122, '1121222'),
    (829, 207, 69, 23, '1222221112221121222121112212222222222'),
    (2557, 639, 2013, 71, '1112222211112112221112222122222211111'),
]


def verify(n, f, h, d, signs, lean):
    assert n > 3 and n % 12 == 1 and n == 4*f+1 and f % 2 == 1
    assert all(n % k for k in range(2, n))
    assert pow(3, f, n) == 1 and all(pow(3, k, n) != 1 for k in range(1, f))
    assert pow(h, d, n) == 1
    x = [0]*n
    reps = []
    for i in range(n):
        if x[i]:
            continue
        s = int(signs[len(reps)])
        assert s in (1, 2)
        reps.append(i)
        j = i
        while not x[j]:
            x[j] = s
            j = j*h % n
        assert j == i
    assert len(reps) == len(signs) and all(t in (1, 2) for t in x)
    Q = sorted({i*i % n for i in range(1, (n+1)//2)})
    assert len(Q) == (n-1)//2
    assert sum(x) % 3 == 0
    assert all((sum(x[(k-q) % n] for q in Q)+x[k]) % 3 == 0 for k in range(n))
    mask = sum(1 << k for k, t in enumerate(x) if t == 2)
    assert int(re.search(rf'def mask{n} : Nat := (\d+)', lean)[1]) == mask
    print(f'n={n}: all {n} convolution rows PASS; Lean literal matches')


if __name__ == '__main__':
    lean = Path(__file__).with_name('QuadraticResidueCritic.lean').read_text()
    for case in CASES:
        verify(*case, lean)
