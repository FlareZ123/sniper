#!/usr/bin/env python3
from itertools import combinations
from collections import defaultdict
def ideals(d):
    rows=[(u,v) for u in range(d) for v in range(d) if u or v]
    def walk(p,a,b,start):
        if a==b==0:
            if 4<=len(p)<=d and p<=tuple(sorted((v,u) for u,v in p)):
                yield p
            return
        if len(p)==d:return
        for i in range(start,len(rows)):
            u,v=rows[i]
            if u>a or v>b or any(u*y==v*x for x,y in p):continue
            yield from walk(p+((u,v),),a-u,b-v,i+1)
    yield from walk((),d,d,0)
for d in (4,6,8):
    count=chains=boxes=0
    for p in ideals(d):
        count+=1;n=len(p)
        group=defaultdict(list)
        for s in range(d):
            for t in range(d):
                x=tuple(s*u+t*v for u,v in p)
                for i in range(n):
                    for j in range(i,n):
                        w=tuple(z+(r==i)+(r==j) for r,z in enumerate(x))
                        group[tuple(z%d for z in w)].append((s,t,w))
        for P in group.values():
            if len(P)<n:continue
            for S in combinations(P,n):
                if any(a[0]>=b[0] or a[1]<=b[1] for a,b in zip(S,S[1:])):continue
                chains+=1
                winners=[]
                for j in range(n):
                    a=[w[j] for s,t,w in S];m=max(a)
                    if m<d or a.count(m)!=1:break
                    winners.append(a.index(m))
                if len(set(winners))==n:boxes+=1
    print(d,count,chains,boxes,flush=True)
    assert boxes==0
