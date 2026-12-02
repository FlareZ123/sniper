#!/usr/bin/env python3
"""Exact small-instance diagnostics; weighted adjacency matrices, no dependencies."""
from itertools import combinations, product
from functools import lru_cache
from random import Random
import sys


def bits(s):
    while s:
        l = s & -s
        yield l.bit_length() - 1
        s ^= l


def mat(n, edges):
    g = [[0]*n for _ in range(n)]
    for u,v,c in edges:
        g[u][v] += c
        g[v][u] += c
    return g


def adj(g):
    return [sum(1<<j for j,c in enumerate(row) if c) for row in g]


def comps(a,S):
    out=[]
    while S:
        front=S&-S; seen=front
        while front:
            nb=0
            for u in bits(front): nb |= a[u]
            front=nb&S&~seen; seen|=front
        out.append(seen); S^=seen
    return out


def cap(g,S):
    return sum(g[u][v] for u in bits(S) for v in range(len(g)) if not S>>v&1)


def sub(g,S):
    vs=list(bits(S))
    return [[g[u][v] for v in vs] for u in vs]


def subsets(S):
    T=S
    while True:
        yield T
        if T==0: break
        T=(T-1)&S


def masks(n,s):
    for t in combinations(range(n),s): yield sum(1<<u for u in t)


def exact(g,k):
    """Independent oracle: choose a surviving connected component for every deletion.
    No two chosen components may be separated by a cheap cut."""
    n=len(g); full=(1<<n)-1
    if k>n: return False
    if k<=1: return n>=k
    a=adj(g)
    cuts=[S for S in range(1,full) if S&1 and cap(g,S)<k]
    @lru_cache(None)
    def sig(E):
        p=q=0
        for i,S in enumerate(cuts):
            if not E&~S: p|=1<<i
            if not E&S: q|=1<<i
        return p,q
    domains=set(tuple(sorted(set(sig(E) for E in comps(a,full^H))))
                for H in masks(n,k-1))
    @lru_cache(None)
    def solve(p,q):
        best=None
        for d in domains:
            avail=[]
            for x,y in d:
                if not (x&q or y&p):
                    if not (x&~p or y&~q): break
                    avail.append((x,y))
            else:
                if not avail: return False
                if best is None or len(avail)<len(best): best=avail
        if best is None: return True
        return any(solve(p|x,q|y) for x,y in best)
    return solve(0,0)


def flow(g,s,t,limit):
    """Capacitated augmenting paths (works also with asymmetric node-split graphs)."""
    n=len(g); r=[row[:] for row in g]; f=0
    while f<limit:
        seen=[-1]*n; seen[s]=s; Q=[s]
        for u in Q:
            if seen[t]>=0: break
            for v,c in enumerate(r[u]):
                if c and seen[v]<0: seen[v]=u; Q.append(v)
        if seen[t]<0: break
        p=t; z=limit-f
        while p!=s: u=seen[p]; z=min(z,r[u][p]); p=u
        p=t
        while p!=s: u=seen[p]; r[u][p]-=z; r[p][u]+=z; p=u
        f+=z
    return f


def internally_disjoint(g,S,s,t,k):
    vs=list(bits(S)); j={v:i for i,v in enumerate(vs)}; m=len(vs)
    r=[[0]*(2*m) for _ in range(2*m)]
    for v in vs:
        i=j[v]; r[2*i][2*i+1]=k if v in (s,t) else 1
        for u in vs:
            if g[v][u]: r[2*i+1][2*j[u]]=min(g[v][u],k)
    return flow(r,2*j[s]+1,2*j[t],k)


def robust_h(g,W,R,k):
    """Hitting number, capped at k, for connected eggs wholly in W
    not separable from all roots R by a cut of capacity < k."""
    vs=list(bits(W|R)); j={v:i for i,v in enumerate(vs)}
    gg=sub(g,W|R); w=sum(1<<j[v] for v in bits(W)); a=adj(gg)
    cheap=[S for S in subsets(w) if S and cap(gg,S)<k]
    for d in range(min(k,w.bit_count())):
        for T in combinations(list(bits(w)),d):
            H=sum(1<<v for v in T)
            if all(any(not E&~S for S in cheap) for E in comps(a,w^H)):
                return d
    return min(k,w.bit_count())


def separator(g,Z,k):
    """Returns a YES flag or (main, local saturated-root alternatives),
    and number of removed components. Connected graph, nonempty separator."""
    n=len(g); full=(1<<n)-1; a=adj(g)
    roots={W: sum(1<<v for v in bits(Z) if a[v]&W) for W in comps(a,full^Z)}
    P=Z; unmarked=[]
    for W,R in roots.items():
        if any(internally_disjoint(g,P,u,v,k)<k for u,v in combinations(bits(R),2)):
            P|=W
        else: unmarked.append((W,R))
    ids=list(bits(P)); pos={v:i for i,v in enumerate(ids)}; pg=sub(g,P)
    classes=[]
    for v in bits(Z):
        for C in classes:
            if flow(pg,pos[v],pos[next(bits(C))],k)>=k:
                classes[classes.index(C)]|=1<<v; break
        else: classes.append(1<<v)
    counts={C:C.bit_count() for C in classes}; main=P; locals_=[]; removed=0
    for W,R in unmarked:
        C=next(C for C in classes if R&C)
        assert not R&~C
        h=robust_h(g,W,R,k); counts[C]+=h
        if h: main|=W
        else:
            removed+=1
            q=sub(g,W|R); vs=list(bits(W|R)); idx={v:i for i,v in enumerate(vs)}
            for u,v in combinations(bits(R),2): q[idx[u]][idx[v]]=q[idx[v]][idx[u]]=k
            locals_.append(q)
    if max(counts.values())>=k: return True,[],removed
    return False,[sub(g,main)]+locals_,removed


