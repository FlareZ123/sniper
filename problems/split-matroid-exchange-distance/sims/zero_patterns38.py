#!/usr/bin/env python3
"""All local target patterns for a zero source row and three tight donors."""
from itertools import product,combinations_with_replacement
import argparse
from pathlib import Path

def patterns():
    # First row 0 L + 3 outsiders. Each of three tight rows is 2 L + 1 outsider.
    # Only one distinguished target, so row-local choice = count of L and O labels.
    for z in range(4):
        for ts in combinations_with_replacement(list(product(range(3),range(2))),3):
            if z+sum(l+o for l,o in ts)!=3:continue
            ell=sum(l for l,o in ts)
            if ell>2:continue
            L=0;A=(1<<z)-1;v=3
            for l,o in ts:
                L|=3<<v
                A|=((1<<l)-1)<<v
                if o:A|=1<<(v+2)
                v+=3
            assert A.bit_count()==3 and L.bit_count()==6
            yield 4,ell,L,A,0,z,ts

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path);args=ap.parse_args()
    p=list(patterns());print('ZERO',len(p))
    if args.out:
        with args.out.open('w') as f:
            for k,ell,L,A,B,z,ts in p:
                print(k,ell,L,A,B,z,*[2*l+o for l,o in ts],file=f)
if __name__=='__main__':main()
