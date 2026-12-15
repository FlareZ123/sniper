#!/usr/bin/env python3
"""Independent exact check of the integer endgame, not the Fourier premises."""
from itertools import product

def main():
    # If f,g have sum 3 and squared norm 9, all entries lie in these ranges.
    spikes = set()
    for f, g in product(range(-2,3), range(-2,4)):
        if (f-g) % 2: continue
        c = ((2-f+g)//2, (2-f-g)//2)
        if min(c)<0: continue
        assert max(c)<=3
        for s in (0,1):
            if c[s]==3: spikes.add((s,f,g))
    assert spikes == {(0,-2,2),(0,-1,3),(1,-2,-2)}
    # Trace 36 bounds a_s <= 9 and d_s <= 6.
    energy = parity = augmentation = 0
    for a0,a1,d0,d1 in product(range(10),range(10),range(7),range(7)):
        if 4*(a0+a1)+6*(d0+d1)!=36: continue
        energy += 1
        if d0%2 or d1%2: continue
        parity += 1
        k0,k1=a0+2*d0,a1+2*d1
        if not ((k0%5==0 and k1%5 in (2,3)) or
                (k1%5==0 and k0%5 in (2,3))): continue
        augmentation += 1
        assert a0==a1==0 and sorted((d0,d1))==[0,6]
        assert d0>4 or d1>3
    assert augmentation==2
    print("PASS spike cases",sorted(spikes))
    print("PASS trace/ parity/augmentation counts",energy,parity,augmentation)
if __name__=="__main__": main()
