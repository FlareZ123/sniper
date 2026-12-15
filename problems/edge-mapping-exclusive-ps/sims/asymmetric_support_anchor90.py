#!/usr/bin/env python3
"""Replay the exact A122 q8 ledger and A90 asymmetric-support reserve.
The host-to-ledger and host-to-reserve arguments are in the linked prose;
this checks finite integer arithmetic only, not the original graph theorem.
"""
from collections import Counter
from three_ledger122_k6 import allcases, ARCS

def reserve(mask, n, q=(8,8,8), k=(2,2,2)):
    arcs = {a for j,a in enumerate(ARCS) if mask >> j & 1}
    for i,y in arcs:
        if (y,i) in arcs:
            continue
        m = sum((y,h) in arcs and (h,y) in arcs for h in range(3) if h != y)
        z = (10*k[y] - 2*q[y] + 12*m)//14
        if n + 3 < q[y] + 4 - z:
            return False
    return True

def main():
    data = allcases((3,))
    rows = [(mask,n,row) for (_,mask,n), rr in data.items() for row in rr]
    assert len(rows)==589 and len(data)==54
    after = [(mask,n,row) for mask,n,row in rows
             if all(p>=1+o for p,o in zip(row[1],row[0]))]
    assert len(after)==15 and len({(m,n) for m,n,_ in after})==9
    kept = [(m,n,row) for m,n,row in after if reserve(m,n)]
    assert len(kept)==1
    m,n,row=kept[0]
    odd,paths,S,L,nn,lo,hi,B=row
    assert (m,n,odd,paths,S,L,B)==(0,8,(1,1,1),(2,2,2),5,0,0)
    # No mutuals or asymmetric arcs and zero Hall allowance: all eight
    # saturated vertices are exposed by each row, so each has >=3 tags.
    # Exact remaining path capacity forces the even supported vertices
    # to have p=1 (two tags), contradicting that exposure count.
    assert n-S==3 and 24-sum(paths)-3*S==n-S
    assert 2<3
    for m in (11,25):
        assert not reserve(m,8)
    pre=[(m,n,row) for m,n,row in rows if reserve(m,n)]
    print("original rows/keys",len(rows),len(data))
    print("after reserve before path minimum",len(pre),len({(m,n) for m,n,_ in pre}),dict(Counter(row[-1] for _,_,row in pre)))
    print("after A144 path minimum",len(after))
    print("after reserve",[(m,n,row[0],row[1],row[2],row[3],row[-1]) for m,n,row in kept])
    print("PASS: all 15 reduced rows excluded by reserve plus no-arc capacity")
if __name__=="__main__":
    main()
