#!/usr/bin/env python3
"""Independent exact local diagnostic; not the proof of tail recurrence."""
from bisect import bisect_right
from itertools import accumulate
import argparse

def trial(g,m,h,k):
    gaps=[g]*(m-h)+[g+1]*h
    P=sum(gaps);r=P+k
    word=[0]*P
    for x in accumulate(gaps):word[x-1]=1
    L=[sum(word[(v-j)%P] for j in range(r)) for v in range(P)]
    assert set(L)=={m,m+1}
    S=list(accumulate([L[v%P] for v in range(P+g+3)],initial=0))
    count=0
    for v in range(P):
        if L[v]!=m:continue
        actual=[]
        for A in range(m):
            x=S[v]+A
            assert bisect_right(S,x)-1==v
            actual.append(bisect_right(S,x+r)-1-v)
        assert actual==gaps,(g,m,h,k,v,actual,gaps)
        count+=m
    return count

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--gmax',type=int,default=14);p.add_argument('--mmax',type=int,default=8);args=p.parse_args()
    cases=phases=0
    for g in range(3,args.gmax+1):
        for m in range(2,min(args.mmax,g)+1):
            for h in range(1,m):
                for k in range(1,g-h):
                    phases+=trial(g,m,h,k);cases+=1
    print('PASS',cases,'parameter tuples;',phases,'individual inverse phases')
