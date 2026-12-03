"""Diagnostic for the exact gap formula and bound. No external dependencies."""
def main():
    count = 0
    for k in range(3, 201):
        C = k * (k - 1)
        g = run = 0
        for a in range(C - 1, -1, -1):
            # Every n>=C is in <k,k+1>; n=hk+j belongs iff j<=h.
            run = 0 if a % k <= a // k else run + 1
            g = max(g, run)
            x = C - a
            r = (x + k - 1) // k
            s = x - (r - 1) * k
            assert g == max(r - 1, min(r, s)), (k, a, g, r, s)
            assert g <= k - 1
            if x >= 2 * k:
                assert x - 2 * g >= 2 * k - 4, (k, a, g)
            count += 1
        t = 2 * k - 2
        M = 2 * t + 2 * (k - 1) - 1
        T = C + 2 * k - 1
        B = T + M - 1
        assert B == k * k + 7 * k - 9
        assert B >= 2 * M - 1
    print("PASS", count, "exact tail-gap values for k=3..200")


if __name__ == "__main__":
    main()
