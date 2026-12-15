#!/usr/bin/env python3
"""Finite exact checks for the ambient equilateral construction (not Q9.1)."""
from itertools import combinations
from random import Random


def is_prime(n: int) -> bool:
    return n >= 2 and all(n % d for d in range(2, int(n**0.5) + 1))


def dot(x: tuple[int, ...], y: tuple[int, ...], p: int) -> int:
    return sum(a * b for a, b in zip(x, y)) % p


def norm(x: tuple[int, ...], p: int) -> int:
    return dot(x, x, p)


def main() -> None:
    rng = Random(20261215)
    primes = [p for p in range(5, 102) if is_prime(p)]
    constructions = 0
    block_scalings = 0
    for p in primes:
        squares = {(x * x) % p for x in range(p)}
        for c in range(p):
            assert any((x + y) % p == c for x in squares for y in squares)

        for t in range(1, p):
            target = (t * pow(2, -1, p)) % p
            a, b = next(
                (x, y)
                for x in range(p)
                for y in range(p)
                if (x * x + y * y) % p == target
            )
            vectors = []
            for i in range(48):
                v = [0] * 96
                v[2 * i] = a
                v[2 * i + 1] = b
                vectors.append(tuple(v))
            for u, v in combinations(vectors, 2):
                delta = tuple((x - y) % p for x, y in zip(u, v))
                assert norm(delta, p) == t, (p, t, u, v)
            constructions += 1

        for _ in range(200):
            x = tuple(rng.randrange(p) for _ in range(17))
            y = tuple(rng.randrange(p) for _ in range(17))
            lhs = norm(tuple((a - b) % p for a, b in zip(x, y)), p)
            rhs = (norm(x, p) + norm(y, p) - 2 * dot(x, y, p)) % p
            assert lhs == rhs

        for _ in range(1000):
            k = rng.randrange(1, p)
            c = rng.randrange(p)
            d = rng.randrange(p)
            lhs = (2 * (k * c + k * (k - 1) * d) - 2 * k * k * d) % p
            rhs = (2 * k * (c - d)) % p
            assert lhs == rhs
            block_scalings += 1

    print(
        f"PASS: {len(primes)} primes, {constructions} (p,t) ambient "
        "equilateral constructions of size 48, and "
        f"{len(primes) * 200} random polarization checks, and {block_scalings} random block-scaling checks."
    )


if __name__ == "__main__":
    main()
