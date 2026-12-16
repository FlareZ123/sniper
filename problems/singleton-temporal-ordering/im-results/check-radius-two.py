#!/usr/bin/env python3
from itertools import permutations

def partitions(n,lo=1):
    if n==0:
        yield ()
    for a in range(lo,n+1):
        for p in partitions(n-a,a):yield (a,)+p

def make(p):
    E=[]; root=[]; leaf=[];n=1+len(p)
    for i,a in enumerate(p,1):
        root.append((0,i))
        for _ in range(a-1):leaf.append((i,n));n+=1
    return n,root,leaf

def score(n,edges):
    R=[1<<i for i in range(n)]
    for u,v in edges:R[u]=R[v]=R[u]|R[v]
    counts=[0]*n
    for s in R:
        while s:
            b=s&-s;counts[b.bit_length()-1]+=1;s-=b
    return max(counts)

def main():
    shapes=orders=0
    for n in range(1,9):
        for p in partitions(n-1):
            n2,root,leaf=make(p);assert n==n2
            bound=max([len(p)+1]+[a+i for i,a in enumerate(sorted(p,reverse=True),1)])
            best=min(score(n,o) for o in permutations(root+leaf))
            assert best==bound,(p,best,bound)
            # p ascending, so chronological root order is ascending branch size.
            assert score(n,leaf+root)==bound
            shapes+=1
            import math
            orders+=math.factorial(n-1)
    print(shapes,'rooted shapes;',orders,'edge permutations; all exact formulas match')
if __name__=='__main__':main()
