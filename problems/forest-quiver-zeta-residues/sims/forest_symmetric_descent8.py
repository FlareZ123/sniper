"""Finite diagnostics only: isolation arithmetic, not proof premises."""
from itertools import product
from math import gcd


def check():
    ncases = nroots = ncollision = 0
    for k, r, a, b, c, L in product(range(3, 10), range(1, 5), range(1, 5), range(1, 5), range(1, 4), range(1, 5)):
        for ws in product(range(1, 4), repeat=L):
            M = k*(a+b)+c+sum(ws)
            Bs = [sum(ws[i:]) for i in range(L)]
            es = [(j, i, (j*r-1)*M+j*b+B) for j in range(k+1) for i, B in enumerate(Bs)]
            es += [(j, L, ((j-1)*r-1)*M+j*b) for j in range(k+1)]
            other = [r*M-a, r*M+b, a+b, (r+1)*M]
            assert all(e != 0 for _, _, e in es)
            for i, B in enumerate(Bs):
                K = (k*r-1)*M+k*b+B
                assert all(e % K != 0 for j, t, e in es if (j,t)!=(k,i))
                assert all(e % K != 0 for e in other)
                for f in (1, 2, 3, 4, 5, 6, 9, 12, 21, 30):
                    g = gcd(f,M); m = M//g; h = gcd(K,m); v = m//h; d = (f//g)*(K//h)
                    assert d*M == f*v*K and f*v >= 2 and d > 2*(k*r-1) and d != 6
                    nroots += 1
            K = ((k-1)*r-1)*M+(k-1)*b+Bs[0]
            hits = {(j,i) for j,i,e in es if e % K == 0}
            assert all(e % K != 0 for e in other)
            if Bs[0] == b:
                assert hits == {(k-1,0),(k,L)}
                ncollision += 1
            else:
                assert hits == {(k-1,0)}
            for f in (1, 2, 3, 4, 5, 6, 9, 12, 21, 30):
                g = gcd(f,M); m = M//g; h = gcd(K,m); v = m//h; d = (f//g)*(K//h)
                assert d*M == f*v*K and f*v >= 2 and d > 2*(k-2)
                if d == 6:
                    assert v < 7
                nroots += 1
            ncases += 1
    print(f'PASS: {ncases} weighted symmetric profiles; {nroots} radical orders; {ncollision} exact second-pole collisions.')


if __name__ == '__main__':
    check()
