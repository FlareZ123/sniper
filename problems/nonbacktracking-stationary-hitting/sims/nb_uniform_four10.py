#!/usr/bin/env python3
"""Exact small-profile certificate, not a graph census. Standard library only."""
from fractions import Fraction as Q
from functools import lru_cache

rho = Q(16651, 73260)
lam = Q(19147, 73260)
ell = Q(2, 5)

@lru_cache(None)
def partitions(n, lo=1):
    if n == 0:
        return ((),)
    return tuple((i,) + p for i in range(lo, n + 1)
                 for p in partitions(n - i, i))

def dual(q, k):
    return (rho + Q(1, 4))*q + lam*(k-2)-1

def chord_W(q, k):
    h = Q(q-1, q)
    e = 2*q - k//2
    return (h+ell)*(q-1)-h*ell*e

def series_bonus(q, length):
    return Q(length-1, 3) - (Q(3, 5)-Q(1, length))*(1-Q(length, q))

def dense_residual(q, cycles):
    # The only two failing relaxed profiles force K4 and K5 minus one edge.
    # All 15 intra-class leverages are <=1/2 and >=2/5.
    e = 2*q-1
    lo = Q(2, q)
    f = lambda s: Q(3,5)-Q(23,30)*s+s*s/2
    slope = (f(Q(1))-f(lo))/(1-lo)
    assert slope < 0
    min_omission = 15*ell-(q-1-2*cycles)
    B = cycles*f(lo)+slope*(min_omission-cycles*lo)
    return (Q(9,10)*(q-1)-Q(1,5)*e+B+Q(2,3)*(q-1))/3

def main():
    assert rho+Q(1,4) > Q(29,63)
    assert lam > Q(31,252)
    for q,k in [(18,2),(9,4)]:
        assert dual(q,k) > Q(29,63)*q+Q(31,252)*k-Q(20,21)
    assert rho+Q(1,4) > Q(19,45)
    assert lam > Q(1,15)
    assert dual(9,2) > Q(19,45)*9+Q(2,15)-Q(31,45)
    for bound in [Q(29,63)*9-Q(20,21), Q(19,45)*9-Q(31,45)]:
        assert rho*9-2*lam > bound-Q(8,4)
    failures=[]; count=0
    for q in range(9,18):
        W = chord_W(q,2)
        best = dual(q,2)-(W+Q(2,3)*(q-1))/3
        local=0
        for sizes in partitions(q):
            N = len(sizes)
            if N<2:
                continue
            n1,n2,n3,n4 = (sizes.count(i) for i in range(1,5))
            n5=N-n1-n2-n3-n4
            for ls0 in partitions(N-1):
                ls=tuple(x+1 for x in ls0)
                L=sum(x-2 for x in ls)
                if n2+n3-n5+L > -1 or 2*n1-N-L > 0:
                    continue
                count+=1;local+=1
                bonus=sum(series_bonus(q,l) for l in ls)
                J=(W+Q(2,3)*(q-1)+bonus)/3
                gap=dual(q,2)-J
                if gap < 0:
                    failures.append((q,sizes,ls))
                else:
                    best=min(best,gap)
        print(q, 'profiles',local,'minimum nonnegative gap',best)
    assert failures==[(10,(1,4,5),(2,2)),(11,(1,1,4,5),(2,2,2))]
    for q,sizes,ls in failures:
        gap=dual(q,2)-dense_residual(q,len(ls))
        assert gap>0
        print('dense residual',q,gap)
    print('PASS',count,'abstract class/cycle profiles; two analytic residuals')

if __name__=='__main__':
    main()
