"""Exact small prime-gap certificate used by balanced-prime-obstruction-agent16.md."""
from math import isqrt

N = 2_000_000
sieve = bytearray(b"\x01") * (N + 1)
sieve[:2] = b"\x00\x00"
for p in range(2, isqrt(N) + 1):
    if sieve[p]:
        sieve[p*p::p] = b"\x00" * (((N-p*p)//p)+1)
primes = [p for p in range(2, N+1) if sieve[p]]
gap = max(b-a for a,b in zip(primes, primes[1:]))
assert len(primes) == 148933 and primes[-1] == 1999993 and gap == 132
assert primes[-1] > 1600000 and gap < 257
print("count", len(primes), "last", primes[-1], "max gap", gap)
