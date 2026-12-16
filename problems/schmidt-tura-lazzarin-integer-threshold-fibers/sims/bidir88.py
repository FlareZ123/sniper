"""Exact threshold-fiber count by a unique cut in the reciprocal-state DAG."""
from collections import Counter, defaultdict
from bisect import bisect_left
from math import gcd
import sys

def count(k, cut=None):
    if k < 1:
        raise ValueError('k must be positive')
    K=k*(k+1)
    # r >= cut is prefix, r < cut is suffix. r=K/p, positive.
    if cut is None:
        cut=min(K,3*(k+1))
    if not k+1 <= cut <= K:
        raise ValueError('cut must be an integer in [k+1,K]')
    prefixes=defaultdict(Counter)  # reduced residue -> integer part -> prefix count
    nodes=inside=0
    def forward(P,Q):
        nonlocal nodes,inside
        nodes+=1
        n,res=divmod(P,Q)
        prefixes[(res,Q)][n]+=1
        if Q==1:
            inside+=1
        if cut==K:
            return
        # inverse of r' >= cut gives r-a >= K*cut/(K-cut).
        top=(P*(K-cut)-K*cut*Q)//(Q*(K-cut))
        for a in range(top+1):
            v=P-a*Q
            N,D=K*v,K*Q+v
            g=gcd(N,D)
            forward(N//g,D//g)
    forward(K,1)
    distinct=sum(map(len,prefixes.values()))
    # For each fractional part store sorted integer parts and suffix sums.
    table={}
    for key,bag in prefixes.items():
        ns=sorted(bag)
        sums=[0]*(len(ns)+1)
        for i in range(len(ns)-1,-1,-1):
            sums[i]=sums[i+1]+bag[ns[i]]
        table[key]=(ns,sums)
    prefixes.clear()
    backnodes=cross=0
    def backward(P,Q):
        nonlocal backnodes,cross
        backnodes+=1
        N,D=K*P,K*Q-P
        g=gcd(N,D)
        N,D=N//g,D//g
        # Exactly one crossing edge: r_prefix = N/D + integer a >= 0.
        n,res=divmod(N,D)
        hit=table.get((res,D))
        if hit is not None:
            ns,sums=hit
            cross+=sums[bisect_left(ns,n)]
        # Other predecessor states must stay strictly below cut.
        for a in range(max(0,(cut*D-N+D-1)//D)):
            backward(N+a*D,D)
    # Terminal r is integral, with last block >=1.
    for r in range(k+1,cut):
        backward(r,1)
    return inside+cross,nodes,backnodes,distinct

if __name__=='__main__':
    for k in map(int,sys.argv[1:]):
        print(k,*count(k),flush=True)
