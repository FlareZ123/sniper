#!/usr/bin/env python3
"""Exact replay of forbidden-rectangle clique-polynomial separation (Agent 8).
No LP, NumPy, external solver, or machine-width integers. The certificate format:
number of cases; for each case r q k F, F ordered forbidden (Q,K) sizes,
4 residue coefficients; then for each j=1..23-r-q, moment count and
(a,b,s,t,lambda) records. Use direct trajectory enumeration (not max-plus DP).
"""
from functools import lru_cache
from itertools import combinations, permutations
from math import comb, factorial
from pathlib import Path
import random
import sys


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def add(u, v):
    return tuple(x+y for x, y in zip(u, v))


def mul(n, u):
    return tuple(n*x for x in u)


X = [(1, 0, 0, 0)]
for _ in range(28):
    a,b,c,d = X[-1]
    X.append((-d,a,b-3*d,c))


@lru_cache(None)
def residue(a, d):
    z=(0,0,0,0)
    for i in range(d+1):
        z=add(z,mul(C(d,i),X[a+i]))
    return z


@lru_cache(None)
def chains(cap,j):
    def go(s):
        if len(s)==j+1:
            yield s
        else:
            for k in range(min(s[-1],cap-len(s))+1):
                yield from go(s+(k,))
    return tuple(go((cap,)))


@lru_cache(None)
def paths(chain):
    """All degree trajectories satisfying nested-set interval bounds."""
    def rec(p):
        t=len(p)
        if t==len(chain):
            yield p
        else:
            lo=0 if t==0 else max(0,p[-1]-(chain[t-1]-chain[t]))
            hi=chain[t] if t==0 else min(p[-1],chain[t])
            for d in range(lo,hi+1):
                yield from rec(p+(d,))
    return tuple(rec(()))


def classes(cap,j,k):
    return [(a,p) for a in range(1,k+1) for p in range(min(j,cap-a)+1)]


def evaluate(r,q,k,forbid,ell,j,moments):
    h=23-r-q
    w=[C(h,t) for t in range(j+1)]
    A,B=chains(q,j),chains(r,j)
    score=lambda a,d:sum(e*x for e,x in zip(ell,residue(a,d)))
    # The complete graph on the own shore implies local union clique bounds.
    def allowed(a,p,t,d,left):
        return (a+d<=r and (t>p or a+d+t<=r) and
                all(not (a>=u and d>=v) if left else not (d>=u and a>=v)
                    for u,v in forbid))
    def tables(P,cap,left):
        W=[]
        for a,p in P:
            T=[]
            for t in range(j+1):
                z=[]
                for d in range(cap+1):
                    if not allowed(a,p,t,d,left):
                        z.append(None);continue
                    val=w[t]*score(a+t,d) if left and t<=p else 0
                    for aa,bb,s,u,lam in moments:
                        if left and a==aa and s<=p and t==u:
                            val+=lam*C(d,bb)
                        elif not left and a==bb and u<=p and t==s:
                            val-=lam*C(d,aa)
                    z.append(val)
                T.append(z)
            W.append(T)
        return W
    def sides(own,opp,P,left):
        W=tables(P,opp[0][0],left)
        mult=[[C(s[p],a)-(C(s[p+1],a) if p<j else 0) for a,p in P]
              for s in own]
        ans=[]
        for chain in opp:
            pp=paths(chain)
            maxima=[]
            for T in W:
                # Direct complete enumeration, including trajectories after last survival.
                vals=[]
                for d in pp:
                    zz=[T[t][v] for t,v in enumerate(d)]
                    if all(v is not None for v in zz):vals.append(sum(zz))
                assert vals, (chain,T)
                maxima.append(max(vals))
            ans.append([sum(x*y for x,y in zip(m,maxima)) for m in mult])
        return ans
    L=sides(A,B,classes(q,j,q),True)
    R=sides(B,A,classes(r,j,k),False)
    P=[sum(w[t]*score(t,s[t]) for t in range(j+1)) for s in B]
    return len(A)*len(B),max(P[b]+L[b][a]+R[a][b] for b in range(len(B)) for a in range(len(A)))


def read_certificate(path):
    z=iter(map(int,Path(path).read_text().split()))
    n=next(z);assert 1<=n<=100
    for _ in range(n):
        r,q,k,f=[next(z) for i in range(4)]
        assert (r,q) in [(12,7),(12,8),(13,7),(13,8)] and 1<=k<=r and 1<=f<=5
        F=tuple((next(z),next(z)) for i in range(f));assert all(1<=a<=q and 1<=b<=r for a,b in F)
        ell=[next(z) for i in range(4)];assert any(ell)
        LL=[]
        for j in range(1,24-r-q):
            m=next(z);assert 0<=m<=10000
            L=[tuple(next(z) for i in range(5)) for _ in range(m)]
            assert all(1<=a<=q and 1<=b<=k and 0<=s<=j and 0<=t<=j for a,b,s,t,w in L)
            assert len({v[:4] for v in L})==m
            LL.append(L)
        yield r,q,k,F,ell,LL
    assert next(z,None) is None


def literal_test():
    # Independently enumerate every literal clique and every mark permutation
    # on 100 small graphs. The test imposes no clique-number assumptions.
    rng=random.Random(874210)
    for trial in range(100):
        r,q,h=4,3,2+trial%2
        K=tuple(range(r));Q=tuple(range(r,r+q));Z=tuple(range(r+q,r+q+h));V=K+Q+Z
        E={frozenset((u,v)) for u,v in combinations(V,2) if (u in K and v in K) or (u in Q and v in Q) or rng.randrange(2)}
        edge=lambda u,v:frozenset((u,v)) in E
        clique=lambda S:all(edge(u,v) for u,v in combinations(S,2))
        subs=lambda S,a:combinations(S,a)
        target=[sum(clique(S) for S in subs(V,a)) for a in range(len(V)+1)]
        acc=[0]*len(target)
        for p in permutations(Z):
            A,B=[Q],[K]
            for t,u in enumerate(p,1):
                if not clique(p[:t]):break
                A.append(tuple(v for v in A[-1] if edge(u,v)))
                B.append(tuple(v for v in B[-1] if edge(u,v)))
            for t,(Qt,Kt) in enumerate(zip(A,B)):
                for a in range(len(Qt)+1):
                    for S in subs(Qt,a):
                        d=sum(all(edge(v,u) for u in S) for v in Kt)
                        for b in range(d+1):acc[a+b+t]+=C(h,t)*C(d,b)
            for s,Qs in enumerate(A):
                for t,Kt in enumerate(B):
                    for a in range(1,q+1):
                        for b in range(1,r+1):
                            l=sum(C(sum(all(edge(u,v) for u in S) for v in Kt),b) for S in subs(Qs,a))
                            rr=sum(C(sum(all(edge(u,v) for v in T) for u in Qs),a) for T in subs(Kt,b))
                            assert l==rr
        assert acc==[factorial(h)*x for x in target]
    print('100 literal marked-graph coefficient/rectangle identity tests PASS',flush=True)


def main(path):
    literal_test()
    count=0
    for r,q,k,F,ell,LL in read_certificate(path):
        for j,L in enumerate(LL,1):
            n,v=evaluate(r,q,k,F,ell,j,L)
            print(f'r={r} q={q} forbidden={F} j={j} chains={n} max={v}',flush=True)
            assert v<0
            count+=1
    print(f'PASS: {count} strict prefix cases',flush=True)

if __name__=='__main__':main(sys.argv[1])