def partitions(vs):
    if not vs:
        yield (); return
    v=vs[0]
    for p in partitions(vs[1:]):
        yield (1<<v,)+p
        for i in range(len(p)): yield p[:i]+(p[i]|1<<v,)+p[i+1:]


def anchored(g,Z,k,a):
    """Exact minimum hitter for all connected eggs k-inseparable from {a}.
    DP enumerates only cover deletions, partitions and cut traces."""
    n=len(g); full=(1<<n)-1; I=full^Z; A=adj(g)
    C=(1<<a)|sum(1<<v for v in range(n) if v!=a and flow(g,v,a,k)>=k)
    best=n; rem=Z&~C
    for D in subsets(rem):
        left=rem^D
        for p in partitions(list(bits(left))):
            if any(A[u]&left&~S for S in p for u in bits(S)): continue
            groups=[[] for _ in p]; cost=(C|D).bit_count()
            for v in bits(I&~C):
                js=[j for j,S in enumerate(p) if A[v]&S]
                if len(js)>1: cost+=1
                elif js: groups[js[0]].append(v)
            for S,group in zip(p,groups):
                b=n+1
                for T in subsets(Z&~(1<<a)):
                    if S&~T: continue
                    cc=sum(g[u][v] for u in bits(T) for v in bits(Z^T))
                    sav=[]; group=set(group)
                    for v in bits(I):
                        x=sum(g[v][u] for u in bits(T)); y=sum(g[v][u] for u in bits(Z^T))
                        if v==a: cc+=x
                        elif v in group: cc+=y; sav.append(y-min(x,y))
                        else: cc+=min(x,y)
                    used=0
                    for delta in sorted(sav,reverse=True):
                        if cc<k: break
                        cc-=delta; used+=1
                    if cc<k: b=min(b,used)
                cost+=b
            best=min(best,cost)
    return best


def anchored_oracle(g,k,a):
    n=len(g); full=(1<<n)-1; A=adj(g)
    cheap=[S for S in range(1,full) if not S>>a&1 and cap(g,S)<k]
    for d in range(n+1):
        for H in masks(n,d):
            if all(any(not E&~S for S in cheap) for E in comps(A,full^H)):
                return d
    assert False


def minimum_cover(g):
    a=adj(g); n=len(g); full=(1<<n)-1
    for k in range(n+1):
        for Z in masks(n,k):
            if all(not a[v]&(full^Z) for v in bits(full^Z)): return Z


def check(g,Z,k,counts,rng,sepZ=None):
    n=len(g); full=(1<<n)-1
    truth=exact(g,k); counts[0]+=1
    A=adj(g)
    assert all(not A[v]&(full^Z) for v in bits(full^Z))
    # Full anchored hitter, including anchors in the supplied cover.
    for a in range(n):
        val=anchored(g,Z,k,a); ref=anchored_oracle(g,k,a)
        assert val==ref,(g,Z,k,a,val,ref)
        counts[1]+=1
    if k>Z.bit_count():
        got=any(anchored(g,Z,k,a)>=k for a in bits(full^Z))
        assert got==truth,(g,Z,k,truth,got)
        counts[2]+=1
    if len(comps(A,full))==1 and Z and Z!=full:
        yes,gs,rm=separator(g,Z,k)
        # For a vertex cover, low-degree singleton alternatives are never positive.
        if not yes: assert all(not exact(h,k) for h in gs[1:])
        got=yes or exact(gs[0],k)
        assert got==truth,(g,Z,k,truth,got)
        counts[3]+=1; counts[4]+=rm
        if sepZ is None: sepZ=rng.randrange(1,full)
        yes,gs,rm=separator(g,sepZ,k)
        got=yes or any(exact(h,k) for h in gs)
        assert got==truth,(g,sepZ,k,truth,got)
        counts[5]+=1; counts[6]+=rm


def main():
    rng=Random(471711)
    c=[0]*7
    # All labelled simple n=4 plus all labelled multiplicity 0,1,2 on n=4.
    p=list(combinations(range(4),2))
    for vals in product(range(3),repeat=len(p)):
        g=mat(4,[(u,v,w) for (u,v),w in zip(p,vals) if w]); Z=minimum_cover(g)
        for k in range(2,5): check(g,Z,k,c,rng)
    print('weighted exhaustive n=4:',c,flush=True)
    c=[0]*7
    # All simple n=5; thresholds 2..5.
    p=list(combinations(range(5),2))
    for M in range(1<<len(p)):
        g=mat(5,[(u,v,1) for i,(u,v) in enumerate(p) if M>>i&1]); Z=minimum_cover(g)
        for k in range(2,6): check(g,Z,k,c,rng)
    print('simple exhaustive n=5:',c,flush=True)
    c=[0]*7
    for _ in range(500):
        n=rng.randint(5,9); t=rng.randint(1,min(4,n-1)); Z=(1<<t)-1
        g=mat(n,[(u,v,rng.randrange(1,8)) for u,v in combinations(range(n),2)
                 if u<t and rng.random()<0.52]); k=rng.randint(2,n)
        check(g,Z,k,c,rng)
    print('random weighted cover graphs:',c,flush=True)
    print('counts: decisions, anchor hitters, k>cover, cover reductions, cover removed, arbitrary reductions, arbitrary removed')

if __name__=='__main__': main()
