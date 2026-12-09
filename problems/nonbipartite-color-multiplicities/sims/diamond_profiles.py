#!/usr/bin/env python3
from itertools import combinations_with_replacement
from functools import lru_cache

@lru_cache(None)
def perf(l,s):
    a,b=[i for i in range(3) if i!=s];p=[]
    for i in range(l+1):
        x=[0]*3;x[a]=i;x[b]=l-i;p.append(tuple(x))
    x=[0]*3;x[s]=l;p.append(tuple(x));return tuple(p)

@lru_cache(None)
def sumperf(items):
    if not items:return frozenset({(0,0,0)})
    a,b=items[-1];return frozenset(tuple(x+y for x,y in zip(p,q)) for p in sumperf(items[:-1]) for q in perf(a,b))

def missing(items,d):
    H=sum(l for l,s in items);valid=set()
    for j,(l,s) in enumerate(items):
        if l<d:continue
        for x in sumperf(items[:j]+items[j+1:]):
            for a in range(l-d+1):
                for b in range(l-d-a+1):valid.add((x[0]+a,x[1]+b,x[2]+l-d-a-b))
    return {(a,b,H-d-a-b) for a in range(H-d+1) for b in range(H-d-a+1)}-valid

def prediction(items,d):
    H=sum(l for l,s in items)
    if H<d or d==1:return set()
    ls={l for l,s in items};ss={s for l,s in items}
    if len(ls)>1:return set()
    l=next(iter(ls));answer=set()
    for a in range(H-1):
        for b in range(H-1-a):
            p=(a,b,H-2-a-b)
            if l==1 or (len(ss)==1 and p[next(iter(ss))]%l==l-1):
                answer.add(p)
            elif len(ss)==2 and all(p[s]%l==l-1 for s in ss) and p[next(iter(set(range(3))-ss))]==0:
                answer.add(p)
    return answer

if __name__=='__main__':
    total=profiles=bad=0
    for r in range(1,6):
        count=0
        for items in combinations_with_replacement([(l,s) for l in range(1,5) for s in range(3)],r):
            H=sum(l for l,s in items)
            if H<2:continue
            for d in (1,2):
                got=missing(items,d);want=prediction(items,d)
                assert got==want,(items,d,got,want)
                profiles+=(H-d+1)*(H-d+2)//2;bad+=len(got)
            count+=1
        total+=count;print(r,count,'multisets PASS',flush=True)
    print(total,'multisets;',profiles,'half-quota profiles;',bad,'obstructions; PASS')
