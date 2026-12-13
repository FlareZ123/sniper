#!/usr/bin/env python3
"""Exact diagnostics for the net graph abscissa proof.
Independent modular elimination plus combinatorial max-weight tree.
The unbounded proof is in the manuscript, not this finite computation.
"""
from itertools import product
from GraphicalClassZeta20 import rank_tree, rank_local_elimination
from collections import Counter

NET = (6, ((0,1),(1,2),(0,2),(0,3),(1,4),(2,5)))

def max_degree(k):
    z=Counter()
    for b in product(range(k+1),repeat=6):
        r=rank_tree(NET,b)
        z[sum(b)-r]+=1
        if k<=3:
            for p in (2,3):
                x=tuple(0 if not d else p**(k-d) for d in b)
                assert rank_local_elimination(NET,x,p,k)==r
    return max(z),sum(z.values())

def main():
    checked=0
    for k in range(1,7):
        d,n=max_degree(k);checked+=n
        assert d==3*k//2,(k,d)
        print(k,d,n,flush=True)
    for k in range(1,501):
        b=((k+1)//2,)*3+(k,)*3
        assert sum(b)-rank_tree(NET,b)==3*k//2
    for ell in range(1,30):
        for k in range(1,501):
            assert 2*(ell*(3*k//2)+1)<=(3*ell+1)*k
        assert 2*(ell*3+1)==(3*ell+1)*2
    print('PASS',checked,'profiles; exact rank comparison through k=3; 500 lower profiles')

if __name__=='__main__':main()
