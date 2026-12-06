#!/usr/bin/env python3
"""Exact new local table for odd cubic runs. Stdlib only.
Uses the pinned previous local enumeration primitives; tests both row DP and
literal Gray-code assignment. No graph-order truncation in the theorem.
"""
from palette_cubic_boundary_agent83 import (
    matrices, connected_cut, masks_for, literal_masks
)
EXPECTED = {
    (1,0): (2,3,{((1,1),(1,1)):(0,)}),
    (1,1): (6,13,{}),
    (2,0): (4,7,{
        ((0,1,1),(1,1,1)):(1,),
        ((0,1,2),(1,1,0)):(1,),
        ((0,2,1),(1,0,1)):(1,),
    }),
    (2,1): (16,43,{
        ((0,0,2),(0,1,2),(1,1,0)):(0,3),
        ((0,0,3),(0,1,1),(1,1,0)):(0,3),
        ((0,1,4),(1,1,0)):(0,),
    }),
    (2,2): (71,291,{}),
}
def main():
    for (k,t),want in EXPECTED.items():
        ds=(3,)+(3,)*(k-t)+(5,)*t
        rows=(3-k,)+(2,)*(k-t)+(4,)*t
        n=nv=0
        bad={}
        for cols in matrices(rows,2):
            if not connected_cut(cols,k,2):
                continue
            n+=1
            target=sum(d//2 for d in ds)%2
            required={b for b in range(1<<len(cols))
                      if b.bit_count()%2==target}
            a=masks_for(cols,ds)
            b=literal_masks(cols,ds)
            assert a==b and a<=required,(ds,cols,a,b)
            nv+=len(required)
            if required-a:
                bad[cols]=tuple(sorted(required-a))
        assert (n,nv,bad)==want,(k,t,n,nv,bad)
        print(k,t,n,nv,sum(map(len,bad.values())))
    print("PASS 99 valid profiles, 357 parity vectors, 9 exact failures")
if __name__=="__main__":
    main()
