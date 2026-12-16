#!/usr/bin/env python3
"""Independent greedy-normalized large-word counts and two-internal bound."""
from functools import lru_cache
from collections import Counter
from itertools import product
import argparse
from unit_witness112 import carries, moves


def dec(c,j):
    return c[:j]+(c[j]-1,)+c[j+1:]

@lru_cache(None)
def normal(c):
    while True:
        opts=[(j,b) for j,b in moves(c,carries(list(c))) if b-j<2]
        if not opts:return c
        j,b=max(opts)
        c=dec(c,j)
        if b-j==1 and c[j]==1:c=dec(c,j)

@lru_cache(None)
def layouts(c):
    c=normal(c)
    if not any(c):return {():1}
    out=Counter()
    for j,b in moves(c,carries(list(c))):
        assert b-j>=2
        for w,k in layouts(normal(dec(c,j))).items():
            out[(b-j,)+w]+=k
    return out

def run(N):
    nc=nw=nm=0;worst=(0,None)
    for n in range(1,N+1):
        for c in product(range(3),repeat=n):
            nc+=1
            e=carries(list(c))[n-1];E=max(0,e-1)
            if not E:continue
            for w,k in layouts(normal(c)).items():
                nw+=1
                if len(w)-E==2:
                    nm+=1
                    assert k<=2*E+4,(c,w,k,E)
                    if k/(2*E+4)>worst[0]:worst=(k/(2*E+4),(c,w,k,E))
        print(n,nc,nw,nm,worst,flush=True)
        normal.cache_clear();layouts.cache_clear()
    print('PASS',nc,nw,nm,'largest ratio',worst)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=9)
    run(p.parse_args().n)
