#!/usr/bin/env python3
"""Exact r=3 feasibility in at most five simultaneous-source rounds.
Symmetry fixes first source and intersection size with second; third source
orbits under their common stabilizer are parameterized by four cell counts.
After that all fourth-source possibilities are checked (with a sound prune).
"""
from itertools import combinations, product
from functools import lru_cache
import sys

def main(k,s):
    n=3*k+s; U=(1<<n)-1
    V=[sum(1<<j for j in c) for c in combinations(range(n),k)]
    ix={a:i for i,a in enumerate(V)}; full=(1<<len(V))-1
    bit=lambda a: 1<<ix[a]
    @lru_cache(maxsize=300000)
    def submask(x):
        pts=[i for i in range(n) if x>>i&1]
        return sum(bit(sum(1<<j for j in c)) for c in combinations(pts,k))
    def members(x):
        while x:
            y=x&-x;yield V[y.bit_length()-1];x^=y
    def prop(B):
        C=B; arr=list(members(B))
        for i,a in enumerate(arr):
            for b in arr[:i]:
                if not a&b:C |= submask(U^a^b)
        return C
    @lru_cache(maxsize=None)
    def containing_point(i):
        return sum(bit(a) for a in V if a>>i&1)
    first=(1<<k)-1
    tried=0; ytried=0; best=len(V); winner=None
    for t in range(k):
        second=((1<<t)-1)|(((1<<(k-t))-1)<<k)
        cells=[first&second,first&~second,second&~first,U&~(first|second)]
        pts=[[i for i in range(n) if m>>i&1] for m in cells]
        B2=bit(first)|bit(second)
        B3base=prop(B2)
        local_best=len(V)
        for counts in product(*(range(min(k,len(p))+1) for p in pts)):
            if sum(counts)!=k:continue
            third=sum(1<<i for p,c in zip(pts,counts) for i in p[:c])
            if third in (first,second):continue
            tried+=1
            B3=B3base|bit(third)
            B4base=prop(B3)
            B5base=prop(B4base)
            M=full^B5base
            # A fourth source may itself be already propagated in round four,
            # but must not be in B3. It can only create fifth-round targets
            # disjoint from itself. The fifth source adds at most one vertex.
            if M.bit_count()<=1:
                winner=(t,counts,third,None,M.bit_count());break
            Mdeg=[(M&containing_point(i)).bit_count() for i in range(n)]
            for Y in V:
                ybit=bit(Y)
                if B3&ybit:continue
                if any(Mdeg[i]>2 for i in range(n) if Y>>i&1):continue
                inter=0
                for i in range(n):
                    if Y>>i&1:inter|=M&containing_point(i)
                if (inter&~ybit).bit_count()>1:continue
                ytried+=1
                F=B5base|ybit
                for W in members(B4base):
                    if not W&Y:F|=submask(U^W^Y)
                miss=(full^F).bit_count()
                if miss<local_best:local_best=miss
                if miss<=1:
                    winner=(t,counts,third,Y,miss);break
            if winner:break
        best=min(best,local_best)
        print('t',t,'X profiles',tried,'Y survivors',ytried,'best surviving missing',local_best,flush=True)
        if winner:break
    print('k,s',k,s,'vertices',len(V),'winner',winner,'best',best,'cache',submask.cache_info())
    return winner
if __name__=='__main__':main(*map(int,sys.argv[1:]))
