#!/usr/bin/env python3
"""Exact degree sequence obstruction for paired double charts at J=20,22."""
from math import comb

def degrees(v,b):
    def rec(s,k,a):
        if k==0:
            if s==0:yield ()
            return
        for d in range(min(s,a),-1,-1):
            if s-d>(k-1)*d:continue
            for t in rec(s-d,k-1,d):yield (d,)+t
    for d in rec(2*b,v,v-1):
        if all(sum(d[:k])<=k*(k-1)+sum(min(k,x) for x in d[k:]) for k in range(1,v+1)):
            yield d

def main():
    expected={10:[(0,-1),(1,60),(13,65),(85,71),(319,78),(857,89),(1946,103),(3882,120)],
              11:[(0,-1),(0,-1),(8,71),(74,78),(309,86),(925,95),(2197,108),(4572,124)]}
    for k in (10,11):
        for v in range(5,13):
            b=v+k-1;ds=list(degrees(v,b));M=max((sum(comb(d,2) for d in t) for t in ds),default=-1)
            assert (len(ds),M)==expected[k][v-5]
            assert not ds or comb(b,2)-M>min(48-2*v,2*b)
            print(k,v,b,len(ds),M,None if not ds else comb(b,2)-M,min(48-2*v,2*b))
    print("J20/J22 PAIRED GRAPH EXACT PASS")
if __name__=="__main__":main()
