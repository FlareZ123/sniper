#!/usr/bin/env python3
"""Exact finite closure for Kim-Park Conj. 4.2; no dependencies."""

def counts(N, m):
    f = [1] + [0]*N
    t = [0]*(N+1)
    p = [[0]*(N+1) for _ in range(m+1)]
    p[0][0] = 1
    S = [0]*(N+1)
    for n in range(1, N+1):
        t[n] = sum(p[r][n-1] for r in range(m+1))
        for j in range(n, N+1, n):
            S[j] += n*t[n]
        v = sum(S[j]*f[n-j] for j in range(1, n+1))
        assert v % n == 0
        f[n] = v//n
        for r in range(1, min(m,n)+1):
            v = sum(f[k]*p[r-i][n-i*k]
                    for i in range(1,r+1)
                    for k in range(1,n//i+1))
            assert v % r == 0
            p[r][n] = v//r
    return f, t

def main():
    checks = 0
    worst = None
    for m in range(3,99):
        f,t = counts(99,m)
        assert f[:4] == [1,1,2,5]
        for n in range(2,100):
            assert 2*f[n-1] <= f[n] <= 6*f[n-1]
        for n in range(1,100):
            assert t[n] < 3*f[n-1]
        for n in range(12,100):
            gap = t[n]-2*f[n-1]
            assert gap > 0, (m,n,gap)
            checks += 1
            if worst is None or gap < worst[0]:
                worst = (gap,m,n)
        if m == 3:
            assert t[11]-2*f[10] == -5
        if m in (3,4,10,20,40,60,80,98):
            print("m",m,"gap(11)",t[11]-2*f[10],
                  "gap(12)",t[12]-2*f[11])
    assert checks == 8448 and worst == (1192,3,12)
    print("PASS",checks,"strict lower comparisons; minimum (gap,m,n)",worst)

if __name__ == "__main__":
    main()
