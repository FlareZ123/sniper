#!/usr/bin/env python3
"""Literal independent lower-bound checker for the four small SNN_5 orders."""
from itertools import combinations

def comps(k):
    if k==0:
        yield ()
    else:
        for q in range(1,k+1):
            for tail in comps(k-q): yield (q,)+tail

E14='''1-4 1-11 1-12 1-13 1-14 2-4 2-6 2-11 2-12 2-13 2-14
3-4 3-6 3-9 3-10 3-11 3-12 3-13 3-14 4-5 4-6 4-7 4-8 4-9
4-10 4-11 4-12 4-13 4-14 5-6 5-7 5-8 5-9 5-10 5-13 5-14 6-7
6-8 6-9 6-10 6-11 6-12 6-13 6-14 7-8 7-9 7-10 7-11 7-12 7-13
7-14 8-9 8-10 8-11 9-10 10-11 10-12 10-13 10-14'''

def graph(n):
    if n==14:return {tuple(map(int,s.split('-'))) for s in E14.split()}
    # First four vertices universal. In the rest, a K4 at 5..8,
    # an edge from each of 5,6 to 9, and a star centered at 8.
    return {(x,y) for x,y in combinations(range(1,n+1),2)
            if x<=4 or y<=8 or (x in (5,6) and y==9)
            or (x==8 and y<=min(n,12))}

def main():
    for n,m in ((11,45),(12,50),(13,54),(14,59)):
        E=graph(n);assert len(E)==m
        assert all(1<=x<y<=n for x,y in E)
        checked=0
        for v in combinations(range(1,n+1),10):
            for composition in comps(5):
                i=0;edges=[]
                for q in composition:
                    edges.extend((v[i+j],v[i+q+j]) for j in range(q));i+=2*q
                assert i==10 and len(edges)==5
                assert not all(e in E for e in edges),(n,v,composition)
                checked+=1
        print(n,m,checked,'PASS', 'short',sum(y-x<=4 for x,y in E), 'long',sum(y-x>4 for x,y in E))
if __name__=='__main__':main()
