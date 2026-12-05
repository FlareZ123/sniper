from functools import lru_cache
from itertools import product

def canon(v):
    return tuple(sorted(x for x in v if x))

def L(x):
    return (x-1).bit_length()

def formula(v, star, bfs=False):
    if not v:
        return 0
    if len(v)==1:
        return 0 if star else 1
    p=[x-1 if bfs else L(x) for x in v]
    q=sum(p)+len(v)-max(p)-1
    return min(sum(p),q) if star else q+1

@lru_cache(None)
def rec(v, star, bfs):
    if not v:
        return 0
    if len(v)==1:
        return 0 if star else 1
    if max(v)==1:
        return 0 if star else len(v)
    choices=[]
    for i,x in enumerate(v):
        choices.append(rec(canon(v[:i]+(x-1,)+v[i+1:]),star,bfs))
        for a in range(1,x):
            for c in range(1,x-a+1):
                b=x-a-c
                if bfs and (a,b,c)!=(1,0,x-1):
                    continue
                w1=canon(v[:i]+(a+b,)+v[i+1:])
                w2=canon(v[:i]+(b+c,)+v[i+1:])
                choices.append(max(rec(w1,star,bfs),rec(w2,star,bfs)))
    return 1+min(choices)

if __name__=="__main__":
    profiles=set()
    for r in range(1,7):
        for v in product(range(1,8),repeat=r):
            if sum(v)<=24:
                profiles.add(canon(v))
    for v in profiles:
        for star,bfs in product([False,True],repeat=2):
            assert rec(v,star,bfs)==formula(v,star,bfs),(v,star,bfs)
    print("PASS",len(profiles),"partitions",4*len(profiles),"exact comparisons",rec.cache_info())
