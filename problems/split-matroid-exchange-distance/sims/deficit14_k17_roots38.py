#!/usr/bin/env python3
"""The three canonical (k,d)=(17,14) roots; see deficit-fourteen-length17-agent38.md."""
from itertools import combinations
def mask(points):
    return sum(1 << p for p in points)
def roots():
    # Order agrees with deficit_eleven_profiles38.py's canonical type order.
    zero_sets = ((0,1,2),(0,3,4),(1,3,5),(2,4,5),(0,5),(1,4),(2,3))
    rows = (7 << (3*i) for i in range(17))
    rows = list(rows)
    L = mask([18,21] + [3*i+j for i in range(8,17) for j in (0,1)])
    for attachments in ((12,12,13),(12,13,12),(12,13,14)):
        H = [0]*7
        for i in range(6):
            slots = [j for j,z in enumerate(zero_sets) if i in z]
            assert len(slots)==3
            for j,pair in zip(slots,((0,1),(0,2),(1,2))):
                H[j] |= mask(3*i+t for t in pair)
        H[4] |= mask((19,20))
        H[5] |= mask((22,23))
        used = {}
        for j,i in enumerate((8,9,10,11,*attachments)):
            t = used.get(i,0)
            used[i] = t+1
            H[j] |= mask((3*i+t,3*i+2))
        for a,b in combinations([L,*H],2):
            assert (a&b).bit_count()<=1
        assert [x.bit_count() for x in H]==[8]*6+[6]
        assert all((H[j]&rows[attachments[j-4]]).bit_count()==2 for j in range(4,7))
        yield [L,*H]
if __name__=="__main__":
    print(17,14,1)
    print(2,6,9,4,7,36,7,9,3,0)
    for t in [(4,2,3,0,1)]*4+[(4,2,2,1,1)]*2+[(3,1,2,0,1)]:
        print(*t)
    for r in roots():
        print(*r)
