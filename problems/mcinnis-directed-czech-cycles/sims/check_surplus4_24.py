#!/usr/bin/env python3
"""Independent DP diagnostic using exact bin-cover enumeration, no LP theorem."""
from check_bin_cover24 import optimum
from itertools import product
BASE=((1,4),(1,3),(2,5),(1,2),(3,5),(2,3),(3,4),(4,5))
MORE=((1,5),(1,6),(1,7),(2,7),(1,8))
def formula(q,r,k,f,s):
    return any(d*r<=a*k and a*f<=d*s for a,d in BASE+(MORE if q>=2 else ()))
if __name__=='__main__':
    checks=0
    for q,k,f in product(range(1,4),range(2,8),range(2,5)):
        for r in range(1,k):
            v=optimum(q*k+r,k,q+4,f)
            for s in range(f):
                assert (v<=q*f+s)==formula(q,r,k,f,s),(q,r,k,f,s,v)
                checks+=1
    print('Independent surplus-4 exact profiles PASS:',checks,flush=True)
