#!/usr/bin/env python3
"""Independent literal and large-width checks of fixed-operation XOR formula."""
from random import Random
from check_upper_agent150 import direct


def closed(a, b, c):
    X = a ^ b ^ c
    H = 1 << X.bit_length()
    x, y, z = a % H, b % H, c % H
    u, v, w = ((b & c) // H * H, (a & c) // H * H,
               (a & b) // H * H)
    answer = u*v + u*w + v*w + u*x + v*y + w*z
    if X:
        p = H // 2
        bits = [x >= p, y >= p, z >= p]
        residues = [x % p, y % p, z % p]
        if all(bits):
            x, y, z = residues
            answer += p*p + x*y + x*z + y*z
        else:
            assert sum(bits) == 1
            x, y = [r for r, bit in zip(residues, bits) if not bit]
            answer += x*y
    return answer


def main():
    cases = 0
    for n in range(7):
        N = 1 << n
        for a in range(N+1):
            for b in range(N+1):
                hist = [0]*N
                for x in range(N-a, N):
                    for y in range(N-b, N):
                        hist[x ^ y] += 1
                count = 0
                for t in range(N+1):
                    if t:
                        count += hist[N-t]
                    predicted = a*b - closed(a, b, N-t)
                    assert count == predicted, (n, a, b, t, count, predicted)
                    cases += 1
    rng = Random(150)
    wide = 0
    # Verify both ordinary triples and the special XOR=0 branch at huge widths.
    for bits in (1, 2, 8, 64, 128, 256, 1024):
        for _ in range(1000):
            a, b = [rng.getrandbits(bits) for _ in range(2)]
            for c in (rng.getrandbits(bits), a ^ b):
                assert closed(a, b, c) == direct(a, b, c), (a, b, c)
                wide += 1
    print(f'PASS {cases} literal unequal-upper cases, {wide} wide comparisons')


if __name__ == '__main__':
    main()
