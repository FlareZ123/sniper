#!/usr/bin/env python3
"""Pulling triangulations of integral transport domains for U=2 four-mark proof."""
import itertools as I,sys
from functools import lru_cache

def domain(pure=True,slack=-1,full=True,vs=None,us=None):
    if us is None:us=tuple(range(3 if pure else 4))
    if vs is None:vs=tuple(range(4))
    vertices=[]
    for i,j,k in I.product(range(-1,4),range(4),range(0 if full else -1,4)):
        if j not in us or (k>=0 and k not in vs):continue
        if slack>=0 and i<0:continue
        pos=[x for x in (i,j,k) if x>=0]
        if len(set(pos))!=len(pos):continue
        for free in ([0,1] if slack>=0 and slack not in pos else [0]):
            vertices.append(tuple(int(l==z) for z in (i,j,k) for l in range(4))+(free,))
    nc=13
    allv=frozenset(range(len(vertices)))
    facets=[frozenset(i for i,v in enumerate(vertices) if not v[j]) for j in range(nc)]
    for j in range(4):facets.append(frozenset(i for i,v in enumerate(vertices) if v[j]+v[j+4]+v[j+8]+(v[12] if slack==j else 0)==1))
    facets.extend(frozenset(i for i,v in enumerate(vertices) if sum(v[z:z+4])==1) for z in (0,4,8))
    # Every square minor of the difference matrix has magnitude <=13^(13/2)<prime.
    prime=1000000007
    @lru_cache(None)
    def rank(face):
        ids=sorted(face)
        if not ids:return -1
        a=[[x-y for x,y in zip(vertices[i],vertices[ids[0]])] for i in ids[1:]];k=0
        for j in range(nc):
            i=next((i for i in range(k,len(a)) if a[i][j]%prime),None)
            if i is None:continue
            a[k],a[i]=a[i],a[k];inv=pow(a[k][j]%prime,prime-2,prime);a[k]=[(x*inv)%prime for x in a[k]]
            for i in range(k+1,len(a)):
                t=a[i][j]%prime;a[i]=[(x-t*y)%prime for x,y in zip(a[i],a[k])]
            k+=1
        return k
    @lru_cache(None)
    def triangulate(face):
        d=rank(face)
        if d==0:return (tuple(face),)
        pivot=min(face);fs={face&f for f in facets if pivot not in f};fs=sorted((f for f in fs if rank(f)==d-1),key=lambda f:tuple(sorted(f)))
        assert fs
        out=[]
        for f in fs:
            for s in triangulate(f):
                v=(pivot,)+s;assert len(v)==d+1 and rank(frozenset(v))==d;out.append(v)
        assert len(out)==len(set(frozenset(s) for s in out))
        return tuple(out)
    S=triangulate(allv);return vertices,S,rank(allv)

def main():
    mode=sys.argv[1] if len(sys.argv)>1 else 'full'
    rows=[]
    if mode=='full':
        specs=[(True,sl,True,None,None) for sl in (-1,0,3)]
    elif mode=='slack':
        specs=[(False,sl,False,None,None) for sl in (-1,0)]
    elif mode=='two-pure':
        specs=[(True,sl,True,vs,us) for vs,us in [((0,1,3),(0,1,2)),((0,1,2,3),(0,1))] for sl in (-1,0,2,3)]
    else:raise ValueError(mode)
    for typ,spec in enumerate(specs):
        pure,sl,full,vs,us=spec
        V,S,d=domain(*spec)
        print(f'typ={typ} sl={sl} full={full} vertices={len(V)} simplices={len(S)} dim={d}',file=sys.stderr)
        us=tuple(range(3 if pure else 4)) if us is None else us;vs=tuple(range(4)) if vs is None else vs
        perms=[p for p in I.permutations(range(4)) if (sl<0 or p[sl]==sl) and {p[i] for i in us}==set(us) and {p[i] for i in vs}==set(vs)]
        def key(vs):return min(tuple(sorted(tuple(v[4*q+p[j]] for q in range(3) for j in range(4))+(v[12],) for v in vs)) for p in perms)
        seen=set();count=0
        for s in S:
            v=[V[i] for i in s];k=key(v)
            if k in seen:continue
            seen.add(k);rows.append((typ,sl,v));count+=1
        print('orbit reps',count,file=sys.stderr)
    N=max(len(v) for _,_,v in rows)
    print(len(rows),N)
    for k,(typ,sl,vs) in enumerate(rows):
        print(k,typ,sl)
        for v in vs+[vs[-1]]*(N-len(vs)):print(*v)
if __name__=='__main__':main()
