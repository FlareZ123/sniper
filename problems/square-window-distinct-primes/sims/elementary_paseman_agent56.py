"""Independent exact WNT 024:06 proof certificate; standard library only.
The manuscript proves the two infinite inequalities. All finite checks here
use integers, and the small-window test uses prime multiple counts, not
factorization of the interval product.
"""
from bisect import bisect_right
from math import isqrt, factorial, prod


def sieve(bound):
    is_prime = bytearray(b'\x01') * (bound + 1)
    is_prime[:2] = b'\x00\x00'
    for p in range(2, isqrt(bound) + 1):
        if is_prime[p]:
            is_prime[p*p::p] = b'\x00' * ((bound-p*p)//p+1)
    return [p for p, flag in enumerate(is_prime) if flag]


def main():
    N = 2048
    Y = 2**16
    pi_y = len(sieve(Y))
    T = 16*pi_y
    assert N < T
    ps = sieve(15*T//2)
    assert len(ps) >= N
    assert bisect_right(ps, Y) == pi_y
    # For j >= T, the primorial bound gives pi(floor(15*j/2)) < j.
    # The following finite checks fill the entire gap from N+1 to T-1.
    for j in range(N+1, T):
        assert bisect_right(ps, 15*j//2) < j, j
    # Monotone tail starts here, for A_n = P_n*n!/(n+1)^(2n).
    assert prod(ps[:N])*factorial(N) > (N+1)**(2*N)
    # Independent finite proof; evaluate exact obstruction for every small
    # odd length and count prime multiples at every center if necessary.
    Q = P = F = 1
    qi = 0
    exceptional = []
    equality = []
    tested = 0
    max_count = 0
    for L, p in enumerate(ps[:N], 1):
        P *= p
        F *= L
        while ps[qi] <= L:
            Q *= ps[qi]
            qi += 1
        if L % 2 == 0:
            continue
        c = (L-1)//2
        if P*F > Q*(c+1)**(2*L):
            continue
        exceptional.append(L)
        for k in range(c*c+1, (c+1)**2+1):
            # p divides at least one member iff the floor difference is positive.
            count = sum((k+c)//p > (k-c-1)//p for p in ps[:bisect_right(ps,k+c)])
            assert count <= L, (c,k,count)
            if count == L:
                equality.append(k)
            tested += 1
            max_count=max(max_count,count)
    assert len(exceptional) == 57 and tested == 3405
    assert equality == [4,9,14,16,34,36,64]
    print(f'pi({Y})={pi_y}; T={T}; sieve bound={15*T//2}; primes={len(ps)}')
    print(f'Checked {T-N-1} prime-index inequalities and A_{N}>1')
    print(f'Exceptional lengths={exceptional}; checked centers={tested}; equality={equality}')
    print('PASS: elementary infinite tail and independent exact finite certificate')

if __name__ == '__main__':
    main()
