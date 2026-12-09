#!/usr/bin/env python3
"""Exhaustive exact near-clique caps for r<=7 and n>=2r.
The analytic upper threshold in near-clique-sharpening-agent47.md closes the
unbounded n tail. Integer arithmetic; only the standard library is needed.
Support enumeration follows A43's edge-extension and degree-class
canonicalization. Coefficient signatures allow evaluating all n cheaply.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb
import sys

@lru_cache(None)
def P(j):
    assert j >= 1
    return 1 if j == 1 else 1 + (j-1)*P(j-1)

def components(edges):
    adj=defaultdict(set)
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    unseen=set(adj); cc=[]
    while unseen:
        u=min(unseen); C={u}; todo=[u]; unseen.remove(u)
        while todo:
            v=todo.pop()
            for w in adj[v]&unseen:
                C.add(w); unseen.remove(w); todo.append(w)
        cc.append(C)
    return adj,cc

@lru_cache(None)
def canon(edges):
    adj, cc=components(edges)
    keys=[]
    for C in cc:
        groups=defaultdict(list)
        for v in C: groups[len(adj[v])].append(v)
        es=[(u,v) for u,v in edges if u in C]
        best=None
        for blocks in product(*(permutations(groups[d]) for d in sorted(groups))):
            order=sum((tuple(b) for b in blocks),()); idx={v:i for i,v in enumerate(order)}
            key=tuple(sorted(tuple(sorted((idx[u],idx[v]))) for u,v in es))
            if best is None or key<best: best=key
        keys.append((len(C),best))
    offset=0; result=[]
    for size,es in sorted(keys):
        result.extend((offset+u,offset+v) for u,v in es); offset+=size
    return tuple(result)

def levels(R):
    current={()}; yield current
    for _ in range(R):
        new=set()
        for H in current:
            h=max((max(e) for e in H),default=-1)+1
            for u,v in combinations(range(h+2),2):
                if (u,v) in H or u==h+1 or (v==h+1 and u<h): continue
                new.add(canon(tuple(sorted(H+((u,v),)))))
        current=new; yield current
        canon.cache_clear()

def type_of(edges):
    adj,cc=components(edges)
    if max(map(len,adj.values()))>2: return -2
    if any(all(len(adj[v])==2 for v in C) for C in cc): return -1 if len(cc)==1 else -2
    return len(cc)-1

def signature(H,e):
    coeff=Counter(); const=-1
    for j in range(len(H)+1):
        sign=(-1)**j
        for S in combinations(H,j):
            b=type_of((e,)+S)
            if b==-2:continue
            if b==-1: const+=sign; continue
            for i in range(b+1):
                coeff[j+1+i]+=sign*2**b*(-1)**i*comb(b,i)
    return (const,tuple(sorted((q,c) for q,c in coeff.items() if c)))

def value(n,sig):
    c,coeff=sig
    return c+sum(w*P(n-q) for q,w in coeff)

def match(r):return tuple((2*i,2*i+1) for i in range(r))

def upper_threshold(r):
    d=next(s-2 for s in range(3,r+1) if r<=s*(s+1)//2)
    return 5+(86*d*r+45*r+20*d-1)//(20*d)

def eval_level(r,shapes):
    ns=list(range(2*r,max(5*r+12,upper_threshold(r)+1)))
    m=match(r); ms=signature(m,(0,2)); mc={n:value(n,ms) for n in ns}
    minima={n:mc[n] for n in ns}; wins={n:{m} for n in ns}
    for H in shapes:
        h=max(max(e) for e in H)+1
        sigs={signature(H,e) for e in combinations(range(h+2),2) if e not in H}
        for n in ns:
            if n<h:continue
            if n<h+2:
                sigset={signature(H,e) for e in combinations(range(n),2) if e not in H}
            else:sigset=sigs
            best=max(value(n,s) for s in sigset)
            if best<minima[n]:minima[n]=best;wins[n]={H}
            elif best==minima[n]:wins[n].add(H)
            # If matching cap has another larger anchor, fail: initialization
            # assumes the cross-anchor cap is the true matching cap.
            if H==m: assert best==mc[n], (r,n,best,mc[n])
    exceptions={n:wins[n] for n in ns if wins[n]!={m}}
    expected={
        4:{8:{canon(tuple((0,i) for i in range(1,5)))},
           **{n:{canon(((0,1),(0,2),(1,2),(0,3)))} for n in (9,10)}},
        5:{10:{canon(tuple((0,i) for i in range(1,6)))}},
        6:{n:{canon(tuple(combinations(range(4),2)))} for n in range(12,22)},
        7:{n:{canon(tuple(combinations(range(4),2))+((0,4),))} for n in (14,15)}
    }
    if r in expected:
        assert exceptions==expected[r],(r,exceptions)
        assert len(shapes)=={4:11,5:26,6:68,7:177}[r]
    print('r=',r,'shapes=',len(shapes),'n range=',(ns[0],ns[-1]),
          'exceptions=',[(n,minima[n]-mc[n],sorted(wins[n]),len(wins[n])) for n in exceptions],flush=True)

if __name__=='__main__':
    R=int(sys.argv[1]) if len(sys.argv)>1 else 7
    for r,shapes in enumerate(levels(R)):
        if r>=4:eval_level(r,shapes)
