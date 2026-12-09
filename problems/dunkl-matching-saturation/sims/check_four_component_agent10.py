#!/usr/bin/env python3
"""Compare the four-component characteristic-free Hilbert series with
the general component-defect formula. No numerical ranks or tolerance."""
import argparse
from functools import lru_cache
from component_dimension_agent10 import blockdef
@lru_cache(None)
def weak_edge_count4(m):
    if min(m)<0:
        return 0
    a,b,c,d=m
    ans=0
    for e12 in range(min(a,b)+1):
        for e13 in range(min(a-e12,c)+1):
            for e14 in range(min(a-e12-e13,d)+1):
                for e23 in range(min(b-e12,c-e13)+1):
                    for e24 in range(min(b-e12-e23,d-e14)+1):
                        ans+=min(c-e13-e23,d-e14-e24)+1
    return ans
def four_image_dim(m):
    return sum(s*weak_edge_count4(tuple(x-j for x in m))
               for j,s in [(0,1),(1,1),(2,-1),(3,-1)])
def block_full_dim(sizes):
    dp={0:1}
    for s in sizes:
        nx={}
        for h,n in dp.items():
            for j in range(min(s,h)+1):
                hh=h+s-2*j
                nx[hh]=nx.get(hh,0)+n
        dp=nx
    return dp.get(0,0)
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-k",type=int,default=20)
    args=parser.parse_args()
    cnt=0
    for k in range(4,args.max_k+1):
        for a in range(1,k//4+1):
            for b in range(a,(k-a)//3+1):
                for c in range(b,(k-a-b)//2+1):
                    m=(a,b,c,k-a-b-c)
                    d=block_full_dim(m+m)-four_image_dim(m)
                    assert d==blockdef(m),(m,d,blockdef(m))
                    cnt+=1
    print("PASS",cnt,"positive four-part partitions")
if __name__=="__main__":
    main()
