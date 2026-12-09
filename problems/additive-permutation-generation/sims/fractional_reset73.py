#!/usr/bin/env python3
"""Finite exact diagnostics: parallel-token drift, product reset, time-fiber inequality."""
from fractions import Fraction as F
from itertools import product, combinations
from math import factorial
from random import Random
from functools import reduce
rng=Random(73)

def check(tokens, parts):
    vs=[v for part in parts for v in part]
    V=sum(w for e,w in tokens)
    if not V:return 0
    d={v:sum(w for e,w in tokens if v in e) for v in vs}
    c=lambda u,v:sum(w for e,w in tokens if u in e and v in e)
    count=0
    for v in vs:
        direct=F(0)
        for f,w in tokens:
            if v not in f:
                direct+=w*sum(wg for g,wg in tokens if v in g and set(g)&set(f))/V
        formula=F(0)
        for g,wg in tokens:
            if v not in g:continue
            u,z=[x for x in g if x!=v]
            parallel=sum(w for e,w in tokens if e==g)
            formula+=wg*(d[u]+d[z]-c(v,u)-c(v,z)-c(u,z)+parallel)/V
        assert direct==formula
        count+=1
    scale=F(1,2)/max(d.values())
    delta={v:1-scale*d[v] for v in vs}
    D=sum(delta[v] for v in parts[0])
    assert all(sum(delta[v] for v in part)==D for part in parts)
    fake=[(e,delta[e[0]]*delta[e[1]]*delta[e[2]]/D**2) for e in product(*parts)]
    for v in vs:
        assert sum(w for e,w in fake if v in e)==delta[v]
    for i,j in combinations(range(3),2):
        for u,v in product(parts[i],parts[j]):
            assert sum(w for e,w in fake if u in e and v in e)==delta[u]*delta[v]/D
            count+=1
    assert sum(w for _,w in fake)==D
    return count

checks=0
for n in range(2,7):
    fullparts=[[i*n+j for j in range(n)] for i in range(3)]
    for _ in range(25):
        tokens=[(tuple(rng.choice(p) for p in fullparts),F(rng.randrange(1,9),rng.randrange(1,9)))
                for _ in range(4*n*n)]
        size=rng.randrange(1,n+1)
        parts=[rng.sample(p,size) for p in fullparts]
        keep=set(sum(parts,[]));tokens=[(e,w) for e,w in tokens if set(e)<=keep]
        checks+=check(tokens,parts)

fibers=0
for s in range(1,101):
    for f in range(s//2+1):
        assert s**(3*f)*factorial(s-f)**3<=8**f*factorial(s)**3
        fibers+=1
for n in range(1,11):
    a=[F(rng.randrange(0,10),rng.randrange(1,10)) for _ in range(n)]
    for f in range(n+1):
        total=sum(reduce(lambda x,y:x*y,c,F(1)) for c in combinations(a,f))
        assert total*factorial(f)<=sum(a)**f
        fibers+=1
print('PASS',checks,'drift/reset identities;',fibers,'fiber inequalities')
