#!/usr/bin/env python3
"""Independent literal total domination checks, no graph library."""
from collections import Counter
for n in (3,5,7,9):
    allbits=(1<<n)-1
    def td(mask):
        left=((mask<<1)|(mask>>(n-1)))&allbits
        right=(mask>>1)|((mask&1)<<(n-1))
        return left|right==allbits
    counts=Counter(mask.bit_count() for mask in range(1<<n) if td(mask) and all(not td(mask^(1<<i)) for i in range(n) if mask>>i&1))
    print(n,dict(sorted(counts.items())))
    assert set(counts)==({3:{2},5:{3},7:{4},9:{5,6}}[n])
