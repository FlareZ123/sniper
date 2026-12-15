#!/usr/bin/env python3
"""Independent exact path-state test for A-band two-label strengthening.
Not a prime census and not a test of the analytic interpolation estimates.
"""
from functools import lru_cache

LABEL=(2,4,1,3,0,2)
CAP=(1,2,1,2,1)

def census():
    best_open=best_closed=0
    open_witness=closed_witness=None
    seen=set()
    def visit(start,cur,fw,bw,walk):
        nonlocal best_open,best_closed,open_witness,closed_witness
        key=(start,cur,fw,bw)
        if key in seen: return
        seen.add(key)
        for t in range(5):
            assert fw[t]-bw[t]==int(cur>t)-int(start>t)
            assert min(fw[t],bw[t])<=CAP[t]
        A=[bw[4],bw[2],bw[0]+fw[4],fw[2],fw[0]]
        B=[fw[3],fw[1],0,bw[3],bw[1]]
        # Edge 1 is 4--1, edge 3 is 3--0.
        assert sum(x>0 for x in A)<=2
        assert sum(x>=2 for x in A)<=1
        assert sum(x>=3 for x in B)<=1
        a,b=sum(A),sum(B)
        n=a+b
        assert n==len(walk)-1
        assert a<=3 and b<=9 and n<=12
        if sum(x>0 for x in A)<=1: assert a<=1
        if cur==start:
            assert a<=2 and b<=8 and n<=10
            if n>best_closed: best_closed,closed_witness=n,walk
        if n>best_open: best_open,open_witness=n,walk
        for nxt in (cur-1,cur+1):
            if not 0<=nxt<=5: continue
            t=min(cur,nxt)
            ff,bb=list(fw),list(bw)
            (ff if nxt>cur else bb)[t]+=1
            if min(ff[t],bb[t])>CAP[t]: continue
            aa=[bb[4],bb[2],bb[0]+ff[4],ff[2],ff[0]]
            bc=[ff[3],ff[1],0,bb[3],bb[1]]
            if sum(x>0 for x in aa)>2: continue
            if sum(x>=2 for x in aa)>1 or sum(x>=3 for x in bc)>1: continue
            if len(walk)>1:
                assert (LABEL[cur]-LABEL[walk[-2]])*(LABEL[nxt]-LABEL[cur])<0
            visit(start,nxt,tuple(ff),tuple(bb),walk+(nxt,))
    for x in range(6):visit(x,x,(0,)*5,(0,)*5,(x,))
    assert (len(seen),best_open,best_closed)==(376,12,10)
    print("path states, max open and closed edges:",len(seen),best_open,best_closed)
    print("open and closed path witnesses:",open_witness,closed_witness)

def global_bound():
    # Analytic singleton-cluster premise: at most one segment can have
    # more than one occupied A label. Its A traversal count is <=3.
    from itertools import product
    count=0
    for k in range(1,7):
        for A in product(range(4),repeat=k):
            if sum(x>1 for x in A)>1:continue
            assert sum(A)<=k+2
            # At most 9 B traversals and one initial vertex per segment;
            # k exceptional vertices.
            assert sum(A)+9*k+2*k<=12*k+2<=74
            count+=1
    print("global A-count vectors:",count,"maximum total vertices: 74")
if __name__=="__main__":
    census()
    global_bound()
