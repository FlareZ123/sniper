#!/usr/bin/env python3
"""Exact rounded-separator/Moore-deficit arithmetic and local ball identities."""
from fractions import Fraction

def params(g):
    r=g//2
    if g%2:
        return 3*2**r-2, (r-1)*2**r+1
    return 2**(r+1)-2, (r-2)*2**r+2

def irregular_moore_excludes(g,n,d):
    # Average degree 3-d/n; test the integer-polynomial inequality directly.
    if d>n: return False
    r=g//2; a=2*n-d
    # M(g, 3-d/n), numerator with denominator n**r (odd) or n**(r-1) (even).
    s=sum(a**i*n**(r-1-i) for i in range(r))
    return (n**r+(3*n-d)*s>n**(r+1)) if g%2 else (2*s>n**r)

def excluded(g,n,k):
    d=min(k,3*n)
    d-= (d-n)%2
    M,C=params(g)
    if g%2:
        if n*(M-n)>d*C:return True
    else:
        if (3*n-d)*(M-n)>2*d*C:return True
    return irregular_moore_excludes(g,n,d)

def interval(g,k):
    M,C=params(g)
    start=None
    # If m=1, separator bound is not applicable; need m>=2.
    for n in range(2,M):
        if excluded(g,n,k):
            if start is None:start=n
            if n>=2*start+k-2:return start,2*start+k-2
        else:start=None
    return None

def best(g):
    M,C=params(g);lo=1;hi=M
    while hi-lo>1:
        k=(hi+lo)//2
        if interval(g,k):lo=k
        else:hi=k
    return lo,interval(g,lo)

if __name__=='__main__':
    for g in range(5,25):
        k,I=best(g)
        print(g,k,I,flush=True)

# Exact missing-branch identities; no external graph library.
import random
from collections import deque

def bfs(adj,v,limit,blocked=None):
    seen={v:0}; q=deque([v])
    while q:
        u=q.popleft(); j=seen[u]
        if j==limit: continue
        for x in adj[u]:
            if u==v and x==blocked: continue
            if x not in seen:seen[x]=j+1;q.append(x)
    return seen

def test_balls(adj,g):
    n=len(adj);r=g//2;M,C=params(g);q=[3-len(a) for a in adj];d=sum(q);total=0;count=0
    if g%2:
        for v in range(n):
            ball=bfs(adj,v,r)
            deficit=sum(q[x]*(2**(r-j)-1) for x,j in ball.items() if j<r)
            assert len(ball)+deficit==M
            total+=deficit;count+=1
        assert n*(M-n)<=total<=d*C
    else:
        for v in range(n):
            for w in adj[v]:
                if v>=w:continue
                a=bfs(adj,v,r-1,w);b=bfs(adj,w,r-1,v)
                assert not a.keys() & b.keys()
                deficit=sum(q[x]*(2**(r-1-j)-1) for ball in (a,b) for x,j in ball.items() if j<r-1)
                assert len(a)+len(b)+deficit==M
                total+=deficit;count+=1
        assert count*(M-n)<=total<=d*C
    return count

def sparse_high_girth(n,g,rng):
    # Random subcubic forest, then add nonshort-cycle edges.
    a=[set() for _ in range(n)]
    for i in range(1,n):
        cand=[v for v in range(i) if len(a[v])<3]
        if cand and rng.random()<.85:
            v=rng.choice(cand);a[v].add(i);a[i].add(v)
    pairs=[(u,v) for u in range(n) for v in range(u) if len(a[u])<3 and len(a[v])<3];rng.shuffle(pairs)
    for u,v in pairs:
        if len(a[u])<3 and len(a[v])<3 and v not in bfs(a,u,g-2):
            if rng.random()<.5:a[u].add(v);a[v].add(u)
    return a

def round_sep(a,A,B):
    S=set(A)
    assert all(v in S or v in B for u in S for v in a[u])
    while True:
        found=None
        for v in B:
            if sum((u in S)!=(v in S) for u in a[v])>len(a[v])//2:
                found=v;break
        if found is None:break
        S.symmetric_difference_update([found])
    d=sum(v not in S for u in S for v in a[u]);assert d<=len(B)
    return S,d

def elim_decomp(a,rng):
    n=len(a);order=list(range(n));rng.shuffle(order);pos={v:i for i,v in enumerate(order)}
    b=[set(x) for x in a];bags=[set() for _ in range(n+1)];children=[[] for _ in range(n+1)]
    for i,v in enumerate(order):
        later={u for u in b[v] if pos[u]>i};bags[i]=later|{v}
        p=min((pos[u] for u in later),default=n);children[p].append(i)
        for u in later:b[u].update(later-{u})
    return bags,children,n

def nice_decomp(bags,children,root):
    # Tree nodes have (bag, children, union-minus-bag), and no child sharing.
    def make(B,C):
        U=set(B)
        for x in C:U|=x[0]|x[2]
        return (set(B),C,U-set(B))
    def lift(x,B):
        for v in sorted(x[0]-B):x=make(x[0]-{v},[x])
        for v in sorted(B-x[0]):x=make(x[0]|{v},[x])
        return x
    def rec(t):
        B=bags[t];C=[lift(rec(c),B) for c in children[t]]
        if not C:return lift(make(set(),[]),B)
        x=C[0]
        for y in C[1:]:x=make(B,[x,y])
        return x
    return lift(rec(root),set())

def sep_tests(a,rng):
    bags,children,root=elim_decomp(a,rng);k=max(map(len,bags));x=nice_decomp(bags,children,root);n=len(a)
    assert len(x[2])==n
    for m in range(2,n+1):
        y=x
        while any(len(z[2])>=m for z in y[1]):y=next(z for z in y[1] if len(z[2])>=m)
        assert m<=len(y[2])<=2*m-2
        S,d=round_sep(a,y[2],y[0]);assert m<=len(S)<=2*m+k-2 and d<=k
    return n-1

if __name__=='__main__':
    rng=random.Random(24012026);roots=cases=seps=0
    for g in range(3,15):
        for j in range(25):
            a=sparse_high_girth(8+j*3,g,rng)
            # Graph itself plus a random induced subset (can include isolated vertices).
            roots+=test_balls(a,g);cases+=1
            S=[v for v in range(len(a)) if rng.random()<.8];ix={v:i for i,v in enumerate(S)}
            b=[{ix[u] for u in a[v] if u in ix} for v in S]
            roots+=test_balls(b,g);cases+=1
            if j<6:seps+=sep_tests(a,rng)
    print('PASS',cases,'subcubic ball tests',roots,'root identities',seps,'rounded separator instances')
