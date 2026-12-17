#!/usr/bin/env python3
"""Finite replay of the rank-band rectangular partition (not a proof premise)."""
from itertools import product
from collections import Counter
from math import comb
import sys

def comps(n,t):
    if n==1:
        yield (t,)
        return
    for a in range(t+1):
        for b in comps(n-1,t-a):yield (a,)+b

def top(x,k):return sum(sorted(x,reverse=True)[:k])

def a_boxes(n,k,r,i,t):
    """H=top k, marker first on equal counts; max low is pivot."""
    from itertools import combinations
    R=r+1;priority=lambda j:(j!=i,j)
    for H in combinations(range(n),k):
        if i not in H:continue
        L=set(range(n))-set(H)
        yield H,tuple((R,None) if j in H else (0,r) for j in range(n))
        for v in range(R,t+1):
            for l in L:
                yield H,tuple((v+int(priority(j)>priority(l)),None) if j in H else
                              (v,v) if j==l else (0,v-int(priority(j)<priority(l))) for j in range(n))

def b_boxes(n,k,r,i,t):
    """H=top k-1, min high is pivot. i=None encodes silent."""
    from itertools import combinations
    R=r+1
    for H in combinations(range(n),k-1):
        if i in H:continue
        L=set(range(n))-set(H)
        yield H,tuple((R,None) if j in H else (0,r-int(j==i)) for j in range(n))
        for w in range(0,r+1):
            for h in H:
                yield H,tuple((w,w) if j==h else (w+int(j>h),None) if j in H else
                              (0,min(w-int(j<h),w-1) if j==i else w-int(j<h)) for j in range(n))

def match(box,x):return all(lo<=v and (hi is None or v<=hi) for v,(lo,hi) in zip(x,box))
def nonempty(box):return all(hi is None or lo<=hi for lo,hi in box)

def check(n,k,r,t):
    R=r+1
    xs=list(comps(n,t));N=0;C=Counter()
    for i in [*range(n),None]:
        Bs=[(H,box) for H,box in b_boxes(n,k,r,i,t) if nonempty(box)]
        As=[] if i is None else list(a_boxes(n,k,r,i,t))
        for H,box in As:
            assert all(lo>=R and hi is None if j in H else (lo==hi and lo>=R) or (lo==0 and hi>=r) for j,(lo,hi) in enumerate(box))
        for H,box in Bs:
            assert all((hi is None and lo<=R) or (lo==hi and lo<=r) if j in H else (lo==0 and hi<=r) for j,(lo,hi) in enumerate(box))
        for x in xs:
            y=list(x)
            if i is not None:y[i]+=1
            delta=top([r,*y],k)-top([r+1,*x],k)
            assert sum(match(b,x) for _,b in As)==int(delta==1),(n,k,r,t,i,x,delta,'A')
            assert sum(match(b,x) for _,b in Bs)==int(delta==-1),(n,k,r,t,i,x,delta,'B')
            N+=1;C[delta]+=1
    return N,C

def main():
    total=0;cases=0;C=Counter()
    for n in range(3,6):
        for k in range(2,n):
            for r in range(0,4):
                for t in range(0,12):
                    m,c=check(n,k,r,t);total+=m;C.update(c);cases+=1
        print(f'n={n}: cases={cases}, marked states={total}',flush=True)
    print('PASS',cases,total,dict(sorted(C.items())))
if __name__=='__main__':main()
