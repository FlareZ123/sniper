#!/usr/bin/env python3
"""Diagnostics for the exact ratio-count congruence and digit lift."""


def count(p, h, m, K, alpha):
    out = 0
    for ell in range(1, h):
        if ell % p == 0:
            continue
        t = alpha*ell % h
        u = (1-alpha)*ell % h
        L = (K-t-u)//h
        if L >= 0:
            out += ((K-t-u)//m+1)*(L+1)*(L+2)//2
    return out % p


def literal(p, h, m, K, alpha):
    d = alpha*pow(1-alpha,-1,h)%h
    out = 0
    for u in range(1,K):
        if u%p == 0:
            continue
        for t in range(1,K-u+1):
            if (t-d*u)%h == 0:
                out += (K-t-u)//m+1
    return out%p


def main():
    literals = profiles = 0
    for p, h, m in [(5,25,5),(7,49,7),(5,125,5),(5,125,25)]:
        for K in range(2, 2*h+3):
            for alpha in (2,2+m):
                assert literal(p,h,m,K,alpha)==count(p,h,m,K,alpha)
                literals += 1
    for p,d,L in [(5,2,2),(5,2,3),(5,2,4),(7,2,2),(7,2,3),
                  (11,2,2),(13,2,2),(5,3,3),(5,3,4),(7,3,3),
                  (5,4,4)]:
        h=p**L; m=p**(d-1)
        ds=range(-1,m+3) if h<=343 else [-1,0,1,m//2,m-1,m,m+1,m+2]
        for q in [1,2,p-1,p,p+1,2*p]:
            for D in ds:
                K=q*h-D
                diff=count(p,h,m,K,2+m)-count(p,h,m,K,2)
                assert (16*diff-q)%p==0,(p,d,L,q,D,diff)
                profiles += 1
    print(f'{profiles} generalized digit-lift profiles; {literals} literal ratio counts; PASS')


if __name__ == '__main__':
    main()
