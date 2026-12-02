#!/usr/bin/env python3
"""Exact labeled mask and maximum-clique exchange constraints for order 22.

The inherited matching profile system is kept. Each mark subset's common-neighbor
sizes arise from a single labeled population in each part. Choose a disjoint
maximum-clique pair with lexicographically minimum canonical mark graph code.
Every tight clique exchange must lead to a permitted canonical code >= that code.
No unverified numerical inequality is used in the branch certificate.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations
import sys
import golden_order22_matching_agent12 as M
from active_solver_agent17 import Active
B=M.B;lin=B.lin

@lru_cache(None)
def canonical_table(t):
    pairs=list(combinations(range(t),2));ix={p:i for i,p in enumerate(pairs)}
    maps=[[ix[tuple(sorted((p[i],p[j])))]for i,j in pairs]for p in permutations(range(t))]
    return tuple(min(sum(1<<j for i,j in enumerate(m)if e>>i&1)for m in maps)for e in range(1<<len(pairs)))

# This is the explicitly proved exclusion ledger at the start of this work.
CLOSED={4:frozenset((0,1,3,7,11,12,30)),
        5:frozenset((0,1,3,15,19,20,23,54,220,1023))}

@lru_cache(None)
def exchange_patterns(t,e,A):
    """The possible multisets of adjacency categories into D minus A at a tight exchange.

    Return ALL patterns whose exchanged mark graph has canonical code >= e and
    is not in the known excluded set. The test only uses the new marked graph.
    """
    pairs=list(combinations(range(t),2));edges={p for i,p in enumerate(pairs)if e>>i&1}
    inside=[i for i in range(t)if A>>i&1];outside=[i for i in range(t)if not A>>i&1]
    b=len(inside);assert b>0 and all(p in edges for p in combinations(inside,2))
    canonical=canonical_table(t);ix={p:i for i,p in enumerate(pairs)}
    base=sum(1<<ix[i,j]for i,j in combinations(range(b),2))
    for i,j in combinations(range(len(outside)),2):
        if (outside[i],outside[j])in edges:base|=1<<ix[b+i,b+j]
    cats=[m for m in range(1<<t)if m&A==0]
    out=[]
    for pat in combinations_with_replacement(cats,b):
        code=base
        for i,m in enumerate(pat):
            for j,u in enumerate(outside):
                if m>>u&1:code|=1<<ix[i,b+j]
        cc=canonical[code]
        if cc>=e and cc not in CLOSED.get(t,()):out.append(tuple(sorted(Counter(pat).items())))
    return tuple(out)

def build(r,q,e):
    t=22-r-q;N=1<<t
    captured=[];old=M.H.M.build
    def capture(*args):
        ans=old(*args);captured.append(ans[-1]);return ans
    M.H.M.build=capture
    try:S,cc,cl,moments=M.build(r,q,e)
    finally:M.H.M.build=old
    assert len(captured)==1;profiles=captured[0]
    cliques,orb,omega=M.H.M.graph(t,e);groups=defaultdict(list)
    for A,O in orb.items():groups[O].append(A)
    assert canonical_table(t)[e]==e and e not in CLOSED[t]
    start=len(S.rows);initial=len(S.indices)
    counts=[]
    for tag,P in (('K',r),('Q',q)):
        v=[]
        for a in range(N):
            x=S.var(('exchange-mask',tag,a));S.add(x,P);v.append(x)
        S.eq(lin(*[(1,x)for x in v]),P);counts.append(v)
    K,Q=counts
    states={};marginals={}
    for O in sorted(groups):
        if O==0:continue
        w=omega[O];u0=r-w;v0=q-w
        for A in groups[O]:
            data=[]
            for u in range(u0+1):
                for v in range(v0+1):
                    if len(groups[O])==1:x=S.var(('joint-size',O,u,v))
                    else:x=S.var(('exchange-labeled-size',A,u,v));S.add(x,1)
                    data.append((u,v,x))
            S.eq(lin(*[(1,x)for u,v,x in data]),1)
            states[A]=data
            zu=[lin(*[(1,x)for u,v,x in data if u==i])for i in range(u0+1)]
            zv=[lin(*[(1,x)for u,v,x in data if v==i])for i in range(v0+1)]
            marginals[A]=(zu,zv)
            for part,z in ((K,zu),(Q,zv)):
                S.eq(lin(*[(1,part[a])for a in range(N)if a&A==A],
                         *[(-i,x)for i,x in enumerate(z)]))
        if len(groups[O])>1:
            for u in range(u0+1):
                for v in range(v0+1):
                    x=S.var(('joint-size',O,u,v))
                    S.eq(lin((1,x),*[(-1,y)for A in groups[O]for uu,vv,y in states[A]if uu==u and vv==v]))
    selectors=0
    for A in cliques:
        if not A:continue
        b=A.bit_count();pats=exchange_patterns(t,e,A)
        for tag,P,part,which in (('K',r,K,0),('Q',q,Q,1)):
            z=marginals[A][which][P-b]
            sel=[]
            for j,pat in enumerate(pats):
                x=S.var(('exchange-pattern',tag,A,j));S.add(x,1);sel.append((dict(pat),x));selectors+=1
            S.eq(lin((-1,z),*[(1,x)for _,x in sel]))
            for R in range(N):
                if R&A:continue
                lhs=lin(*[(1,part[a])for a in range(N)if a&A!=A and a&(~A&(N-1))==R])
                S.add(lin((-1,lhs),*[(pat.get(R,0),x)for pat,x in sel]))
    print('EXCHANGE',r,q,e,'vars',len(S.indices),'added',len(S.indices)-initial,
          'rows',len(S.rows)-start,'selectors',selectors,flush=True)
    return S,cc,cl,moments

if __name__=='__main__':
    M.H.CB.T=sys.modules[__name__];M.H.CB.linprog=Active()
    r,q,e,sec=map(int,sys.argv[1:5]);ok=M.H.CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=='--verify')
    sys.exit(0 if ok else 2)
