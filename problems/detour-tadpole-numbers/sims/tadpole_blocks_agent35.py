"""Maximal DDD sets in tadpoles: block scan + cycle containment.
No external dependency.  Use --check to compare with raw longest-simple-path DFS
and exhaustive subsets on small graphs.
"""
from itertools import combinations
from collections import defaultdict
import sys


def cycle_parts(m):
    out = [frozenset([a]) for a in range(m)]
    if m % 2 == 0:
        out += [frozenset([a, b]) for a in range(0,m,2) for b in range(1,m,2)]
    for g in range(3,m,2):
        if m % g == 0 and m//g >= 3:
            out.extend(frozenset(range(c,m,g)) for c in range(g))
    return out


def tables(m,n,A):
    """For each odd q, lookup[t] = endpoints of its maximal legal block, or None.
    candidates contain full blocks (q,lo,hi); empty is represented separately.
    """
    def radius(a):
        a %= m
        return min(a,m-a)
    a0 = 0 in A
    ds = [m-radius(a) for a in A if a]
    F = {d for d in ds if not a0}
    F |= {radius(b)-radius(b-a) for a in A if a for b in range(1,m) if b not in A}
    force_all = len(set(ds)) != len(ds)
    empty = not a0 and not force_all
    lookup = {}
    candidates = set()
    if force_all:
        if not any(t in F for t in range(1,n+1)):
            lo = 0 if a0 else 1
            B = (lo,n)
            lookup[1] = [B if lo<=t<=n else None for t in range(n+1)]
            candidates.add((1,lo,n))
        return empty,lookup,candidates
    # t's forced predecessors are independent of q, so compute once.
    pred = [[(t-d)//2 for d in ds if t>d and (t-d)%2==0] for t in range(n+1)]
    for q in range(1,n+1,2):
        L = [None]*(n+1)
        for r in range(q):
            if a0 and r != 0:
                continue
            start = None
            def flush(end):
                if start is not None and (not a0 or start==0):
                    for u in range(start,end+1,q):
                        L[u] = (start,end)
                    candidates.add((q if end>start else 1,start,end))
            for t in range(r,n+1,q):
                allowed = (t==0 and a0) or (t>0 and t not in F)
                if allowed:
                    lo = t if start is None else start
                    allowed = all(u>=lo and (t-u)%q==0 for u in pred[t])
                if not allowed:
                    flush(t-q)
                    start = None
                elif start is None:
                    start = t
            if start is not None:
                flush(r+((n-r)//q)*q)
        lookup[q] = L
    return empty,lookup,candidates


def maximal_sets(m,n):
    parts = cycle_parts(m)
    # all DDD sets lacking a nonzero cycle vertex extend to whole tail.
    # Include {0} as the sole cycle part among them.
    data = {A: tables(m,n,A) for A in parts}
    # Construct containing parts directly, including equal A.
    supers = {}
    gs = [g for g in range(3,m,2) if m%g==0 and m//g>=3]
    cosets = {(g,c):frozenset(range(c,m,g)) for g in gs for c in range(g)}
    for A in parts:
        a = min(A)
        S = {A}
        if len(A)==1 and m%2==0:
            S.update(frozenset([a,b]) for b in range(1-a%2,m,2))
        for g in gs:
            if all((b-a)%g==0 for b in A):
                S.add(cosets[g,a%g])
        supers[A] = S
    divisors = {q:[d for d in range(1,q+1,2) if q%d==0] for q in range(1,n+1,2)}
    ans = set()
    for A,(empty,_,C) in data.items():
        if empty and not C and all(B==A or not(data[B][0] or data[B][2]) for B in supers[A]):
            ans.add(A)
        for q,a,b in C:
            steps = range(1,n+1,2) if a==b else divisors[q]
            maximal = True
            for B in supers[A]:
                for d in steps:
                    L = data[B][1].get(d)
                    if L is None or L[a] is None: continue
                    c,e = L[a]
                    if e < b: continue
                    # Since d|q (or singleton), and a belongs, this block contains Q.
                    if B != A or c<a or e>b or (a<b and d<q):
                        maximal = False
                        break
                if not maximal: break
            if maximal:
                ans.add(A | frozenset(m+t-1 for t in range(a,b+1,q) if t))
    return ans


def raw_dist(m,n):
    N=m+n
    adj=[[] for _ in range(N)]
    edges=[(a,(a+1)%m) for a in range(m)]+[(0,m)]+[(m+i,m+i+1) for i in range(n-1)]
    for a,b in edges:
        adj[a].append(b);adj[b].append(a)
    D=[[0]*N for _ in range(N)]
    for a in range(N):
        def dfs(b,seen,k):
            D[a][b]=max(D[a][b],k)
            for c in adj[b]:
                if not (seen>>c)&1: dfs(c,seen|1<<c,k+1)
        dfs(a,1<<a,0)
    return D


def brute(m,n):
    D=raw_dist(m,n); N=m+n; U=(1<<N)-1
    ties=[[0]*N for _ in range(N)]
    for a in range(N):
        for b in range(a):
            ties[a][b]=sum(1<<w for w in range(N) if w!=a and w!=b and D[w][a]==D[w][b])
    def closed(S):
        V=[a for a in range(N) if S>>a&1]
        return all(not (ties[a][b] & ~S) for a,b in combinations(V[::-1],2))
    maxima=[]
    for S in sorted(range(1,U),key=int.bit_count,reverse=True):
        if not any(S&~T==0 for T in maxima) and closed(S): maxima.append(S)
    return {frozenset(a for a in range(N) if S>>a&1) for S in maxima}


def check():
    graphs=sets=0
    for m in range(3,17):
        for n in range(1,17-m):
            actual=maximal_sets(m,n); expect=brute(m,n)
            assert actual==expect,(m,n,actual-expect,expect-actual)
            graphs+=1; sets+=len(expect)
    print('PASS raw longest-simple-path, exact maximal-set equality:',graphs,'graphs,',sets,'maxima')
    for m in range(3,40):
        for n in [1,2,3,7,17,40,81]:
            sets=maximal_sets(m,n)
            h=m//2
            p=next((x for x in range(3,m+1,2) if m%x==0),None)
            K=max(1,2 if m%2==0 else 1,m//p if p else 1)
            assert max(map(len,sets))==(3 if (m,n)==(4,1) else max(n+1,K)),(m,n)
            if m%2==0:
                target=3 if h+4+(h%2==0)<=n<=2*h-3 else 2
                assert min(map(len,sets))==target,(m,n,target)
    print('PASS upper and even lower arithmetic checks, 259 graphs')

if __name__=='__main__':
    if '--check' in sys.argv: check()
    else:
        m,n=map(int,sys.argv[1:]); S=maximal_sets(m,n)
        print(len(S),min(map(len,S)),max(map(len,S)))
