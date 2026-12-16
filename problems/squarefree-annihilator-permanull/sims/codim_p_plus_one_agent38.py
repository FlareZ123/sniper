#!/usr/bin/env python3
"""Exact modular diagnostics for the analytic low-codimension proof; no search premise."""
from itertools import product
from math import comb, factorial


def rank(rows, p, n):
    pivots = {}
    for row in rows:
        row = [x % p for x in row]
        for k in range(n):
            if not row[k]:
                continue
            if k in pivots:
                c = row[k]
                row = [(x-c*y) % p for x,y in zip(row,pivots[k])]
            else:
                c = pow(row[k], -1, p)
                pivots[k] = [c*x % p for x in row]
                break
        if len(pivots) == n:
            break
    return len(pivots)


def exps(d, k, cap=None):
    if cap is None:
        cap = k
    if d == 0:
        if k == 0:
            yield ()
        return
    for a in range(min(k,cap)+1):
        for e in exps(d-1,k-a,cap):
            yield (a,)+e


def hankel(p):
    d = (p-3)//2
    h = [2*pow(comb(2*n,n),-1,p) % p for n in range(d+1)]
    size = 0
    for delta in range(d+1):
        m = (d-delta)//2+1
        assert rank(([h[delta+i+j] for j in range(m)] for i in range(m)),p,m)==m
        size += m*(1 if delta==0 else 2)
    assert size == comb(d+2,2)
    return size


def nullity(p,d,s,e,k):
    # Multiplication by (x1+...+xs)^e on homogeneous degree k,
    # in F_p[x1,...,xd]/(x_i^(p-1)).
    basis=list(exps(d,k)); f=factorial(e)%p
    inv=[pow(factorial(i),-1,p) for i in range(p-1)]
    def rows():
        for m in exps(d,e+k,p-2):
            row=[]
            for b in basis:
                a=tuple(i-j for i,j in zip(m,b))
                if min(a)<0 or any(a[s:]):
                    row.append(0); continue
                c=f
                for i in a:
                    c=c*inv[i]%p
                row.append(c)
            if any(row): yield row
    return len(basis)-rank(rows(),p,len(basis))


def main():
    primes=[7,11,13,17,19,23,29,31,37,41,43,47,53,59]
    for p in primes:
        n=hankel(p)
        if p>=11: assert n>p+2
        print(f'p={p}: rank-two moment matrix rank {n}, atoms {p+2}')
    count=0
    for p in [5,7,11,13,17,19]:
        for d in range(2,6):
            for s in range(2,d+1):
                for e,k,expected in [(p-1,1,1),(p-2,2,1),(p-1,2,d)]:
                    got=nullity(p,d,s,e,k)
                    assert got==expected,(p,d,s,e,k,got,expected)
                    count+=1
    print(f'PASS: {count} exact truncated-ring annihilator ranks')
    # The explicit binary form X^(p+3)+X^3+1 has derivative 3 X^2(X^p+1).
    # The two possible derivative roots are 0 and -1, both nonroots.
    for p in primes:
        assert (pow(-1,p+3,p)+pow(-1,3,p)+1)%p==1
    print('PASS: squarefree binary splitting-field family')


if __name__=='__main__': main()
