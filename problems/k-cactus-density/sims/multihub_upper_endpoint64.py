#!/usr/bin/env python3
"""Finite diagnostics for the fixed-q upper endpoint argument.

Uses the exact ordinary/path evaluator from the preceding Agent64 checkpoint;
no floating point, no numerical asymptotic inference. The Hamilton switching
and peripheral classification are tested directly on finite labelled objects.
"""
from collections import Counter
from itertools import combinations, permutations
from random import Random
from two_hub_full_endpoint64 import edge, powerset, forced, ordinary


def signed_count(M, F, P, y, z):
    """Independent signed-label expansion, for anchor not among virtual pairs."""
    yz = edge(y,z)
    assert yz not in F and yz not in P
    y,z = yz
    labels = [(f,-1) for f in sorted(F)] + [(p,1) for p in P]
    total = -1
    for sub in powerset(tuple(labels)):
        pairs = tuple(sorted(f for f,_ in sub))
        if len(set(pairs)) < len(pairs):
            continue
        total += (-1)**sum(s == -1 for _,s in sub)*forced(M,y,z,pairs)
    return total


def matching_anchor(M, b):
    F = {edge(2*i,2*i+1) for i in range(b)}
    if b == 0:
        return signed_count(M,F,[],0,1)
    return signed_count(M,F,[],0,2)


def signed_anchor(M,F,P):
    d=Counter()
    for u,v in F:d[u]+=1;d[v]+=1
    for u,v in P:d[u]-=1;d[v]-=1
    support={u for f in list(F)+list(P) for u in f}
    fresh=[u for u in range(M+1) if u not in support]
    assert len(fresh)>=2
    if len(F)<=2:
        return fresh[:2]
    u=max(d,key=d.get)
    assert d[u]>=1
    if len(F)>=6 and d[u]==1:
        V={x for p in P for x in p}
        pos=[x for x in d if d[x]>0 and x not in V]
        return next((x,y) for x,y in combinations(pos,2) if edge(x,y) not in F)
    return u,fresh[0]


def test_signed():
    rng=Random(6402); a=b=0
    for M in range(5,11):
        E=list(combinations(range(M+1),2))
        for _ in range(100):
            F=set(rng.sample(E,rng.randrange(0,5)))
            P=[rng.choice(E),rng.choice(E)]
            A=[p for p in E if p not in F and p not in P]
            y,z=rng.choice(A)
            actual=signed_count(M,F,P,y,z)
            expected=ordinary(M,F,set(P[0]),set(P[1]),0,y,z)
            assert actual==expected,(M,F,P,y,z,actual,expected)
            a+=1
    # The proof is uniform for large M. Exact finite tests with fixed and
    # mildly growing b check cancellation, including concentrated supports.
    for M in [80,128,192,320]:
        for k in range(1,9):
            if k-1>M//16:continue
            ref=matching_anchor(M,k-1)
            for i in range(25):
                amax=min(M+1,2*k+4)
                E=list(combinations(range(amax),2))
                if i%5==0:F={edge(0,j+1) for j in range(k)}
                elif i%5==1:F={edge(2*j,2*j+1) for j in range(k)}
                else:F=set(rng.sample(E,k))
                if i%4==0:P=[rng.choice(E)]*2
                elif i%4==1:P=[rng.choice(sorted(F)),rng.choice(E)]
                else:P=[rng.choice(E),rng.choice(E)]
                y,z=signed_anchor(M,F,P)
                actual=signed_count(M,F,P,y,z)
                assert actual>ref,(M,F,P,y,z,actual,ref)
                b+=1
                forced.cache_clear()
    print('signed expansion vs independent exact path evaluator:',a)
    print('strict signed-anchor vs exact matching cap:',b)


def succ(order):
    return {u:order[(i+1)%len(order)] for i,u in enumerate(order)}


def is_cycle(S):
    n=len(S); u=next(iter(S)); seen=set()
    while u not in seen:
        seen.add(u);u=S[u]
    return len(seen)==n and u==next(iter(S))


def test_switching():
    tests=0; maxpre=0
    for n in range(6,9):
        rev=Counter()
        for tail in permutations(range(2,n)):
            order=(0,1)+tail;S=succ(order)
            for i,j in combinations(range(1,n),2):
                u,v=0,1;a=order[i];b=S[a];c=order[j];d=S[c]
                if len({u,v,a,b,c,d})!=6:continue
                T=S.copy();T[u]=b;T[a]=d;T[c]=v
                assert is_cycle(T) and T[u]!=v
                inv={v:u for u,v in T.items()}
                assert T[u]==b and inv[v]==c and T[a]==d
                R=T.copy();R[u]=v;R[a]=b;R[c]=d
                assert R==S
                rev[tuple(sorted(T.items()))]+=1;tests+=1
        assert max(rev.values())<=n
        maxpre=max(maxpre,max(rev.values()))
    print('directed Hamilton switch/inverse tests:',tests,'max preimages:',maxpre)


def peripheral_check(q,k):
    """Enumerate all peripheral internal/attachment graphs on k terminals.

    For each graph count excursions using simple DFS, reject on the first
    peripheral edge used by two distinct unoriented excursions. Then compare
    all surviving cases against the structural and edge-budget theorem.
    """
    edges=list(combinations(range(q),2))+[(u,v) for u in range(q) for v in range(q,q+k)]
    checked=good=0;maxedges=0;equal=0
    for mask in range(1<<len(edges)):
        checked+=1
        A=[[] for _ in range(q+k)];E=[]
        for i,(u,v) in enumerate(edges):
            if mask>>i&1:A[u].append(v);A[v].append(u);E.append((u,v))
        used=set();bad=False
        def walk(start,u,seen,path):
            if u>=q:
                if u<=start:return True
                if any(e in used for e in path):return False
                used.update(path);return True
            for v in A[u]:
                if seen>>v&1:continue
                if not walk(start,v,seen|(1<<v),path+(edge(u,v),)):return False
            return True
        for s in range(q,q+k):
            for u in A[s]:
                if not walk(s,u,(1<<s)|(1<<u),(edge(s,u),)):
                    bad=True;break
            if bad:break
        if bad:continue
        good+=1
        remaining=set(range(q));cs=[]
        while remaining:
            todo=[next(iter(remaining))];C=set()
            while todo:
                u=todo.pop()
                if u in C:continue
                C.add(u);todo.extend(v for v in A[u] if v<q)
            remaining-=C
            T={v for u in C for v in A[u] if v>=q}
            assert len(T)<=2
            if len(T)==2:assert all(sum(v in A[u] for u in C)==1 for v in T)
            cs.append((C,T))
        nE=len(E);bound=q*(q+1)//2;maxedges=max(maxedges,nE)
        if q>=3:assert nE<=bound
        else:assert nE<=bound+1
        if nE>=bound:
            equal+=1
            attached=(len(cs)==1 and len(cs[0][1])==1 and nE==bound)
            if nE==bound and not attached:assert used
            if nE>bound:assert q==2 and all(len(C)==1 and len(T)==2 for C,T in cs)
            if q>=3 and nE==bound and not attached:
                assert q==3 and all(len(C)==1 and len(T)==2 for C,T in cs)
    return checked,good,maxedges,equal


def main():
    test_signed();test_switching()
    for q,k in [(2,3),(3,3),(4,3),(5,2)]:
        print('peripheral enumeration q,terminals,all,valid,maxE,E>=E*:',q,k,*peripheral_check(q,k))

if __name__=='__main__':main()
