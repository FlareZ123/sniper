#!/usr/bin/env python3
"""Literal rank-layer extraction and safe-cut packing from failing paths."""
from bisect import bisect_left
from collections import Counter
from itertools import combinations_with_replacement
import random
from terminal_frontier84 import states_of, cuts_of, frontier, compositions


def rank_certificate(w, radii):
    k,a,b = len(radii),min(radii),max(radii)
    f = frontier(w,radii)
    if f[-1] == len(w):
        return None
    N = f[-1]
    c = cuts_of(w)
    states,incoming = states_of(radii)
    byend = [[] for _ in range(N+1)]
    pivots = {}
    for i,edges in enumerate(incoming):
        for j,r in edges:
            p,q = f[j],f[i]
            h = bisect_left(c,c[q]-r)
            assert p < h <= q
            assert c[q]-c[h-1] >= r+1 and c[h+1]-c[p+1] >= r+1
            pivots[(j,i)] = h
            byend[q].append((h-1,r))
            if h+1<=N:
                byend[h+1].append((p+1,r))
    L = [0]*(N+1)
    for q in range(1,N+1):
        L[q] = max([L[q-1]]+[L[p]+1 for p,r in byend[q]])
    assert L[-1]>=k
    M = c[N]
    if L[-1]>k:
        assert M >= (k+1)*(a+1)
        return (0,L[-1])
    for p,s in zip(f,states):
        assert L[p]==sum(s)
    t = [bisect_left(L,j) for j in range(k+1)] + [N+1]
    assert all(t[j]<t[j+1] for j in range(k+1))
    E = [min(t[j]+1,t[j+1]-1) for j in range(k+1)]
    groups = sorted(Counter(radii).items())
    ind = {s:i for i,s in enumerate(states)}
    s = [0]*len(groups)
    rest = [j for j,(_,m) in enumerate(groups) for _ in range(m)]
    rest.pop() # reserve one largest slot
    for j in range(k):
        T = s[:]; T[-1]+=1
        i,l = ind[tuple(s)],ind[tuple(T)]
        p,q,h = f[i],f[l],pivots[(i,l)]
        assert t[j]<=p<t[j+1] and t[j+1]<=q<t[j+2]
        assert h in (t[j+1]-1,t[j+1])
        if h<t[j+1] or t[j+1]+1<t[j+2]:
            x,y = p+1,h+1
        else:
            x,y = h-1,q
        assert E[j]<=x<y<=E[j+1]<=N
        assert c[y]-c[x]>=b+1
        if j<k-1:
            s[rest[j]]+=1
    assert M >= k*(b+1)
    return (1,k)


def main():
    rng=random.Random(8402)
    checked=rank0=rank1=0
    for _ in range(15000):
        k=rng.randrange(1,8)
        a=rng.randrange(0,40)
        b=a+rng.randrange(0,15)
        rs=sorted(rng.randrange(a,b+1) for _ in range(k))
        w=[rng.randrange(1,2*(b+1)+1) for _ in range(rng.randrange(1,25))]
        ans=rank_certificate(w,rs)
        if ans is not None:
            rank0+=ans[0]==0;rank1+=ans[0]==1
        checked+=1
    exact=0
    for k in range(1,5):
        for rs in combinations_with_replacement(range(5),k):
            a,b=min(rs),max(rs)
            cap=min(k*(b+1),(k+1)*(a+1))
            if cap>13:continue
            for pre in compositions(cap-1):
                assert frontier(pre+[b+1],rs)[-1]==len(pre)+1
                exact+=1
            if k*(b+1)<= (k+1)*(a+1):
                assert rank_certificate([b+1]*(k+1),rs) is not None
    print('PASS:',checked,'seeded paths;',rank0,'larger rank;',rank1,
          'minimal rank;',exact,'exhaustive threshold words')

if __name__=='__main__':main()
