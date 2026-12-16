#!/usr/bin/env python3
"""Integer replay of the ternary construction, no external dependencies."""
import argparse
from itertools import combinations
def check(k, full=False):
    N=(3**k+1)//2
    colors=[-1]*N
    for d in range(1,N):
        q=d
        for t in range(k):
            if N<3*q<2*N:
                colors[d]=t
                break
            q=(3*q)%N
        assert colors[d]>=0
    assert all(colors[d]==colors[N-d] for d in range(1,N))
    sig=[]
    for a in range(N):
        # phase = (2a+1)/(2N), then multiplication by 3
        q=2*a+1
        row=[]
        for t in range(k):
            row.append(3*q//(2*N))
            q=3*q%(2*N)
        assert sum(x==1 for x in row)%2==0
        sig.append(tuple(row))
    assert len(set(sig))==N
    if full:
        for a,b in combinations(range(N),2):
            t=colors[b-a]
            assert sig[a][t]!=sig[b][t]
        for a,b,c in combinations(range(N),3):
            assert not (colors[b-a]==colors[c-b]==colors[c-a])
    return N
if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--max-k",type=int,default=10)
    p.add_argument("--full-through",type=int,default=6)
    a=p.parse_args()
    for k in range(1,a.max_k+1):
        print(k,check(k,k<=a.full_through))
