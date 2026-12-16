#!/usr/bin/env python3
"""Exact all-q profile tests for complementary two-block (phase -1) ideals.
Uses the finite orthant interval evaluator from check_virtual_staircase3.py;
irreducible states and residue orders are reconstructed independently here.
"""
from itertools import product
from math import gcd
from random import Random
import argparse
from check_virtual_staircase3 import profile

def states(g,a):
    d=2*g; u=(g,0,a,g-a); v=(0,g,g-a,a)
    U={tuple(s*x%d for x in u) for s in range(d)}
    V={tuple(t*x%d for x in v) for t in range(d)}
    assert len(U)==len(V)==2*g and len(U&V)==g
    zero=[(s,t) for s in range(d) for t in range(d)
          if s+t and all((s*x+t*y)%d==0 for x,y in zip(u,v))]
    H=[]
    for s,t in product(range(d),repeat=2):
        irreducible=not any(i<=s and j<=t for i,j in zero)
        assert irreducible==(s<2 or t<2)
        if irreducible:H.append((s,t,tuple(s*x+t*y for x,y in zip(u,v))))
    assert max(s+t for s,t,z in H)==d
    return H

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-g',type=int,default=10);ap.add_argument('--sample-g',type=int,default=18);ap.add_argument('--samples',type=int,default=500);args=ap.parse_args()
    rng=Random(3202612094)
    keys=('residues','gain_profiles','boxes','finite_box','descent_wrap','descent_kept_shift','ascent_wrap','ascent_kept_shift')
    total={k:0 for k in keys};families=0
    for g in range(2,args.sample_g+1):
        stats={k:0 for k in keys};nf=0
        for a in range(1,g//2+1):
            if gcd(a,g)>1:continue
            H=states(g,a);d=2*g
            if g<=args.max_g:rs=product((g-1,d-1),(g-1,d-1),range(d),range(d))
            else:rs=((rng.choice((g-1,d-1)),rng.choice((g-1,d-1)),rng.randrange(d),rng.randrange(d)) for _ in range(args.samples))
            for r in rs:profile(d,H,r,d,2,2,stats);stats['residues']+=1
            nf+=1
        families+=nf
        for k in keys:total[k]+=stats[k]
        print(dict(g=g,families=nf,exact=g<=args.max_g,**{k:stats[k] for k in keys[:4]}),flush=True)
    assert total['finite_box']==0
    print('PASS',dict(families=families,**{k:total[k] for k in keys[:4]}))
if __name__=='__main__':main()
