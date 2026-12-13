"""Exact integer checker and generator for displacement-array fences (Agent 95)."""
from itertools import accumulate
import argparse

# y[i][t], not P_t(s). Finite certificates; no solver needed.
SEEDS = {
    2: [[1], [0]],
    6: [[5,1,2,0,3], [4,4,0,2,2], [3,3,5,1,1],
        [2,5,3,4,0], [1,2,4,5,5], [0,0,1,3,4]],
    10: [[9,1,2,0,3,3,5,7,7], [8,9,1,2,2,2,4,6,6],
         [7,8,9,3,0,4,2,3,5], [6,7,7,9,1,1,3,4,4],
         [5,5,5,6,8,0,1,1,2], [4,6,8,5,9,7,0,2,3],
         [3,4,6,8,6,9,6,0,1], [2,2,4,7,5,8,8,8,0],
         [1,3,0,4,7,5,7,9,9], [0,0,3,1,4,6,9,5,8]],
}
def P(H,t,s):
    if H in SEEDS:
        return SEEDS[H][(s+t)%H][t]
    assert H%2==0 and H>2
    if t%2==0:
        return H-1-s
    return 2*P(H//2,t//2,s//2)+s%2

def check_array(H):
    for t in range(H-1):
        assert sorted(P(H,t,s) for s in range(H))==list(range(H))
    for i in range(H):
        d=[abs(P(H,t,(i-t)%H)-(i-t)%H) for t in range(H-1)]
        assert sorted(d)==list(range(1,H))

def fence(H):
    check_array(H)
    L=2*H;W=H*(L-1);rows=[];joints=set()
    for i in range(H):
        r=[]
        for t in range(H-1):
            s=(i-t)%H;x=H+P(H,t,s)-s
            r.extend([x,L-x])
            if s==0:r.append(H)
        if i==H-1:r.append(H)
        assert sorted(r)==list(range(1,L))
        assert sum(r)==W
        for x in [i]+[i+x for x in accumulate(r)]:
            assert x not in joints
            joints.add(x)
        rows.append(r)
    residues=set()
    for i,r in enumerate(rows):
        for x in [i]+[i+x for x in list(accumulate(r))[:-1]]:
            assert x%W not in residues
            residues.add(x%W)
    assert residues==set(range(W))
    return rows

def barrycade(H,n=None):
    if n is None:n=2*H
    assert n>=2*H
    L=2*H;rows=[]
    for i,r in enumerate(fence(H)):
        if i:
            a,b=r.index(i),r.index(L-i)
            assert abs(a-b)==1
            j=min(a,b)
            r=[i]+r[:j]+[L]+r[j+2:]
        r=r+list(range(L+1,n+1))+[L-i]
        rows.append(r)
    seen=set()
    for r in rows:
        assert sorted(r)==list(range(1,n+1))
        for x in list(accumulate(r))[:-1]:
            assert x not in seen
            seen.add(x)
    return rows

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("heights",nargs="*",type=int,default=[2,4,8,16,32,64,128,256,6,12,24,48,96,10,20,40,80,160])
    a=p.parse_args()
    for H in a.heights:
        barrycade(H)
        barrycade(H,2*H+5)
        print(H,"optimal corral and barrycade at orders",2*H,"and",2*H+5,"verified")
