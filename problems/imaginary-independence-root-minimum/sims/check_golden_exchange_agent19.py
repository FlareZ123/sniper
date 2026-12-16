#!/usr/bin/env python3
"""Independent integer replay of the marked-clique exchange combinatorics."""
from itertools import combinations, permutations, combinations_with_replacement
from collections import Counter
from functools import lru_cache
from pathlib import Path
import ast
p=Path(__file__).with_name('golden_order22_exchange_agent19.py')
mod=ast.parse(p.read_text());defs=[x for x in mod.body if isinstance(x,ast.FunctionDef)and x.name in ('canonical_table','exchange_patterns')]
exec(compile(ast.Module(body=defs,type_ignores=[]),str(p),'exec'))
CLOSED={}

def graph_code(vertices,edges):
    return sum(1<<j for j,(u,v)in enumerate(combinations(vertices,2))if tuple(sorted((u,v)))in edges)

def canonical_direct(vertices,edges):
    return min(graph_code(p,edges)for p in permutations(vertices))

cases=patterns=0
for t in range(1,6):
    p=list(combinations(range(t),2));tab=canonical_table(t)
    reps=sorted(set(tab))
    for e in reps:
        edges={x for i,x in enumerate(p)if e>>i&1}
        for A in range(1,1<<t):
            X=[i for i in range(t)if A>>i&1]
            if any(z not in edges for z in combinations(X,2)):continue
            Y=[i for i in range(t)if not A>>i&1]
            b=len(X);Z=list(range(t,t+b));cat=[m for m in range(1<<t)if m&A==0]
            accepted=set(exchange_patterns(t,e,A))
            for pat in combinations_with_replacement(cat,b):
                ee=set(edges)|set(combinations(Z,2))
                ee.update((u,z)for z,m in zip(Z,pat)for u in Y if m>>u&1)
                q=canonical_direct(Y+Z,ee)
                assert (tuple(sorted(Counter(pat).items()))in accepted)==(q>=e)
                patterns+=1
            cases+=1
print('pattern exact checks',cases,patterns)
N=6;p=list(combinations(range(N),2));cnt=swaps=0
for e in range(1<<len(p)):
    edges={x for i,x in enumerate(p)if e>>i&1}
    cls=[tuple(i for i in range(N)if m>>i&1)for m in range(1,1<<N)]
    cls=[x for x in cls if all(z in edges for z in combinations(x,2))]
    r=max(map(len,cls));cand=[]
    for K in cls:
        if len(K)!=r:continue
        qs=[Q for Q in cls if not set(K)&set(Q)]
        if not qs:continue
        q=max(map(len,qs))
        for Q in qs:
            if len(Q)!=q:continue
            D=tuple(i for i in range(N)if i not in K and i not in Q)
            if D:cand.append((len(D),canonical_direct(D,edges),K,Q,D))
    if not cand:continue
    t,code,K,Q,D=min(cand)
    D=next(a for a in permutations(D)if graph_code(a,edges)==code)
    for P in (K,Q):
        masks=[sum(1<<i for i,d in enumerate(D)if tuple(sorted((v,d)))in edges)for v in P]
        for A in range(1,1<<t):
            a=[D[i]for i in range(t)if A>>i&1]
            if any(tuple(sorted(z))not in edges for z in combinations(a,2)):continue
            bad=[m&~A for m in masks if m&A!=A]
            assert len(bad)>=len(a)
            if len(bad)==len(a):
                assert tuple(sorted(Counter(bad).items()))in exchange_patterns(t,code,A)
                swaps+=1
    cnt+=1
print('graph exact checks',cnt,swaps)
