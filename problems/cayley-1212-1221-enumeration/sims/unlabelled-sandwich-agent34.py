#!/usr/bin/env python3
"""Literal diagnostics for unlabelled sandwich-pattern species and source/sink recurrences."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations
from math import comb
from random import Random


def partitions(n):
    if n==0:
        yield ()
        return
    a=[0]
    def go(k):
        if len(a)==n:
            yield tuple(a)
            return
        for x in range(k+1):
            a.append(x); yield from go(max(k,x+1)); a.pop()
    yield from go(1)


def positions(w):
    P=[[] for _ in range(max(w,default=-1)+1)]
    for i,x in enumerate(w): P[x].append(i)
    return P


def digraph(P,m):
    k=len(P)
    return [sum(1<<j for j in range(k) if j!=i and sum(P[i][0]<x<P[i][-1] for x in P[j])>=m) for i in range(k)]


def mutual(adj):
    return any(adj[i]>>j&1 and adj[j]>>i&1 for i,j in combinations(range(len(adj)),2))


def acyclic(adj):
    reach=adj[:]; k=len(adj)
    for t in range(k):
        for i in range(k):
            if reach[i]>>t&1: reach[i]|=reach[t]
    return all(not (reach[i]>>i&1) for i in range(k))


def shuffles(a,b):
    for I in combinations(range(a+b),a):
        I=set(I);yield tuple(0 if i in I else 1 for i in range(a+b))


@lru_cache(None)
def basis(m):
    return tuple((0,1)+w+(1,0) for w in shuffles(m,m-2))+tuple((0,1)+w+(0,1) for w in shuffles(m-1,m-1))


def subword(w,p):
    j=0
    for a in w:
        if a==p[j]:
            j+=1
            if j==len(p):return True
    return False


def forbidden(w,P,m):
    for a,b in combinations(range(len(P)),2):
        if len(P[a])+len(P[b])<2*m+2: continue
        v=tuple(int(x==b) for x in w if x==a or x==b)
        z=tuple(1-x for x in v)
        if any(subword(v,p) or subword(z,p) for p in basis(m)):
            return True
    return False


def sources(adj,S):
    incoming=0
    for i in range(len(adj)):
        if S>>i&1:incoming|=adj[i]
    return S&~incoming


def local_sources(P,adj,S):
    # m=2: all singleton blocks are isolated. Only adjacent maximal spans matter.
    singleton=sum(1<<i for i in range(len(P)) if S>>i&1 and len(P[i])==1)
    V=[i for i in range(len(P)) if S>>i&1 and len(P[i])>=2]
    M=sorted((i for i in V if not any(P[j][0]<P[i][0] and P[i][-1]<P[j][-1] for j in V)),key=lambda i:P[i][0])
    out=singleton
    for t,i in enumerate(M):
        if (t==0 or not(adj[M[t-1]]>>i&1)) and (t+1==len(M) or not(adj[M[t+1]]>>i&1)):
            out|=1<<i
    return out


def extensions(adj,P=None):
    k=len(adj)
    @lru_cache(None)
    def E(S):
        if not S:return 1
        A=sources(adj,S)
        if P is not None:assert A==local_sources(P,adj,S)
        return sum(E(S^(1<<i)) for i in range(k) if A>>i&1)
    return E((1<<k)-1)


def proper(P):
    return all(not(P[i][0]<P[j][0] and P[j][-1]<P[i][-1]) for i in range(len(P)) for j in range(len(P)) if i!=j)


def sink_dp(P,adj):
    V=sorted(range(len(P)),key=lambda i:P[i][0]);k=len(V)
    @lru_cache(None)
    def E(i,j):
        if i>j:return 1
        S=sum(1<<V[t] for t in range(i,j+1))
        ans=0
        for t in range(i,j+1):
            v=V[t]
            if adj[v]&S:continue
            # Independent verification of separation across sink.
            A=sum(1<<V[x] for x in range(i,t));B=sum(1<<V[x] for x in range(t+1,j+1))
            assert all(not(adj[V[x]]&B) for x in range(i,t))
            assert all(not(adj[V[x]]&A) for x in range(t+1,j+1))
            ans+=comb(j-i,t-i)*E(i,t-1)*E(t+1,j)
        return ans
    return E(0,k-1)


def literal_count(w,k,m):
    # Actual numeric labels; literal subsequence test, not the precedence graph.
    pats=[(a,)+(b,)*m+(a,) for a in range(k) for b in range(a+1,k)]
    return sum(not any(subword(tuple(p[x] for x in w),s) for s in pats) for p in permutations(range(k)))


def exhaustive():
    np=graphs=proper_cases=labelings=0
    full=[];prim=[]
    for n in range(11):
        C=Counter();D=Counter()
        for w in partitions(n):
            P=positions(w);k=len(P);np+=1
            for m in (2,3,4):
                adj=digraph(P,m);bad=mutual(adj);graphs+=1
                assert acyclic(adj)==(not bad)
                assert forbidden(w,P,m)==bad
                if m==2 and not bad:
                    assert sources(adj,(1<<k)-1)==local_sources(P,adj,(1<<k)-1)
                if n<=8:
                    e=extensions(adj,P if m==2 and not bad else None)
                    assert (e>0)==(not bad)
                    if m==2:
                        assert e==literal_count(w,k,m)
                        from math import factorial
                        labelings+=factorial(k)
                        C[k]+=e
                        if all(a!=b for a,b in zip(w,w[1:])):D[k]+=e
                PP=[p for p in P if len(p)>=2]
                if proper(PP):
                    aa=digraph(PP,m)
                    assert sink_dp(PP,aa)==extensions(aa)
                    proper_cases+=1
        if n<=8:
            full.append(sum(C.values()));prim.append(sum(D.values()))
    return np,graphs,proper_cases,labelings,full,prim


def random_tests():
    rng=Random(3412212)
    for _ in range(15000):
        k=rng.randrange(2,15); counts=[rng.randrange(1,8) for _ in range(k)]
        w=[i for i,c in enumerate(counts) for _ in range(c)];rng.shuffle(w)
        P=positions(w);m=rng.randrange(2,7);adj=digraph(P,m)
        assert acyclic(adj)==(not mutual(adj))
        # Also arbitrary heterogeneous target thresholds.
        t=[rng.randrange(2,8) for _ in P]
        adj=[sum(1<<j for j in range(k) if j!=i and sum(P[i][0]<x<P[i][-1] for x in P[j])>=t[j]) for i in range(k)]
        assert acyclic(adj)==(not mutual(adj))
    return 15000


if __name__=='__main__':
    print('exhaustive partitions, graphs, proper cases, labelings, full, primitive:',exhaustive(),flush=True)
    print('random uniform + heterogeneous threshold graphs:',random_tests(),flush=True)
    print('PASS')
