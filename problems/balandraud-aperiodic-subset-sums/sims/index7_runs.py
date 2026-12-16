#!/usr/bin/env python3
"""Finite proper-direction fibers at the two small odd-II orders."""
from itertools import combinations
def main():
    ncases=0;min_gap=None
    for k,h in [(9,13),(11,19)]:
        S=2*k+1;target=2*S+1
        def check(z):
            nonlocal ncases,min_gap
            g=z-target;assert g>0
            ncases+=1;min_gap=g if min_gap is None else min(min_gap,g)
        for n in range(1,k+1):
            u=S-2*n
            if u>=h or n>=h:continue
            check(2*min(h,2*n-1)+2*min(h,u+n-1)+max(min(h,2*n-1),u))
            if n>=2:
                t=(n+1)//2
                check(2*min(h,n+t-1)+2*min(h,u+n-1)+max(min(h,n+t-1),min(h,2*u-1)))
        for a in range(1,k):
            for b in range(1,k-a+1):
                u=S-2*(a+b)
                if u>=h or a>=h or b>=h:continue
                check(min(h,2*max(u,a,b)-1)+2*min(h,a+b-1)+2*min(h,u+a-1)+2*min(h,u+b-1))
    print('index 7 small length profiles',ncases,'min gap',min_gap)
    n=0;mg=None
    for k,h,q in [(9,7,13),(11,7,19)]:
        S=2*k+1;assert S>13
        for x,y in combinations(range(1,(q+1)//2),2):
            for a in range(1,5):
                for b in range(1,5):
                    u=S-2*(a+b)
                    if not 1<=u<=5:continue
                    w={0:u,x:a,q-x:a,y:b,q-y:b};v={}
                    for i,ni in w.items():
                        for j,nj in w.items():
                            z=(i+j)%q;v[z]=max(v.get(z,0),min(h,ni+nj-1))
                    g=sum(v.values())-(2*S+1);assert g>0
                    n+=1;mg=g if mg is None else min(mg,g)
    print('order 7 small profiles',n,'min gap',mg)
    print('PASS')
if __name__=='__main__':main()
