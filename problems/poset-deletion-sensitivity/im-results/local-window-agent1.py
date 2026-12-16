"""Exact corroboration of the extension-count-ratio rank bound.
Python 3 standard library only. Run: python local-window-agent1.py
All orders are relabeled so that 0,...,n-1 is a linear extension.
"""
from itertools import combinations

def closure(n, edges):
    pred = [0]*n
    for i,j in edges:
        pred[j] |= 1<<i
    for j in range(n):
        for i in range(j):
            if pred[j]>>i & 1:
                pred[j] |= pred[i]
    return tuple(pred)

def counts(pred, removed=-1):
    n=len(pred)
    full=((1<<n)-1) ^ ((1<<removed) if removed>=0 else 0)
    B={full:1}
    for mask in range(full,-1,-1):
        if mask & ~full or mask==full:
            continue
        B[mask]=sum(B[mask|1<<j] for j in range(n)
                    if (full^mask)>>j & 1 and not (pred[j]&full&~mask))
    F={0:1}
    sums=[0]*n
    for mask in range(full+1):
        if mask not in F:
            continue
        for j in range(n):
            if (full^mask)>>j & 1 and not (pred[j]&full&~mask):
                nxt=mask|1<<j
                F[nxt]=F.get(nxt,0)+F[mask]
                sums[j]+=F[mask]*B[nxt]*(mask.bit_count()+1)
    return B[0],sums

def main(n=6):
    edges=list(combinations(range(n),2))
    posets={closure(n,(ed for i,ed in enumerate(edges) if mask>>i&1))
            for mask in range(1<<len(edges))}
    checks=0
    for pred in posets:
        e,s=counts(pred)
        for x in range(n):
            q,t=counts(pred,x)
            for y in range(n):
                if y==x: continue
                z=s[y]*q-t[y]*e
                assert e*q-e*e <= z <= e*e, (pred,x,y,z,e,q)
                checks+=1
    print("posets",len(posets),"ordered comparisons",checks,"PASS")
    if n==6:
        assert (len(posets),checks)==(4824,144720)

if __name__=="__main__":
    main()
