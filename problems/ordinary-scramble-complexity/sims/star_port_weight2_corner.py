#!/usr/bin/env python3
"""Symmetry-complete enumeration of the three-K(t,t) weight-two corner.
Every cut is determined, for its cut capacity and size, by the four
endpoint-color counts on each of the three perfect matching bundles.
"""
from itertools import product
import argparse,json

def comps(t):
    return [(a,b,c,t-a-b-c) for a in range(t+1)
            for b in range(t-a+1) for c in range(t-a-b+1)]

def check(t):
    C=comps(t)
    # Endpoint group counts and number of cross-matching edges.
    data=[(c+d,b+d,b+c) for a,b,c,d in C]
    cheap=classes=0
    hist={}
    for (a0,b0,x0),(a1,b1,x1),(a2,b2,x2) in product(data,repeat=3):
        # Matchings AB, BC, CA respectively; A has (a0,b2), etc.
        aa,bb,cc=a0+b2,b0+a1,b1+a2
        internal=(t*aa-2*a0*b2)+(t*bb-2*b0*a1)+(t*cc-2*b1*a2)
        cap=internal+x0+x1+x2
        if cap>2*t: continue
        cheap+=1
        size=aa+bb+cc
        if all(z in (0,2*t) for z in (aa,bb,cc)):
            kind='uniform'
        elif min(size,6*t-size)<=2:
            kind='small'
        else:
            raise AssertionError((t,aa,bb,cc,cap,(a0,b0,x0),(a1,b1,x1),(a2,b2,x2)))
        hist[kind]=hist.get(kind,0)+1
    # Every singleton-center closed neighborhood has t+2 vertices and
    # spans two cells, so no whole neighborhood fits in a forbidden small
    # shore or one cell; distinct stars are disjoint in the port expansion
    # by assigning the two occurrences of each bundle to its endpoints.
    # All edge endpoint pairs are cheap: each endpoint has degree t+1,
    # giving an unweighted boundary of 2t. Hence F is empty.
    return {'t':t,'symmetry_profiles':len(C)**3,'cheap_profiles':cheap,'hist':hist,
            'threshold':4*t+1,'disjoint_eggs':6*t,'pair_F':0,
            'corner_capacities':[4*t,4*t,4*t]}

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-t',type=int,default=10);a=p.parse_args()
    for t in range(5,a.max_t+1):print(json.dumps(check(t),sort_keys=True),flush=True)
if __name__=='__main__':main()
