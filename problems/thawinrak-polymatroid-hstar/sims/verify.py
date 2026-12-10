#!/usr/bin/env python3
"""Exact direct lattice-point / Laguerre certificate, no dependencies."""
from hashlib import sha256
import sys

def multirow(k, m):
    # binom(k+i,k), i=0,...,m
    a = [1]
    for i in range(1, m+1):
        a.append(a[-1]*(k+i)//i)
    return a

def hstar(sizes):
    n = sum(sizes)
    total = multirow(n, 2*n)
    pairs = [(multirow(a-1,2*n), multirow(n-a,2*n)) for a in sizes]
    h = [total[2*t]-sum(sum(u[s]*v[2*t-s] for s in range(t+1,2*t+1))
                         for u,v in pairs) for t in range(n+1)]
    for _ in range(n+1):
        for j in range(n,0,-1):
            h[j] -= h[j-1]
    return h

def evalnum(c, p, q):
    v = c[-1]
    w = 1
    for a in c[-2::-1]:
        w *= q
        v = p*v+a*w
    return v

def derivative(c):
    return [j*c[j] for j in range(1,len(c))]

def main():
    h = hstar([3,561,600])
    assert len(h) == 1165 and h[0] == 1
    assert h[564] > 0 and all(x == 0 for x in h[565:])
    r = h[:565][::-1]
    p,q = -120341,79524000
    dr = derivative(r)
    A,B,C = (evalnum(f,p,q) for f in (r,dr,derivative(dr)))
    D = B*B-A*C
    assert A>0 and B>0 and C>0 and D<0
    assert (A>>14920,B>>14920,C>>14920) == (1240764685398,2476049,92488300)
    assert (-D).bit_length() == 29907
    if hasattr(sys, "set_int_max_str_digits"):
        sys.set_int_max_str_digits(0)
    assert sha256(str(-D).encode()).hexdigest() == "266682040e81822855e63ce9a25240c41673e06d52e118f6d00e5530f79bde5e"
    print("degree 564; exact Laguerre determinant strictly negative")

if __name__ == "__main__":
    main()
