#!/usr/bin/env python3
"""Exact small-instance regression for the reversible critical set results."""
from itertools import combinations, product
from random import Random
from collections import Counter
from math import isqrt


def valid(adj,f,S):
    return all((len(adj[v]-S)<f[v] if v in S else len(adj[v]&S)>=f[v]) for v in range(len(adj)))


def brute(adj,f,k):
    for r in range(k+1):
        for p in combinations(range(len(adj)),r):
            if valid(adj,f,set(p)):return set(p)
    return None


def mkgraph(n,edges):
    adj=[set() for _ in range(n)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    return adj


def nextprime(n):
    def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
    while not prime(n):n+=1
    return n


def hash_masks(P,l):
    # Polynomial-size deterministic color family times l^{O(l)}.
    p=nextprime(max(2,len(P)));r=2*l*l
    # Small P cases allow the family of all size-l subsets directly. This
    # is also bounded by l^{O(l)} when |P|<=2*l*l.
    if len(P)<=r:
        for T in combinations(range(len(P)),min(l,len(P))):
            yield {P[j]:1<<i for i,j in enumerate(T)}
        return
    seen=set()
    for a in range(1,p):
        for b in range(p):
            z=[((a*j+b)%p)%r for j in range(len(P))]
            for T in combinations(range(r),l):
                c={v:1<<i for i,v in enumerate(T)}
                H=tuple(c.get(x,0) for x in z)
                if H not in seen:
                    seen.add(H);yield dict(zip(P,H))


def solve(adj,f,k):
    n=len(adj)
    if any(v<1 for v in f):return None
    if k>=n:return set(range(n))
    F={i for i in range(n) if f[i]>k};l=k-len(F)
    if l<0:return None
    if l==0:return F if valid(adj,f,F) else None
    P=sorted(v for v in range(n) if v not in F and len(adj[v])<=2*k-2)
    l=min(l,len(P))
    if l==0:return F if valid(adj,f,F) else None
    R={v for v in range(n) if v not in F and f[v]>len(adj[v]&F)}
    d={v:f[v]-len(adj[v]&F) for v in R}
    for v in F:
        need=max(0,len(adj[v])-f[v]+1-len(adj[v]&F))
        if need:d[v]=need
    if sum(d.values())>(3*k-2)*l:return None
    if not d:return F if valid(adj,f,F) else None
    rows=sorted(d);target=tuple(d[v] for v in rows)
    # Enumerate connected sets by expansion; every connected set has a
    # spanning tree and hence an ordering of vertices via such additions.
    # Bound O(n*(2*k)^{O(k)}) via the equivalent DFS-walk enumeration.
    ps=set(P);sets={frozenset([v]) for v in P};blocks=[]
    for size in range(1,l+1):
        for C in sets:
            if all(len(adj[v]-(F|C))<f[v] for v in C):
                q=tuple(min(d[v],len(adj[v]&C)+(d[v] if v in R and v in C else 0)) for v in rows)
                blocks.append((C,q))
        if size<l:sets={C|{v} for C in sets for u in C for v in adj[u]&ps-C}
    # For each hash, disjoint colors ensure disjoint chosen vertex blocks.
    for H in hash_masks(P,l):
        choices=[]
        for C,q in blocks:
            mask=0
            for v in C:
                c=H.get(v,0)
                if not c or mask&c:break
                mask|=c
            else:choices.append((mask,q,C))
        dp={(0,(0,)*len(rows)):frozenset()}
        todo=list(dp)
        for M,q in todo:
            if q==target:
                result=F|set(dp[M,q]);assert len(result)<=k and valid(adj,f,result);return result
            for m,p,C in choices:
                if M&m:continue
                q1=tuple(min(t,a+b) for t,a,b in zip(target,q,p));key=(M|m,q1)
                if key not in dp:dp[key]=dp[M,q]|C;todo.append(key)
    return None


def set_cover_instance(u,sets,l,split=False):
    # Nontrivial covered universe, l>=1. Duplicate each candidate K+1 times.
    a=u+1;K=a+l
    cols=[S for S in sets for _ in range(K+1)]
    edges=[(v,a+j) for j,S in enumerate(cols) for v in (set(S)|{u})]
    if split:edges.extend(combinations(range(a),2))
    adj=mkgraph(a+len(cols),edges)
    f=[len(adj[v])-(a-1 if split else 0) for v in range(a)]+[1]*len(cols)
    return adj,f,K,a


def test_cover():
    r=Random(601);cases=0
    for u in range(1,5):
        for _ in range(20):
            sets=[{v for v in range(u) if r.randrange(2)} for _ in range(4)]
            if set().union(*sets)!=set(range(u)):continue
            for l in range(1,u+1):
                possible=any(set().union(*[sets[i] for i in I])==set(range(u)) for j in range(l+1) for I in combinations(range(len(sets)),j))
                for split in (False,True):
                    adj,f,K,a=set_cover_instance(u,sets,l,split)
                    assert all(f[v]>K for v in range(a))
                    # Enumerate selected ORIGINAL sets: duplication doesn't
                    # affect coverage; direct check every distinct pattern.
                    found=False
                    for j in range(l+1):
                        for I in combinations(range(len(sets)),j):
                            S=set(range(a))|{a+i*(K+1) for i in I}
                            got=valid(adj,f,S)
                            assert got==(set().union(*[sets[i] for i in I])==set(range(u)))
                            found|=got
                    assert found==possible;cases+=1
    return cases


def sat_graph(n,clauses):
    g=isqrt(n-1)+1;blocks=[list(range(i,min(i+g,n))) for i in range(0,n,g)]
    b=len(blocks);a=3*g+1;K=a+2*b
    # row vertices = universal forced, block forced, clause checks.
    rows=a+b+len(clauses);edges=[];options=[];v=rows
    for i,block in enumerate(blocks):
        pool=[]
        for assignment in product((False,True),repeat=len(block)):
            A=dict(zip(block,assignment));good={j for j,C in enumerate(clauses) if any(x in A and A[x]==truth for x,truth in C)}
            ns=set(range(a))|{a+i}|{a+b+j for j in good}
            pool.append((v,A,good))
            for _ in range(K+1):edges.extend((z,v) for z in ns);v+=1
        options.append(pool)
    adj=mkgraph(v,edges);f=[len(adj[z]) for z in range(a+b)]+[1]*len(clauses)+[a]*(v-rows)
    assert all(f[z]>K for z in range(a+b))
    return adj,f,K,a+b,options


def test_sat():
    r=Random(2026);cases=assignments=0
    for n in range(1,9):
        for _ in range(20):
            clauses=[];occ=Counter()
            for _ in range(2*n):
                pool=[v for v in range(n) if occ[v]<3]
                if not pool:break
                p=r.sample(pool,r.randint(1,min(3,len(pool))));occ.update(p)
                clauses.append([(v,bool(r.randrange(2))) for v in p])
            adj,f,K,a,options=sat_graph(n,clauses)
            for choice in product(*options):
                A={v:b for _,d,_ in choice for v,b in d.items()}
                sat=all(any(A[x]==b for x,b in C) for C in clauses)
                S=set(range(a))|{v for v,_,_ in choice}
                assert len(S)==K and valid(adj,f,S)==sat
                assignments+=1
            cases+=1
    return cases,assignments


def main():
    count=0
    for n in range(1,5):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            adj=mkgraph(n,[e for j,e in enumerate(E) if mask>>j&1])
            for f in product(*(range(1,len(a)+2) for a in adj)):
                for k in range(n+1):
                    assert (solve(adj,f,k) is None)==(brute(adj,f,k) is None),(adj,f,k)
                    count+=1
    r=Random(723)
    for n in range(5,9):
        for _ in range(50):
            adj=mkgraph(n,[e for e in combinations(range(n),2) if r.randrange(3)==0]);f=[r.randint(1,len(a)+1) for a in adj];k=r.randrange(n+1)
            assert (solve(adj,f,k) is None)==(brute(adj,f,k) is None),(adj,f,k);count+=1
    print('algorithm exact comparisons:',count,flush=True)
    print('set-cover graph equivalence:',test_cover(),flush=True)
    print('grouped-SAT graphs and assignments:',test_sat(),flush=True)

if __name__=='__main__':main()
