"""Direct finite corroboration of the Director's even trace constructions."""
from math import comb

def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0

def degree_max(F, n):
    full = (1 << n) - 1
    best = 0
    for A in F:
        c = full ^ A
        B = c
        d = 0
        while True:
            d += B in F
            if B == 0:
                break
            B = (B - 1) & c
        best = max(best, d)
    return best

for k in range(2, 9):
    n = 2*k
    U = sum(C(n, j) for j in range(k, n+1))
    T, x = 3, 4
    F = {A for A in range(1 << n)
         if A.bit_count() >= k+1
         or (A.bit_count() == k and not (A & T == T and not A & x))
         or (A.bit_count() == k-1 and A & x and not A & T)}
    assert len(F) == U and degree_max(F, n) == 3
    print("equality", k, len(F), 3)
    if k <= 7:
        for s in range(1, k+1):
            T = (1 << (2*s)) - 1
            F = {A for A in range(1 << n)
                 if A.bit_count() >= k+1
                 or (A.bit_count() == k and (A & T).bit_count() <= s)
                 or (A.bit_count() == k-1 and (A & T).bit_count() <= s-1)}
            L = 1 + (s+1)*(s+2)//2
            delta = sum(C(2*s,i)*(C(2*k-2*s,k-1-i)-C(2*k-2*s,k-i))
                        for i in range(s))
            assert delta > 0 and len(F) == U+delta and degree_max(F, n) == L
        print("all triangular thresholds", k, "passed")
