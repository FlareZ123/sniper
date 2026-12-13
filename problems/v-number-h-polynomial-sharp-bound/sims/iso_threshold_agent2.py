#!/usr/bin/env python3
"""Integer upper bound for ordinary packing decompositions, not a graph census.

See optimal-fixed-color-threshold-agent2.md, especially Sections 1 and 5.
F[D] bounds all ordinary connected graphs at deficit D; K[j] bounds the
sum of orders of residual nonexceptional components with deficits summing
to j (each below C). Residue rounding uses D=(k-1)n-2kv.
"""
def calc(k):
    assert k >= 5
    C = k*(k-3)
    B = (k+1)*(k-3)
    F = [-1]*B
    witness = [None]*B
    K = [-1]*B
    K[0] = 0
    for D in range(k-3, B):
        def offer(n, tag):
            if n >= 1 and n > F[D]:
                F[D], witness[D] = n, tag

        def roundn(n):
            for m in range(n, max(0, n-2*k), -1):
                if ((k-1)*m-D) % (2*k) == 0:
                    return m
            return -1

        # Connected subcubic base, excluding K2 and C5 as graph types.
        # n=5 with v<=1 is valid; the exceptional C5 has v=2.
        for n in range(1, (3*D+2*k)//(k-3)+1):
            if n == 2:
                continue
            vmax = 0 if n == 1 else 1 if n <= 5 else (n+1)//3
            numerator = (k-1)*n-D
            if numerator >= 0 and numerator % (2*k) == 0 and numerator//(2*k) <= vmax:
                offer(n, ("base", n))

        def rec(g, b, tag):
            if not k-3 <= g <= D:
                return
            for j in range(D-g, -1, -2*k):
                if K[j] >= 0:
                    offer(roundn(b+K[j]), (tag, g, b, j, K[j]))

        for d in range(4, (D+k-1)//(k-3)+1):
            for q2 in range(d):
                for q5 in range(2*d-2-2*q2+1):
                    g = (k-1)*d-k-1-2*q2+(k-5)*q5
                    rec(g, d+1+2*q2+5*q5, ("pure", d, q2, q5))
        for a in range(1, min(k-1, D//(k-3))+1):
            for m in range(D//(k-3)-a+1):
                for x in range(D//(k-3)-a-m+1):
                    for h in range((D-(k-3)*(a+m+x))//2+1):
                        for z in range((h+k-1)//k, h//(k-a)+1):
                            s = k*z-h
                            if m > a+s:
                                continue
                            for q2 in range(x+1):
                                for q5 in range(2*x-2*q2+1):
                                    g = (k-3)*(a+m)+2*h+(k-1)*x-2*q2+(k-5)*q5
                                    b = 3*a+3*m+2*s+x+2*q2+5*q5
                                    rec(g, b, ("good", a, m, x, h, z, s, q2, q5))
        if D < C and F[D] >= 0:
            # Positive D, upward update permits any number of components.
            for j in range(D, B):
                if K[j-D] >= 0:
                    K[j] = max(K[j], K[j-D]+F[D])
    bad = (-1, None)
    for D in range(k-3, B):
        # Both the residue and t repeat after 2k consecutive orders.
        for n in range(F[D], max(0, F[D]-2*k), -1):
            t = (n-k) % 2
            if ((k-1)*n-D) % (2*k) == 0 and D < (k+t)*(k-3):
                bad = max(bad, (n, D))
                break
    return bad, witness[bad[1]] if bad[1] is not None else None, F

if __name__ == "__main__":
    import sys
    for k in map(int, sys.argv[1:] or [5]):
        bad, w, F = calc(k)
        print(k, bad, w, "F", F, "clique lower", (k-1)*(2*k-5),
              "sufficient threshold", max(3*(k+1), bad[0]+1))
        if k == 5:
            assert bad == (30, 10)
