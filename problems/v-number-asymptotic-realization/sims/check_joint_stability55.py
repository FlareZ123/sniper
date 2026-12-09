#!/usr/bin/env python3
"""Independent literal sumset and socle test; not the universal proof."""
from bisect import bisect_right


def run():
    powers = checked = 0
    for r in range(1, 13):
        for v in range(1, 13):
            F = 2*v+1
            B = F*(3*r+1)
            D = B+3*F
            T = {0, F, F+2, 2*F, 3*F}
            A = {a+j*B for a in T for j in (0, 1)}
            assert len(A) == 10
            S = {0}
            for k in range(1, 25):
                S = {s+a for s in S for a in A}
                p = sorted(S)
                gaps = [b-a for a, b in zip(p, p[1:])]
                assert p[0] == 0 and p[-1] == D*k
                assert min(gaps) == (2 if k < v else 1)
                assert max(gaps) == max(F, B-3*F*k)
                powers += 1
                # For each x < D*k, find the least y at which membership
                # holds by testing generator divisibility. All other y are
                # standard; only the last standard y can be a socle point.
                if r <= 4 and v <= 4 and k <= 10:
                    def member(x, y):
                        i = bisect_right(p, x)-1
                        return i >= 0 and D*k-p[i] <= y
                    socles = []
                    for x in range(D*k):
                        y = D*k-p[bisect_right(p,x)-1]-1
                        assert not member(x,y)
                        assert member(x,y+1)
                        if member(x+1,y):
                            socles.append(x+y)
                        checked += 1
                    assert min(socles) == D*k + min(gaps)-2
                    assert max(socles) == D*k + max(gaps)-2
    print(f"PASS: {powers} literal powers; {checked} staircase columns")


if __name__ == '__main__':
    run()
