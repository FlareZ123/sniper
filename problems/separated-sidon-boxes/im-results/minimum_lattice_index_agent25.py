"""Exact minimum-index admissible square sublattice for squared integer threshold."""
from math import isqrt

def minimum_index(T):
    if not isinstance(T, int) or T < 1:
        raise ValueError("positive integer squared separation required")
    q = isqrt(T - 1) + 1
    for index in range(1, q*q+1):
        for a in range(q,index+1):
            if index % a:
                continue
            c = index//a
            for b in range(a):
                n=1
                while (c*n)**2 < T:
                    r=(b*n)%a
                    if (c*n)**2 + min(r,a-r)**2 < T:
                        break
                    n += 1
                else:
                    return index,(a,b,c)
    raise AssertionError("grid should qualify")

if __name__ == "__main__":
    expected={1:1,2:2,4:4,5:5,8:8,9:9,10:10,13:12,17:15}
    for T,i in expected.items():
        got,basis=minimum_index(T)
        assert got==i,(T,got,i,basis)
    for T in sorted({x*x+y*y for x in range(11) for y in range(11) if 0<x*x+y*y<=100}):
        print(T,*minimum_index(T))
