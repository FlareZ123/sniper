#!/usr/bin/env python3
"""Integral transportation polytopes and exact pulling triangulations for U=2 union-three support (V may be slack)."""
from itertools import product
from functools import lru_cache
import sys

def domain(slack,full):
    V=[]
    for i,j,k in product(range(-1,4),range(0 if full==0 else -1,2),range(-1 if full==0 else 0,3)):
        if slack>=0 and i<0: continue
        pos=[x for x in (i,j,k) if x>=0]
        if len(set(pos))!=len(pos):continue
        for free in ([0,1] if slack>=0 and slack not in pos else [0]):
            V.append(tuple(int(l==z) for z in (i,j,k) for l in range(4))+(free,))
    allv=frozenset(range(len(V)))
    facets=[frozenset(i for i,v in enumerate(V) if not v[j]) for j in range(13)]
    for j in range(4):
        facets.append(frozenset(i for i,v in enumerate(V) if v[j]+v[j+4]+v[j+8]+(v[12] if slack==j else 0)==1))
    facets.extend(frozenset(i for i,v in enumerate(V) if sum(v[z:z+4])==1) for z in (0,4,8))
    prime=1000000007
    @lru_cache(None)
    def rank(face):
        ids=sorted(face)
        if not ids:return -1
        a=[[x-y for x,y in zip(V[i],V[ids[0]])] for i in ids[1:]]
        k=0
        for j in range(13):
            i=next((i for i in range(k,len(a)) if a[i][j]%prime),None)
            if i is None:continue
            a[k],a[i]=a[i],a[k]
            inv=pow(a[k][j]%prime,prime-2,prime)
            a[k]=[(x*inv)%prime for x in a[k]]
            for i in range(k+1,len(a)):
                t=a[i][j]%prime
                a[i]=[(x-t*y)%prime for x,y in zip(a[i],a[k])]
            k+=1
        return k
    @lru_cache(None)
    def triangulate(face):
        d=rank(face)
        if d==0:
            assert len(face)==1
            return (tuple(face),)
        pivot=min(face)
        fs={face&f for f in facets if pivot not in f}
        fs=sorted((f for f in fs if rank(f)==d-1),key=lambda f:tuple(sorted(f)))
        assert fs
        out=[]
        for f in fs:
            for simplex in triangulate(f):
                v=(pivot,)+simplex
                assert len(v)==d+1 and rank(frozenset(v))==d
                out.append(v)
        assert len(out)==len(set(frozenset(s) for s in out))
        return tuple(out)
    S=triangulate(allv)
    assert rank(allv)==8
    return V,S

def main():
    rows=[]
    for full in (0,1):
      for sl in ([-1,3] if full==0 else [-1,2,3]):
        V,S=domain(sl,full)
        print(f'full={full} slack={sl} vertices={len(V)} simplices={len(S)} dim=8',file=sys.stderr)
        for s in S:rows.append((full,sl,[V[i] for i in s]))
    print(len(rows))
    for k,(full,sl,vs) in enumerate(rows):
        print(k,full,sl)
        for v in vs: print(*v)
if __name__=='__main__':main()
