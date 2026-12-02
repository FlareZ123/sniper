#!/usr/bin/env python3
"""Exhaustive block tests for automorphisms of order 5 or 7.
See the accompanying proof for the complete reduction to these arrays.
"""
from itertools import product, permutations
from collections import Counter


def require(x):
    if not x:
        raise AssertionError('verification failed')


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def size_seven():
    vs = [v for v in product(range(5),repeat=4)
          if sum(v)==8 and dot(v,v) in (20,22)]
    ps = list(permutations(range(4)))
    def canon(m):
        return min(tuple(sorted(tuple(row[i] for i in p) for row in m)) for p in ps)
    reps = set()
    count = 0
    for a in vs:
        if a != tuple(sorted(a,reverse=True)):
            continue
        for b,c in product(vs,repeat=2):
            d = tuple(8-x-y-z for x,y,z in zip(a,b,c))
            if d not in vs:
                continue
            m = (a,b,c,d)
            if any(dot(m[i],m[j])<14 for i in range(4) for j in range(i)):
                continue
            count += 1
            reps.add(canon(m))
    size = ((4,2,1,1),(2,0,3,3),(1,3,3,1),(1,3,1,3))
    require(count==36 and reps=={canon(size)})
    return size


def helpers(p):
    mask = (1<<p)-1
    def rot(x,k):
        return ((x<<k)|(x>>(p-k))) & mask
    masks = [[x for x in range(1<<p) if x.bit_count()==d] for d in range(p+1)]
    reps = [[x for x in xs if x==min(rot(x,k) for k in range(p))] for xs in masks]
    corr = [[[ (x&rot(y,k)).bit_count() for k in range(p)]
             for y in range(1<<p)] for x in range(1<<p)]
    def good(a,b,shifts,fixed):
        return all(fixed+sum(corr[x][y][k] for x,y in zip(a,b))>=2 for k in shifts)
    def gen(size,fix,fixed=0):
        return [a for a in product(*(reps[d] if i in fix else masks[d] for i,d in enumerate(size)))
                if good(a,a,range(1,p),fixed)]
    def compatible(a,b):
        return good(a,b,range(p),0)
    return gen,compatible


def seven():
    sizes=size_seven()
    gen,compatible=helpers(7)
    rows=[gen(d,range(4) if i==0 else (0,)) for i,d in enumerate(sizes)]
    require([len(x) for x in rows]==[9,1470,1372,1372])
    stats=[]
    for a in rows[0]:
        b,c,d=([x for x in rr if compatible(a,x)] for rr in rows[1:])
        nbc=sum(compatible(x,y) for x in b for y in c)
        stats.append((len(b),len(c),len(d),nbc))
        require(nbc==0)
    print('order seven:',len(rows[0]),'normalized first rows, no compatible triple')
    print('stats:',Counter(stats))


def five():
    gen,compatible=helpers(5)
    arows=gen((2,2,2,2,0),range(5))
    brows=gen((2,2,2,0,2),(0,4))
    crows=gen((1,1,1,2,2),(0,),1)
    require([len(arows),len(brows),len(crows)]==[6,150,1250])
    stats=[]
    for a in arows:
        bs=[x for x in brows if compatible(a,x)]
        cs=[x for x in crows if compatible(a,x)]
        total=0
        for b in bs:
            cc=[x for x in cs if compatible(b,x)]
            total+=len(cc)
            for i,c in enumerate(cc):
                for j,d in enumerate(cc[i+1:],i+1):
                    if compatible(c,d):
                        require(not any(compatible(c,e) and compatible(d,e) for e in cc[j+1:]))
        stats.append((len(bs),len(cs),total))
    require(stats==[(30,30,20)]*6)
    print('order five:',len(arows),'normalized first rows; no compatible triple among the remaining three rows')


if __name__=='__main__':
    seven()
    five()
