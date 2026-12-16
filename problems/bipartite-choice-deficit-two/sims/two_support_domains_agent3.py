#!/usr/bin/env python3
"""Pulling triangulations of saturated pure-row or one-full domains."""
from itertools import product
from functools import lru_cache

def domain(us=(0,1), vs=(1,2), slack=-1):
    # coordinates a[0:4],u[0:4],v[0:4],free R (if slack>=0)
    # a optional unless slack>=0; u mandatory; v optional unless full
    vertices=[]
    for i,j,k in product(range(-1,4),range(4),range(-1,4)):
        if j not in us or (k>=0 and k not in vs): continue
        if slack>=0 and i<0: continue
        pos=[x for x in (i,j,k) if x>=0]
        if len(set(pos))!=len(pos):continue
        for free in ([0,1] if slack>=0 and slack not in pos else [0]):
            vertices.append(tuple(int(l==z) for z in (i,j,k) for l in range(4))+(free,))
    ncoord=13
    allv=frozenset(range(len(vertices)))
    facets=[frozenset(i for i,v in enumerate(vertices) if not v[j]) for j in range(ncoord)]
    for j in range(4):
        facets.append(frozenset(i for i,v in enumerate(vertices) if v[j]+v[j+4]+v[j+8]+(v[12] if slack==j else 0)==1))
    facets.extend(frozenset(i for i,v in enumerate(vertices) if sum(v[z:z+4])==1) for z in (0,4,8))
    # Integer difference rows in {-1,0,1}; Hadamard bound 13^(13/2)<1e9+7.
    prime=1000000007
    @lru_cache(None)
    def rank(face):
        ids=sorted(face)
        if not ids:return -1
        a=[[x-y for x,y in zip(vertices[i],vertices[ids[0]])] for i in ids[1:]]
        k=0
        for j in range(ncoord):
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
        assert d>=0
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
    simplices=triangulate(allv)
    return vertices,simplices,rank(allv)
def main():
    rows=[]
    for typ,us,vs,slacks in [(0,(0,1),(1,2),[-1,0,1,2,3]),(1,(0,1),(0,1),[-1,0,2])]:
        for slack in slacks:
            V,S,d=domain(us,vs,slack)
            print(f"type={typ} slack={slack} vertices={len(V)} simplices={len(S)} dim={d}",file=__import__('sys').stderr)
            assert d==7
            for s in S:rows.append((typ,slack,[V[i] for i in s]))
    print(len(rows))
    for k,(typ,slack,vs) in enumerate(rows):
        print(k,typ,slack)
        for v in vs: print(*v)
if __name__=="__main__":main()
