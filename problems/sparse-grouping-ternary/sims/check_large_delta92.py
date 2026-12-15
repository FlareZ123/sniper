"""Exact cover geometry and scalar regression for the large-delta extension."""
from fractions import Fraction as F
from random import Random


def main():
    geometries = splits = mean_cases = scalar_cases = 0
    for m in range(2, 45):
        for k in range(1, m):
            N = m*k
            cover = [0]*(N+1)
            for i in range(m):
                lo, hi = i*k, (i+1)*k
                if lo//m == (hi-1)//m:
                    continue
                start = min(lo, N-m)
                assert start <= lo < hi <= start+m <= N
                cover[start] += 1
                cover[start+m] -= 1
                splits += 1
            x = 0
            for a in cover:
                x += a
                assert x <= 3
            geometries += 1
    rng = Random(921005)
    for _ in range(2000):
        m = rng.randrange(2, 32)
        n = rng.randrange(m, 1500)
        a = F(1, rng.randrange(512, 2048))
        vals = [1000000+rng.randrange(1, 200) for _ in range(n)]
        assert min(vals) >= (1-a)*max(vals)
        S, N = sum(vals), m*(n//m)
        for P in (vals[:N], vals[n-N:]):
            SP = sum(P)
            assert abs(F(S*N,n*SP)-1) <= 36*a
            if N < m*m:
                assert sum(abs(F(v)-F(SP,N)) for v in P) <= 32*a*SP
            else:
                L=m*m
                while 2*L<=N:
                    L*=2
                assert 2*L>N
                for W in (P[:L], P[N-L:]):
                    SW=sum(W)
                    assert F(S*L,n*SW)<=1+64*a
            mean_cases += 1
    for _ in range(10000):
        b=F(rng.randrange(1,1001),1000)
        a=b*b/F(rng.randrange(256,4097))
        a=min(a,F(1,512))
        assert (1+4*a)**2 <= (1+20*a)*(1-4*a)**2
        assert 1+36*a <= (1+64*a)*(1-24*a)
        assert (1-b)*(1+64*a) <= 1-b/2
        assert (1-a)**2*(1-b/4)>=1-b/2
        assert b/4-2*a >= b/8
        assert (b/8)*(b/4)**2 == b**3/128
        scalar_cases += 1
    print(f"PASS: {geometries} small-length cover geometries, {splits} split cells, "
          f"{mean_cases} exact mean-transport cases, {scalar_cases} scalar cases")


if __name__ == '__main__':
    main()
