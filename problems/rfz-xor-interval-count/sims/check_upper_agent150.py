#!/usr/bin/env python3
"""Independent exact regression for unequal upper binary intervals."""


def direct(a, b, c):
    parity = a ^ b ^ c
    total = 0
    for i in range(max(a, b, c).bit_length()):
        p = 1 << i
        if parity >= 2*p:
            continue
        bits = tuple(bool(x & p) for x in (a, b, c))
        low = tuple(x % p for x in (a, b, c))
        on = sum(bits)
        if on == 1:
            x, y = [v for bit, v in zip(bits, low) if not bit]
            total += x*y
        elif on == 2:
            total += p*next(v for bit, v in zip(bits, low) if not bit)
        elif on == 3:
            x, y, z = low
            total += p*p+x*y+x*z+y*z
    return total


def main():
    cases = 0
    # Count with literal upper-interval x,y and the uniquely determined z.
    # This avoids using mask reversal, the key source-level translation.
    for n in range(0, 7):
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
                    predicted = a*b-direct(a,b,N-t)
                    assert count == predicted, (n,a,b,t,count,predicted)
                    cases += 1
    print(f'PASS {cases} literal unequal-upper interval cases; n=0..6')


if __name__ == '__main__':
    main()
