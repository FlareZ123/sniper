"""Exact scalar checks for the mixed-characteristic envelope (Agent 6)."""
from math import comb, isqrt


def macaulay(n, d):
    ans = 0
    for i in range(d, 0, -1):
        if not n:
            break
        lo, hi = i, i + 1
        while comb(hi, i) <= n:
            hi *= 2
        while lo + 1 < hi:
            mid = (lo + hi) // 2
            if comb(mid, i) <= n:
                lo = mid
            else:
                hi = mid
        n -= comb(lo, i)
        ans += comb(lo + 1, i + 1)
    assert n == 0
    return ans


def g(n):
    if n == 0:
        return 0
    t = (isqrt(8*n+1)-1)//2
    return max(macaulay(n, 2)-t+1, macaulay(n-1, 2))


ROWS = ((21,12),(22,13),(23,13),(24,14),(25,14),(26,14),
        (27,14),(28,15),(29,16),(30,15),(31,15),(32,16),
        (33,17),(34,17),(35,16),(36,17),(37,18),(38,18))


def main():
    assert macaulay(18, 2) == 41 and macaulay(20, 3) == 35
    assert [q for q in range(1,20) if macaulay(q,3)>g(q-1)+1] == [4,5]
    assert [g(i) for i in range(6)] == [0,1,2,3,4,6]
    assert g(15)==31 and g(14)==27 and g(16)==35
    for a,c in ROWS:
        K=(a+1)//2
        margins=[2*K*q-q*q+a-macaulay(2*q+c-1,2) for q in range(1,K)]
        assert min(margins)>0, (a,c,margins)
        assert (g(c-1)<a) or (a in (29,33,34) and g(c-2)<a and g(c-2)+1<a)
        print(a,c,min(margins))
    # Broad diagnostics, not the proof of the unbounded statements.
    G=[g(i) for i in range(2001)]
    M3=[macaulay(i,3) for i in range(1001)]
    for q in range(1,1001):
        if q not in (4,5):
            assert M3[q]<=G[q-1]+1
        for s in range(1,1001):
            if (s,q)!=(1,4):
                assert G[s]+M3[q]<=G[s+q-1]+1, (s,q)
            assert G[s]+G[q]<=G[s+q], (s,q)
    print('PASS: 18 exact finite budget rows, 999999 diffuse diagnostics, 1000000 superadditivity diagnostics')


if __name__ == '__main__':
    main()
