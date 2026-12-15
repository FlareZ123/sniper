#!/usr/bin/env python3
"""Check exact A33 correction counts against frozen A49 upper counts."""
import sys
from pathlib import Path
sims=Path(__file__).resolve().parent.parent
sys.path[:0]=[str(sims/'agent49'),str(sims/'agent132')]
import spectral_full49 as old
import spectral_joint33 as new

if __name__=='__main__':
    cases=improved=0
    for n in range(1,13):
        for a in range(n+1):
            for k in range(n-a+1):
                for p in (1,2):
                    for j in range(1,min(n,4)):
                        x=old.correction(n,a,k,j,p);y=new.correction(n,a,k,j,p)
                        assert y<=x,(n,a,k,j,p,x,y)
                        cases+=1;improved+=y<x
    assert (cases,improved)==(2662,567),(cases,improved)
    print('exact comparison cells',cases,'strict improvements',improved)
    for cell,bits in [
        ((16,0,0,1,2),(29,24)),((18,1,1,2,2),(55,50)),
        ((20,0,0,3,2),(83,77)),((22,4,0,2,2),(68,67)),
        ((24,2,1,3,2),(99,94)),((28,3,0,2,2),(85,83)),
        ((30,0,0,1,2),(54,47))]:
        x=old.correction(*cell);y=new.correction(*cell)
        assert (x.bit_length(),y.bit_length())==bits
        print(cell,bits,'ratio',x/y,flush=True)
    print('PASS spectral_joint33')
