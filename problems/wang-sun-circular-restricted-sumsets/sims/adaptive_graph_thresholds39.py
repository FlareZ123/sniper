#!/usr/bin/env python3
"""Exact threshold intersection criterion, using compressed graph coefficients."""
from graph_prime_spectrum39 import profiles, coeff, prime_factors, crosscheck
def thresholds(max_degree=12):
    b={}
    for t in range(max_degree+1):
        for cyclic in (False,True):
            for d in profiles(t,cyclic):
                z=coeff(d,cyclic)
                if z:
                    for q in prime_factors(z):
                        if q>=3:b.setdefault(q,t)
    return b
def criterion(b,p,c):
    a=sorted(t for q,t in b.items() if q>=p and t<c)
    return all(k*c-a[k-2]-(k-1)*a[k-1]<=c-2 for k in range(2,len(a)+1))
def cap(b,p):
    for c in range(min(p-1,12)+1):
        if not criterion(b,p,c):return c
    return min(p,13)
if __name__=="__main__":
    crosscheck()
    b=thresholds()
    expected={5:{11},6:{19},7:{13,29},8:{17,23,37,41,43},9:{31},
              10:{47,53,59,61,67,71,73,109,127,137,193},11:{79,89,149}}
    for t in range(12):
        actual={q for q,d in b.items() if q>=11 and d==t}
        assert actual==expected.get(t,set()),(t,actual)
    assert b[7]==6
    for p,want in [(3,3),(5,5),(7,7),(11,9),(13,9),(17,10),(19,10),(23,10),
                   (29,11),(31,11),(37,11),(41,11),(43,11),(47,11),(53,11),
                   (59,12),(61,12),(67,12),(71,12),(73,13),(79,13),(521,13)]:
        got=cap(b,p);assert got==want,(p,got,want)
        print(f"least prime {p}: guaranteed cap {got}")
    print("Exact thresholds through degree 12:",sorted(b.items()))
