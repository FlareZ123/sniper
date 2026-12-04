#!/usr/bin/env python3
"""Exact pulling triangulation of center marked/cross polytope.
Coordinates a[0:4], s[0:4]. Vertices integral: choose 2 distinct s rows,
optional mark row distinct from them. Output barycentric linear forms.
"""
from itertools import combinations
from functools import lru_cache

N=4
vertices=[]
for ij in combinations(range(N),2):
    for k in [-1]+[z for z in range(N) if z not in ij]:
        a=[int(z==k) for z in range(N)]
        s=[int(z in ij) for z in range(N)]
        vertices.append(tuple(a+s))
# Original inequalities a_i>=0, s_i>=0, a_i+s_i<=1, sum a<=1.
facets=[]
for j in range(8):
    facets.append(frozenset(i for i,v in enumerate(vertices) if not v[j]))
for j in range(4):
    facets.append(frozenset(i for i,v in enumerate(vertices) if v[j]+v[j+4]==1))
facets.append(frozenset(i for i,v in enumerate(vertices) if sum(v[:4])==1))
prime=1000000007
@lru_cache(None)
def rank(face):
    ids=sorted(face)
    if not ids:return -1
    a=[[x-y for x,y in zip(vertices[i],vertices[ids[0]])] for i in ids[1:]]
    k=0
    for j in range(8):
        i=next((i for i in range(k,len(a)) if a[i][j]%prime),None)
        if i is None:continue
        a[k],a[i]=a[i],a[k]
        inv=pow(a[k][j]%prime,prime-2,prime)
        a[k]=[(x*inv)%prime for x in a[k]]
        for i in range(k+1,len(a)):
            t=a[i][j]%prime
            a[i]=[(x-t*y)%prime for x,y in zip(a[i],a[k])]
        k+=1
    # Hadamard: every minor of the original {-1,0,1} difference
    # matrix has absolute determinant at most 8^4 < prime.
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
def main():
    S=triangulate(frozenset(range(len(vertices))))
    assert len(vertices)==18 and rank(frozenset(range(18)))==7
    B=triangulate(facets[-1])
    assert len(S)==48 and len(B)==16
    print(len(S)+len(B))
    for k,si in enumerate(S):
        print(k,4)
        for i in si:print(*vertices[i])
    for k,si in enumerate(B):
        print(len(S)+k,3)
        # Pad to eight barycentric forms by duplicating final vertex, preserving cover.
        si=si+(si[-1],)
        for i in si:print(*vertices[i])
if __name__=="__main__":main()
